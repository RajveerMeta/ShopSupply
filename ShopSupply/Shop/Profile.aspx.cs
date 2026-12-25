using System;
using System.Data;
using System.Web.UI;

namespace ShopSupply.Shop
{
    public partial class Profile : Page
    {
        Users_bl user;
        DataSet ds;

        void startconn()
        {
            user = new Users_bl();
            user.getcon();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null || Session["Role"] == null || Session["Role"].ToString().Trim().ToLower() != "shop")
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

            if (!IsPostBack)
            {
                filldata(userId);
            }
        }

        void filldata(int userId)
        {
            startconn();
            ds = user.selectById(userId);

            if (ds == null || ds.Tables.Count == 0 || ds.Tables[0].Rows.Count == 0)
            {
                Session.Clear();
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            string role = ds.Tables[0].Rows[0]["Role"].ToString().Trim().ToLower();
            if (role != "shop")
            {
                Session.Clear();
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            string shopName = ds.Tables[0].Rows[0]["ShopName"].ToString().Trim();
            string ownerName = ds.Tables[0].Rows[0]["OwnerName"].ToString().Trim();
            string email = ds.Tables[0].Rows[0]["Email"].ToString().Trim();
            string phone = ds.Tables[0].Rows[0]["Phone"].ToString().Trim();
            string designation = ds.Tables[0].Rows[0]["Designation"].ToString().Trim();
            string businessType = ds.Tables[0].Rows[0]["BusinessType"].ToString().Trim();
            string gstin = ds.Tables[0].Rows[0]["GSTIN"].ToString().Trim();
            string tradeLicense = ds.Tables[0].Rows[0]["TradeLicense"].ToString().Trim();
            string address = ds.Tables[0].Rows[0]["StoreAddress"].ToString().Trim();
            string city = ds.Tables[0].Rows[0]["City"].ToString().Trim();
            string postalCode = ds.Tables[0].Rows[0]["PostalCode"].ToString().Trim();
            int isOpen = Convert.ToInt32(ds.Tables[0].Rows[0]["IsOpenForTrade"]);
            decimal minExchange = Convert.ToDecimal(ds.Tables[0].Rows[0]["MinExchangeAmount"]);
            decimal autoAccept = Convert.ToDecimal(ds.Tables[0].Rows[0]["AutoAcceptThreshold"]);
            decimal rating = Convert.ToDecimal(ds.Tables[0].Rows[0]["Rating"]);

            Session["ShopName"] = shopName;
            Session["OwnerName"] = ownerName;

            string tradeText = isOpen == 1 ? "Open for Exchange" : "Closed for Exchange";

            litShopId.Text = userId.ToString();
            litTradeStatusHeader.Text = tradeText;

            litBannerAvatar.Text = shopName.Length >= 2 ? shopName.Substring(0, 2).ToUpper() : "SS";
            litBannerShopName.Text = shopName;
            litBannerOwnerName.Text = ownerName;
            litBannerDesignation.Text = designation != "" ? designation : "Store Owner";
            litBannerRating.Text = rating.ToString("0.0");
            litBannerLocation.Text = (address + (city != "" ? ", " + city : "")).Trim(' ', ',');
            if (litBannerLocation.Text == "") litBannerLocation.Text = "Location not updated";

            txtOwnerName.Text = ownerName;
            txtOwnerPhone.Text = phone;
            txtOwnerEmail.Text = email;
            txtDesignation.Text = designation;
            txtBusinessName.Text = shopName;
            txtBusinessType.Text = businessType;
            txtGSTIN.Text = gstin;
            txtTradeLicense.Text = tradeLicense;
            txtTradeStatus.Text = tradeText;
            txtAddress.Text = address;
            txtCity.Text = city;
            txtPinCode.Text = postalCode;

            litCredGstin.Text = gstin != "" ? gstin : "Not provided";
            lblCredGstinStatus.Text = gstin != "" ? "Verified" : "Pending";
            lblCredGstinStatus.CssClass = gstin != "" ? "badge-pill status-active" : "badge-pill status-pending";

            litCredLicense.Text = tradeLicense != "" ? tradeLicense : "Not provided";
            lblCredLicenseStatus.Text = tradeLicense != "" ? "Verified" : "Pending";
            lblCredLicenseStatus.CssClass = tradeLicense != "" ? "badge-pill status-active" : "badge-pill status-pending";

            litCredTrade.Text = tradeText;
            lblCredTradeStatus.Text = isOpen == 1 ? "Active" : "Paused";
            lblCredTradeStatus.CssClass = isOpen == 1 ? "badge-pill status-active" : "badge-pill status-pending";

            litMinExchange.Text = "\u20B9" + minExchange.ToString("N0");
            litAutoAccept.Text = "\u20B9" + autoAccept.ToString("N0");

            DataSet dsStats = user.selectProfileStats(userId);
            if (dsStats != null && dsStats.Tables.Count > 0 && dsStats.Tables[0].Rows.Count > 0)
            {
                litStatListings.Text = dsStats.Tables[0].Rows[0]["TotalListings"].ToString();

                int totalReq = Convert.ToInt32(dsStats.Tables[0].Rows[0]["TotalRequests"]);
                litStatRequests.Text = totalReq.ToString();
                litBannerTrades.Text = totalReq + " Requests";

                decimal movedAmt = Convert.ToDecimal(dsStats.Tables[0].Rows[0]["MovedAmount"]);
                litStockMoved.Text = "\u20B9" + movedAmt.ToString("N0");

                int okReq = Convert.ToInt32(dsStats.Tables[0].Rows[0]["OkRequests"]);
                int decidedReq = Convert.ToInt32(dsStats.Tables[0].Rows[0]["DecidedRequests"]);

                string rate = decidedReq > 0 ? ((okReq * 100.0) / decidedReq).ToString("0.0") + "%" : (totalReq == 0 ? "New" : "100%");
                litReliabilityScore.Text = rate;
                litStatFulfillment.Text = rate;
            }

            DataSet dsPartners = user.selectPartnerShops(userId);
            int partnerCount = (dsPartners != null && dsPartners.Tables.Count > 0) ? dsPartners.Tables[0].Rows.Count : 0;
            litStatPartners.Text = partnerCount.ToString();
            litPartnersBadge.Text = partnerCount + " Active Partners";

            dlPartners.DataSource = partnerCount > 0 ? dsPartners : null;
            dlPartners.DataBind();
            pnlNoPartners.Visible = (partnerCount == 0);
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            if (Session["UserId"] == null || Session["Role"] == null || Session["Role"].ToString().Trim().ToLower() != "shop")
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

            string ownerName = txtOwnerName.Text.Trim().Replace("'", "''");
            string phone = txtOwnerPhone.Text.Trim().Replace("'", "''");
            string designation = txtDesignation.Text.Trim().Replace("'", "''");
            string shopName = txtBusinessName.Text.Trim().Replace("'", "''");
            string businessType = txtBusinessType.Text.Trim().Replace("'", "''");
            string gstin = txtGSTIN.Text.Trim().Replace("'", "''");
            string tradeLicense = txtTradeLicense.Text.Trim().Replace("'", "''");
            string address = txtAddress.Text.Trim().Replace("'", "''");
            string city = txtCity.Text.Trim().Replace("'", "''");
            string pinCode = txtPinCode.Text.Trim().Replace("'", "''");

            if (ownerName == "" || shopName == "")
            {
                ShowMessage("Owner Full Name and Business / Store Name are required.", false);
                return;
            }

            startconn();
            user.updateProfile(userId, shopName, ownerName, phone, designation, businessType, gstin, tradeLicense, address, city, pinCode);
            filldata(userId);
            ShowMessage("Shop profile updated successfully!", true);
        }

        void ShowMessage(string msg, bool isSuccess)
        {
            pnlMessage.Visible = true;
            litMessage.Text = Server.HtmlEncode(msg);
            pnlMessage.CssClass = isSuccess ? "shop-alert shop-alert-success" : "shop-alert shop-alert-error";
        }
    }
}
