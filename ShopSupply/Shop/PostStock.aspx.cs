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
                if (Request.QueryString["edit"] != null)
                {
                    int editId;
                    if (int.TryParse(Request.QueryString["edit"], out editId) && editId > 0)
                    {
                        ViewState["id"] = editId;
                        litPageTitle.Text = "Edit Surplus Stock Listing";
                        litPageSubtitle.Text = "Update the price, quantities, or details of your existing surplus listing.";
                        btnSubmit.Text = "Update Stock Listing \u2192";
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

                ViewState["existingImage"] = row["Image"] != null ? row["Image"].ToString() : "";
                ViewState["productCode"] = row["ProductCode"] != null ? row["ProductCode"].ToString() : "";
                ViewState["status"] = row["Status"] != null ? row["Status"].ToString() : "Active";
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

            int quantity;
            if (!int.TryParse(txtQuantity.Text.Trim(), out quantity) || quantity <= 0)
            {
                lblError.Text = "Available Quantity must be a valid positive whole number.";
                lblError.Visible = true;
                return;
            }

            decimal sellingPrice;
            if (!decimal.TryParse(txtSellingPrice.Text.Trim(), out sellingPrice) || sellingPrice < 0)
            {
                lblError.Text = "Selling Price must be a valid non-negative number.";
                lblError.Visible = true;
                return;
            }

            decimal originalPrice = 0;
            if (!string.IsNullOrWhiteSpace(txtOriginalPrice.Text))
            {
                if (!decimal.TryParse(txtOriginalPrice.Text.Trim(), out originalPrice) || originalPrice < 0)
                {
                    lblError.Text = "Original MRP must be a valid non-negative number.";
                    lblError.Visible = true;
                    return;
                }
            }

            string brand = txtBrand.Text.Trim();
            string unit = ddlUnit.SelectedValue;
            string baseDesc = txtDescription.Text.Trim();

            // Documented metadata append for supplementary fields unsupported by Stock_TBL columns
            var extra = new StringBuilder();
            if (!string.IsNullOrWhiteSpace(txtMOQ.Text)) extra.Append(" | MOQ: " + txtMOQ.Text.Trim());
            if (!string.IsNullOrWhiteSpace(txtExpiryDate.Text)) extra.Append(" | Expiry: " + txtExpiryDate.Text.Trim());
            if (!string.IsNullOrWhiteSpace(txtBatchNumber.Text)) extra.Append(" | Batch: " + txtBatchNumber.Text.Trim());
            if (!string.IsNullOrWhiteSpace(txtPickupLocation.Text)) extra.Append(" | Pickup: " + txtPickupLocation.Text.Trim());
            if (!string.IsNullOrWhiteSpace(txtAdditionalNotes.Text)) extra.Append(" | Notes: " + txtAdditionalNotes.Text.Trim());

            string fullDesc = baseDesc;
            if (extra.Length > 0)
            {
                fullDesc = string.IsNullOrEmpty(baseDesc)
                    ? "[Logistics]" + extra.ToString()
                    : baseDesc + "\n\n[Logistics]" + extra.ToString();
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
                    string pCode = "SKU-GVP-" + new Random().Next(100, 999);
                    string imgPath = !string.IsNullOrEmpty(fnm) ? fnm : "logo-clean.png";

                    stock.insert(userId, pCode, productName, category, brand, fullDesc, quantity, unit, originalPrice, sellingPrice, imgPath, "Active");
                    Response.Redirect("~/Shop/MyStock.aspx");
                }
                else
                {
                    // UPDATE operation with strict ownership validation (WHERE Id=@Id AND UserId=@UserId)
                    int stockId = Convert.ToInt32(ViewState["id"]);
                    string pCode = ViewState["productCode"] != null ? ViewState["productCode"].ToString() : ("SKU-GVP-" + stockId);
                    string status = ViewState["status"] != null ? ViewState["status"].ToString() : "Active";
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
