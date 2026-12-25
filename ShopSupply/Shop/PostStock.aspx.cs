using System;
using System.Data;
using System.IO;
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

            int userId = 0;
            if (!int.TryParse(Session["UserId"].ToString(), out userId) || userId <= 0)
            {
                Session.Clear();
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (Session["Role"] == null || Session["Role"].ToString().Trim().ToLower() != "shop")
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                string mode = "";
                if (Request.QueryString["mode"] != null)
                {
                    mode = Request.QueryString["mode"].Trim().ToLower();
                }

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
                    int editId = 0;
                    if (int.TryParse(Request.QueryString["edit"], out editId) && editId > 0)
                    {
                        ViewState["id"] = editId;
                        litPageTitle.Text = "Edit Stock Listing";
                        litPageSubtitle.Text = "Update the price, quantities, or details of your existing listing.";
                        btnSubmit.Text = "Update Listing \u2192";
                        filldata(userId, editId);
                    }
                    else
                    {
                        Response.Redirect("MyStock.aspx");
                    }
                }
            }
        }

        void filldata(int userId, int stockId)
        {
            startconn();
            DataSet ds = stock.selectByIdAndUserId(stockId, userId);

            if (ds == null || ds.Tables.Count == 0 || ds.Tables[0].Rows.Count == 0)
            {
                Response.Redirect("MyStock.aspx");
                return;
            }

            txtProductName.Text = ds.Tables[0].Rows[0]["ProductName"].ToString();
            txtBrand.Text = ds.Tables[0].Rows[0]["Brand"].ToString();

            string cat = ds.Tables[0].Rows[0]["Category"].ToString();
            if (ddlCategory.Items.FindByValue(cat) != null)
            {
                ddlCategory.SelectedValue = cat;
            }

            string rawDesc = ds.Tables[0].Rows[0]["Description"].ToString();
            string rowStatus = ds.Tables[0].Rows[0]["Status"].ToString();
            string rowCode = ds.Tables[0].Rows[0]["ProductCode"].ToString();
            bool isNeed = rowStatus.Trim().ToLower() == "need" || rowCode.Trim().ToUpper().StartsWith("NEED-");

            if (isNeed)
            {
                hfPostMode.Value = "need";
                litPageTitle.Text = "Edit Need Request";
                litPageSubtitle.Text = "Update your remaining stock, needed quantity, or urgency details.";
                btnSubmit.Text = "Update Need Request \u2192";

                txtNeededQty.Text = ds.Tables[0].Rows[0]["Quantity"].ToString();

                string unit = ds.Tables[0].Rows[0]["Unit"].ToString();
                if (ddlNeedUnit.Items.FindByValue(unit) != null)
                {
                    ddlNeedUnit.SelectedValue = unit;
                }

                if (ds.Tables[0].Rows[0]["SellingPrice"] != DBNull.Value)
                {
                    decimal targetVal = Convert.ToDecimal(ds.Tables[0].Rows[0]["SellingPrice"]);
                    if (targetVal > 0) txtTargetPrice.Text = targetVal.ToString("0.##");
                }

                if (rawDesc.Contains("[NeedMeta]"))
                {
                    int idx = rawDesc.IndexOf("[NeedMeta]");
                    if (idx > 0) txtNeedNotes.Text = rawDesc.Substring(0, idx).Trim();

                    string[] parts = rawDesc.Substring(idx).Split('|');
                    for (int i = 0; i < parts.Length; i++)
                    {
                        string p = parts[i].Trim();
                        if (p.StartsWith("Remaining:")) txtRemainingQty.Text = p.Replace("Remaining:", "").Trim();
                        if (p.StartsWith("Urgency:"))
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

                if (rawDesc.Contains("[Logistics]"))
                {
                    int idx = rawDesc.IndexOf("[Logistics]");
                    string[] parts = rawDesc.Substring(idx).Split('|');
                    for (int i = 0; i < parts.Length; i++)
                    {
                        string p = parts[i].Trim();
                        if (p.StartsWith("MOQ:")) txtMOQ.Text = p.Replace("MOQ:", "").Trim();
                        if (p.StartsWith("Expiry:")) txtExpiryDate.Text = p.Replace("Expiry:", "").Trim();
                        if (p.StartsWith("Batch:")) txtBatchNumber.Text = p.Replace("Batch:", "").Trim();
                        if (p.StartsWith("Pickup:")) txtPickupLocation.Text = p.Replace("Pickup:", "").Trim();
                        if (p.StartsWith("Notes:")) txtAdditionalNotes.Text = p.Replace("Notes:", "").Trim();
                    }
                }

                txtQuantity.Text = ds.Tables[0].Rows[0]["Quantity"].ToString();

                string unit = ds.Tables[0].Rows[0]["Unit"].ToString();
                if (ddlUnit.Items.FindByValue(unit) != null)
                {
                    ddlUnit.SelectedValue = unit;
                }

                if (ds.Tables[0].Rows[0]["OriginalPrice"] != DBNull.Value)
                {
                    decimal origVal = Convert.ToDecimal(ds.Tables[0].Rows[0]["OriginalPrice"]);
                    if (origVal > 0) txtOriginalPrice.Text = origVal.ToString("0.##");
                }

                if (ds.Tables[0].Rows[0]["SellingPrice"] != DBNull.Value)
                {
                    txtSellingPrice.Text = Convert.ToDecimal(ds.Tables[0].Rows[0]["SellingPrice"]).ToString("0.##");
                }
            }

            ViewState["existingImage"] = ds.Tables[0].Rows[0]["Image"].ToString();
            ViewState["productCode"] = rowCode;
            ViewState["status"] = rowStatus;
        }

        bool imageupload()
        {
            fnm = "";
            if (!fileProductImage.HasFile)
            {
                return true;
            }

            if (fileProductImage.PostedFile.ContentLength > 5 * 1024 * 1024)
            {
                ShowError("Product photo size must not exceed 5 MB.");
                return false;
            }

            string ext = Path.GetExtension(fileProductImage.FileName).ToLower();
            if (ext != ".jpg" && ext != ".jpeg" && ext != ".png" && ext != ".webp")
            {
                ShowError("Please select a valid image file (.jpg, .jpeg, .png, or .webp).");
                return false;
            }

            string folder = Server.MapPath("~/images/");
            if (!Directory.Exists(folder))
            {
                Directory.CreateDirectory(folder);
            }

            string uniqueName = "stock_" + DateTime.Now.Ticks + ext;
            fileProductImage.SaveAs(Path.Combine(folder, uniqueName));
            fnm = "images/" + uniqueName;
            return true;
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            lblError.Visible = false;
            lblError.Text = "";

            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            int userId = 0;
            if (!int.TryParse(Session["UserId"].ToString(), out userId) || userId <= 0)
            {
                Session.Clear();
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (Session["Role"] == null || Session["Role"].ToString().Trim().ToLower() != "shop")
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            string productName = txtProductName.Text.Trim();
            if (productName == "" || productName.Length > 200)
            {
                ShowError("Please enter a valid Product Name (max 200 characters).");
                return;
            }

            string category = ddlCategory.SelectedValue;
            if (category == "" || ddlCategory.Items.FindByValue(category) == null)
            {
                ShowError("Please select a valid Category.");
                return;
            }

            bool isNeedMode = hfPostMode.Value.Trim().ToLower() == "need";
            int quantity = 0;
            decimal sellingPrice = 0m;
            decimal originalPrice = 0m;
            string brand = "";
            string unit = "";
            string fullDesc = "";
            string statusToSave = isNeedMode ? "Need" : "Active";

            if (isNeedMode)
            {
                int remainingQty = 0;
                if (!int.TryParse(txtRemainingQty.Text.Trim(), out remainingQty) || remainingQty < 0)
                {
                    ShowError("Current Remaining Qty must be 0 or more.");
                    return;
                }

                if (!int.TryParse(txtNeededQty.Text.Trim(), out quantity) || quantity <= 0)
                {
                    ShowError("Needed Qty must be greater than 0.");
                    return;
                }

                unit = ddlNeedUnit.SelectedValue;
                if (unit == "" || ddlNeedUnit.Items.FindByValue(unit) == null)
                {
                    ShowError("Please select a valid Unit.");
                    return;
                }

                string urgency = ddlUrgency.SelectedValue;
                if (urgency == "" || ddlUrgency.Items.FindByValue(urgency) == null)
                {
                    ShowError("Please select a valid Urgency.");
                    return;
                }

                if (txtTargetPrice.Text.Trim() != "")
                {
                    if (!decimal.TryParse(txtTargetPrice.Text.Trim(), out sellingPrice) || sellingPrice < 0)
                    {
                        ShowError("Target Price must be 0 or more.");
                        return;
                    }
                }

                brand = "Need Request";
                string notes = txtNeedNotes.Text.Trim();
                string needMeta = "[NeedMeta] | Remaining: " + remainingQty + " | Needed: " + quantity + " | Urgency: " + urgency;
                fullDesc = notes == "" ? needMeta : notes + "\n\n" + needMeta;
            }
            else
            {
                brand = txtBrand.Text.Trim();
                if (brand == "" || brand.Length > 100)
                {
                    ShowError("Please enter a valid Brand (max 100 characters).");
                    return;
                }

                if (!int.TryParse(txtQuantity.Text.Trim(), out quantity) || quantity <= 0)
                {
                    ShowError("Available Quantity must be greater than 0.");
                    return;
                }

                unit = ddlUnit.SelectedValue;
                if (unit == "" || ddlUnit.Items.FindByValue(unit) == null)
                {
                    ShowError("Please select a valid Unit.");
                    return;
                }

                if (!decimal.TryParse(txtSellingPrice.Text.Trim(), out sellingPrice) || sellingPrice <= 0)
                {
                    ShowError("Selling Price must be greater than 0.");
                    return;
                }

                if (txtOriginalPrice.Text.Trim() != "")
                {
                    if (!decimal.TryParse(txtOriginalPrice.Text.Trim(), out originalPrice) || originalPrice < 0)
                    {
                        ShowError("Original MRP must be 0 or more.");
                        return;
                    }
                }

                int moq = 0;
                if (!int.TryParse(txtMOQ.Text.Trim(), out moq) || moq <= 0 || moq > quantity)
                {
                    ShowError("Min. Order (MOQ) must be between 1 and Available Quantity.");
                    return;
                }

                if (txtExpiryDate.Text.Trim() != "")
                {
                    DateTime expDate;
                    if (!DateTime.TryParse(txtExpiryDate.Text.Trim(), out expDate))
                    {
                        ShowError("Please enter a valid Expiry Date.");
                        return;
                    }
                }

                string pickupLocation = txtPickupLocation.Text.Trim();
                if (pickupLocation == "")
                {
                    ShowError("Pickup Address is required.");
                    return;
                }

                string baseDesc = txtDescription.Text.Trim();
                string extra = " | MOQ: " + moq;
                if (txtExpiryDate.Text.Trim() != "") extra += " | Expiry: " + txtExpiryDate.Text.Trim();
                if (txtBatchNumber.Text.Trim() != "") extra += " | Batch: " + txtBatchNumber.Text.Trim();
                extra += " | Pickup: " + pickupLocation;
                if (txtAdditionalNotes.Text.Trim() != "") extra += " | Notes: " + txtAdditionalNotes.Text.Trim();

                fullDesc = baseDesc == "" ? "[Logistics]" + extra : baseDesc + "\n\n[Logistics]" + extra;
            }

            if (!imageupload())
            {
                return;
            }

            startconn();

            if (ViewState["id"] == null)
            {
                DataSet dsExisting = stock.selectByUserId(userId);
                if (dsExisting != null && dsExisting.Tables.Count > 0)
                {
                    for (int i = 0; i < dsExisting.Tables[0].Rows.Count; i++)
                    {
                        string exName = dsExisting.Tables[0].Rows[i]["ProductName"].ToString().Trim().ToLower();
                        string exCat = dsExisting.Tables[0].Rows[i]["Category"].ToString().Trim().ToLower();
                        string exStatus = dsExisting.Tables[0].Rows[i]["Status"].ToString().Trim().ToLower();

                        if (exName == productName.ToLower() && exCat == category.ToLower() && exStatus == statusToSave.ToLower())
                        {
                            ShowError("This listing already exists in your stock.");
                            return;
                        }
                    }
                }

                string pCode = (isNeedMode ? "NEED-" : "SKU-GVP-") + new Random().Next(100, 999);
                string imgPath = fnm != "" ? fnm : "logo-clean.png";

                stock.insert(userId, EscapeSql(pCode), EscapeSql(productName), EscapeSql(category), EscapeSql(brand), EscapeSql(fullDesc), quantity, EscapeSql(unit), originalPrice, sellingPrice, EscapeSql(imgPath), EscapeSql(statusToSave));
                Response.Redirect("~/Shop/MyStock.aspx");
            }
            else
            {
                int stockId = Convert.ToInt32(ViewState["id"]);
                string pCode = (isNeedMode ? "NEED-" : "SKU-GVP-") + stockId;
                if (ViewState["productCode"] != null && ViewState["productCode"].ToString() != "")
                {
                    pCode = ViewState["productCode"].ToString();
                }

                string imgPath = "logo-clean.png";
                if (fnm != "") imgPath = fnm;
                else if (ViewState["existingImage"] != null && ViewState["existingImage"].ToString() != "") imgPath = ViewState["existingImage"].ToString();

                stock.update(stockId, userId, EscapeSql(pCode), EscapeSql(productName), EscapeSql(category), EscapeSql(brand), EscapeSql(fullDesc), quantity, EscapeSql(unit), originalPrice, sellingPrice, EscapeSql(imgPath), EscapeSql(statusToSave));
                Response.Redirect("~/Shop/MyStock.aspx");
            }
        }

        private string EscapeSql(string value)
        {
            if (value == null) return "";
            return value.Replace("'", "''");
        }

        private void ShowError(string message)
        {
            lblError.Text = message;
            lblError.Visible = true;
        }
    }
}
