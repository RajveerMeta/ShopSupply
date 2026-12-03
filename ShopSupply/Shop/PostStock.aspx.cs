using System;
using System.Data;
using System.IO;
using System.Text;
using System.Web.UI;

namespace ShopSupply.Shop
{
    public partial class PostStock : Page
    {
        Stock_bl stock;
        string fnm = "";

        void startconn()
        {
            stock = new Stock_bl();
            stock.getcon();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                string mode = (Request.QueryString["mode"] ?? "").Trim().ToLower();
                if (mode == "need")
                {
                    hfPostMode.Value = "need";
                    litPageTitle.Text = "Request Urgent Supply";
                    litPageSubtitle.Text = "Running low on stock? Post a Need Request so nearby shopkeepers with surplus can accept and fulfill it.";
                    btnSubmit.Text = "Publish Need Request \u2192";
                }
                else
                {
                    hfPostMode.Value = "surplus";
                }

                if (Request.QueryString["edit"] != null)
                {
                    int editId;
                    if (int.TryParse(Request.QueryString["edit"], out editId) && editId > 0)
                    {
                        ViewState["id"] = editId;
                        litPageTitle.Text = "Edit Stock Listing";
                        litPageSubtitle.Text = "Update the price, quantities, or details of your existing listing.";
                        btnSubmit.Text = "Update Listing \u2192";
                        filldata();
                    }
                    else
                    {
                        Response.Redirect("MyStock.aspx");
                    }
                }
            }
        }

        void filldata()
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserId"]);
                int stockId = Convert.ToInt32(ViewState["id"]);

                startconn();
                DataSet ds = stock.selectByIdAndUserId(stockId, userId);

                if (ds == null || ds.Tables.Count == 0 || ds.Tables[0].Rows.Count == 0)
                {
                    Response.Redirect("MyStock.aspx");
                    return;
                }

                DataRow row = ds.Tables[0].Rows[0];
                txtProductName.Text = row["ProductName"] != null ? row["ProductName"].ToString() : "";

                string cat = row["Category"] != null ? row["Category"].ToString() : "";
                if (ddlCategory.Items.FindByValue(cat) != null)
                {
                    ddlCategory.SelectedValue = cat;
                }

                txtBrand.Text = row["Brand"] != null ? row["Brand"].ToString() : "";

                string rawDesc = row["Description"] != null ? row["Description"].ToString() : "";
                string rowStatus = row["Status"] != null ? row["Status"].ToString() : "Active";
                string rowCode = row["ProductCode"] != null ? row["ProductCode"].ToString() : "";
                bool isNeed = string.Equals(rowStatus, "Need", StringComparison.OrdinalIgnoreCase) || rowCode.StartsWith("NEED-", StringComparison.OrdinalIgnoreCase);

                if (isNeed)
                {
                    hfPostMode.Value = "need";
                    litPageTitle.Text = "Edit Need Request";
                    litPageSubtitle.Text = "Update your remaining stock, needed quantity, or urgency details.";
                    btnSubmit.Text = "Update Need Request \u2192";

                    txtNeededQty.Text = row["Quantity"] != null ? row["Quantity"].ToString() : "1";
                    string unit = row["Unit"] != null ? row["Unit"].ToString() : "pieces";
                    if (ddlNeedUnit.Items.FindByValue(unit) != null)
                    {
                        ddlNeedUnit.SelectedValue = unit;
                    }
                    if (row["SellingPrice"] != null && row["SellingPrice"] != DBNull.Value)
                    {
                        decimal targetVal = Convert.ToDecimal(row["SellingPrice"]);
                        txtTargetPrice.Text = targetVal > 0 ? string.Format("{0:0.##}", targetVal) : "";
                    }

                    if (rawDesc.Contains("[NeedMeta]"))
                    {
                        int idx = rawDesc.IndexOf("[NeedMeta]");
                        txtNeedNotes.Text = idx > 0 ? rawDesc.Substring(0, idx).Trim() : "";
                        string meta = rawDesc.Substring(idx);
                        foreach (string part in meta.Split('|'))
                        {
                            string p = part.Trim();
                            if (p.StartsWith("Remaining:")) txtRemainingQty.Text = p.Replace("Remaining:", "").Trim();
                            else if (p.StartsWith("Urgency:"))
                            {
                                string urg = p.Replace("Urgency:", "").Trim();
                                if (ddlUrgency.Items.FindByValue(urg) != null) ddlUrgency.SelectedValue = urg;
                            }
                        }
                    }
                    else
                    {
                        txtNeedNotes.Text = rawDesc;
                    }
                }
                else
                {
                    hfPostMode.Value = "surplus";
                    if (rawDesc.Contains("\n\n[Logistics]"))
                    {
                        txtDescription.Text = rawDesc.Substring(0, rawDesc.IndexOf("\n\n[Logistics]")).Trim();
                    }
                    else if (rawDesc.StartsWith("[Logistics]"))
                    {
                        txtDescription.Text = "";
                    }
                    else
                    {
                        txtDescription.Text = rawDesc;
                    }

                    txtQuantity.Text = row["Quantity"] != null ? row["Quantity"].ToString() : "1";

                    string unit = row["Unit"] != null ? row["Unit"].ToString() : "kg";
                    if (ddlUnit.Items.FindByValue(unit) != null)
                    {
                        ddlUnit.SelectedValue = unit;
                    }

                    if (row["OriginalPrice"] != null && row["OriginalPrice"] != DBNull.Value)
                    {
                        decimal origVal = Convert.ToDecimal(row["OriginalPrice"]);
                        txtOriginalPrice.Text = origVal > 0 ? string.Format("{0:0.##}", origVal) : "";
                    }

                    if (row["SellingPrice"] != null && row["SellingPrice"] != DBNull.Value)
                    {
                        decimal sellVal = Convert.ToDecimal(row["SellingPrice"]);
                        txtSellingPrice.Text = string.Format("{0:0.##}", sellVal);
                    }
                }

                ViewState["existingImage"] = row["Image"] != null ? row["Image"].ToString() : "";
                ViewState["productCode"] = rowCode;
                ViewState["status"] = rowStatus;
            }
            catch (Exception)
            {
                Response.Redirect("MyStock.aspx");
            }
        }

        bool imageupload()
        {
            fnm = "";
            if (fileProductImage.HasFile)
            {
                if (fileProductImage.PostedFile.ContentLength > 5 * 1024 * 1024)
                {
                    lblError.Text = "Product photo size must not exceed 5 MB.";
                    lblError.Visible = true;
                    return false;
                }

                string ext = Path.GetExtension(fileProductImage.FileName).ToLower();
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".webp")
                {
                    string folder = Server.MapPath("~/images/");
                    if (!Directory.Exists(folder))
                    {
                        Directory.CreateDirectory(folder);
                    }

                    string uniqueName = "stock_" + DateTime.Now.Ticks + "_" + Guid.NewGuid().ToString("N").Substring(0, 8) + ext;
                    string fullPath = Path.Combine(folder, uniqueName);
                    fileProductImage.SaveAs(fullPath);

                    fnm = "images/" + uniqueName;
                    return true;
                }
                else
                {
                    lblError.Text = "Please select a valid image file (.jpg, .jpeg, .png, or .webp).";
                    lblError.Visible = true;
                    return false;
                }
            }
            return true;
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            lblError.Visible = false;
            lblError.Text = "";

            int userId;
            if (Session["UserId"] == null || !int.TryParse(Session["UserId"].ToString(), out userId))
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            string productName = txtProductName.Text.Trim();
            if (string.IsNullOrEmpty(productName))
            {
                lblError.Text = "Product Name is required.";
                lblError.Visible = true;
                return;
            }

            string category = ddlCategory.SelectedValue;
            if (string.IsNullOrEmpty(category))
            {
                lblError.Text = "Please select a Category.";
                lblError.Visible = true;
                return;
            }

            bool isNeedMode = string.Equals(hfPostMode.Value, "need", StringComparison.OrdinalIgnoreCase);

            int quantity = 0;
            decimal sellingPrice = 0;
            decimal originalPrice = 0;
            string brand = "";
            string unit = "";
            string fullDesc = "";
            string statusToSave = isNeedMode ? "Need" : "Active";

            if (isNeedMode)
            {
                int remainingQty;
                if (!int.TryParse(txtRemainingQty.Text.Trim(), out remainingQty) || remainingQty < 0)
                {
                    lblError.Text = "Current Remaining Qty must be 0 or a positive whole number.";
                    lblError.Visible = true;
                    return;
                }

                if (!int.TryParse(txtNeededQty.Text.Trim(), out quantity) || quantity <= 0)
                {
                    lblError.Text = "Needed Qty must be a valid positive whole number.";
                    lblError.Visible = true;
                    return;
                }

                if (!string.IsNullOrWhiteSpace(txtTargetPrice.Text))
                {
                    if (!decimal.TryParse(txtTargetPrice.Text.Trim(), out sellingPrice) || sellingPrice < 0)
                    {
                        lblError.Text = "Target Price per Unit must be a valid non-negative number.";
                        lblError.Visible = true;
                        return;
                    }
                }

                brand = "Need Request";
                unit = ddlNeedUnit.SelectedValue;
                string notes = txtNeedNotes.Text.Trim();
                string urgency = ddlUrgency.SelectedValue;
                string needMeta = "[NeedMeta] | Remaining: " + remainingQty + " | Needed: " + quantity + " | Urgency: " + urgency;
                fullDesc = string.IsNullOrEmpty(notes) ? needMeta : notes + "\n\n" + needMeta;
            }
            else
            {
                if (!int.TryParse(txtQuantity.Text.Trim(), out quantity) || quantity <= 0)
                {
                    lblError.Text = "Available Quantity must be a valid positive whole number.";
                    lblError.Visible = true;
                    return;
                }

                if (!decimal.TryParse(txtSellingPrice.Text.Trim(), out sellingPrice) || sellingPrice < 0)
                {
                    lblError.Text = "Selling Price must be a valid non-negative number.";
                    lblError.Visible = true;
                    return;
                }

                if (!string.IsNullOrWhiteSpace(txtOriginalPrice.Text))
                {
                    if (!decimal.TryParse(txtOriginalPrice.Text.Trim(), out originalPrice) || originalPrice < 0)
                    {
                        lblError.Text = "Original MRP must be a valid non-negative number.";
                        lblError.Visible = true;
                        return;
                    }
                }

                brand = txtBrand.Text.Trim();
                unit = ddlUnit.SelectedValue;
                string baseDesc = txtDescription.Text.Trim();

                // Documented metadata append for supplementary fields unsupported by Stock_TBL columns
                var extra = new StringBuilder();
                if (!string.IsNullOrWhiteSpace(txtMOQ.Text)) extra.Append(" | MOQ: " + txtMOQ.Text.Trim());
                if (!string.IsNullOrWhiteSpace(txtExpiryDate.Text)) extra.Append(" | Expiry: " + txtExpiryDate.Text.Trim());
                if (!string.IsNullOrWhiteSpace(txtBatchNumber.Text)) extra.Append(" | Batch: " + txtBatchNumber.Text.Trim());
                if (!string.IsNullOrWhiteSpace(txtPickupLocation.Text)) extra.Append(" | Pickup: " + txtPickupLocation.Text.Trim());
                if (!string.IsNullOrWhiteSpace(txtAdditionalNotes.Text)) extra.Append(" | Notes: " + txtAdditionalNotes.Text.Trim());

                fullDesc = baseDesc;
                if (extra.Length > 0)
                {
                    fullDesc = string.IsNullOrEmpty(baseDesc)
                        ? "[Logistics]" + extra.ToString()
                        : baseDesc + "\n\n[Logistics]" + extra.ToString();
                }
            }

            if (!imageupload())
            {
                return;
            }

            try
            {
                startconn();

                if (ViewState["id"] == null)
                {
                    // INSERT operation
                    string pCode = (isNeedMode ? "NEED-" : "SKU-GVP-") + new Random().Next(100, 999);
                    string imgPath = !string.IsNullOrEmpty(fnm) ? fnm : "logo-clean.png";

                    stock.insert(userId, pCode, productName, category, brand, fullDesc, quantity, unit, originalPrice, sellingPrice, imgPath, statusToSave);
                    Response.Redirect("~/Shop/MyStock.aspx");
                }
                else
                {
                    // UPDATE operation with strict ownership validation (WHERE Id=@Id AND UserId=@UserId)
                    int stockId = Convert.ToInt32(ViewState["id"]);
                    string pCode = ViewState["productCode"] != null ? ViewState["productCode"].ToString() : ((isNeedMode ? "NEED-" : "SKU-GVP-") + stockId);
                    string status = statusToSave;
                    string imgPath = !string.IsNullOrEmpty(fnm)
                        ? fnm
                        : (ViewState["existingImage"] != null ? ViewState["existingImage"].ToString() : "logo-clean.png");

                    stock.update(stockId, userId, pCode, productName, category, brand, fullDesc, quantity, unit, originalPrice, sellingPrice, imgPath, status);
                    Response.Redirect("~/Shop/MyStock.aspx");
                }
            }
            catch (System.Threading.ThreadAbortException)
            {
                // Normal ASP.NET Response.Redirect execution
            }
            catch (Exception ex)
            {
                lblError.Text = "An error occurred while saving the stock listing: " + ex.Message;
                lblError.Visible = true;
            }
        }

        public string GetShopName()
        {
            return Session["ShopName"] != null ? Session["ShopName"].ToString() : "Green Valley Provisions";
        }

        public string GetShopAvatar()
        {
            string name = GetShopName();
            string[] parts = name.Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            if (parts.Length >= 2)
            {
                return (parts[0][0].ToString() + parts[1][0].ToString()).ToUpper();
            }
            return name.Length >= 2 ? name.Substring(0, 2).ToUpper() : "SS";
        }

        public string GetShopDetails()
        {
            string owner = Session["OwnerName"] != null ? Session["OwnerName"].ToString() : "Store Owner";
            return "Owner: " + owner + " &bull; Verified Supplier";
        }
    }
}
