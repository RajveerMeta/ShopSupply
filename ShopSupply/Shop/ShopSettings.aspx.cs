using System;
using System.Data;
using System.Globalization;
using System.Web.UI;

namespace ShopSupply.Shop
{
    public partial class ShopSettings : Page
    {
        Users_bl user;
        DataSet ds;

        void startconn()
        {
            user = new Users_bl();
            user.getcon();
        }

        int getShopUserId()
        {
            if (Session["UserId"] == null || Session["Role"] == null || Session["Role"].ToString().Trim().ToLower() != "shop")
            {
                return 0;
            }

            int userId = 0;
            if (!int.TryParse(Session["UserId"].ToString(), out userId) || userId <= 0)
            {
                return 0;
            }
            return userId;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            int userId = getShopUserId();
            if (userId == 0)
            {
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
            ds = user.selectShopSettings(userId);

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
            string city = ds.Tables[0].Rows[0]["City"].ToString().Trim();
            int isOpen = Convert.ToInt32(ds.Tables[0].Rows[0]["IsOpenForTrade"]);
            decimal minExchange = Convert.ToDecimal(ds.Tables[0].Rows[0]["MinExchangeAmount"]);
            decimal autoAccept = Convert.ToDecimal(ds.Tables[0].Rows[0]["AutoAcceptThreshold"]);
            int lowStockThreshold = Convert.ToInt32(ds.Tables[0].Rows[0]["LowStockThreshold"]);
            string matchingRadius = ds.Tables[0].Rows[0]["MatchingRadiusKm"].ToString();
            string tradeRadius = ds.Tables[0].Rows[0]["TradeRadiusKm"].ToString();
            int activeCount = Convert.ToInt32(ds.Tables[0].Rows[0]["ActiveListingCount"]);

            ViewState["AutoAcceptThreshold"] = autoAccept;

            lblStatusBadge.Text = isOpen == 1 ? "\u2713 Account Active \u2022 Open for Exchange" : "\u23F8 Store Paused \u2022 Closed for Exchange";
            lblStatusBadge.CssClass = isOpen == 1 ? "badge-pill status-active" : "badge-pill status-pending";

            if (ds.Tables[0].Rows[0]["UpdatedAt"] != DBNull.Value)
            {
                litLastUpdated.Text = Convert.ToDateTime(ds.Tables[0].Rows[0]["UpdatedAt"]).ToString("dd MMM yyyy, hh:mm tt");
            }
            else
            {
                litLastUpdated.Text = "Not saved yet";
            }

            txtLowStockThreshold.Text = lowStockThreshold.ToString();
            if (ddlMatchingRadius.Items.FindByValue(matchingRadius) != null)
            {
                ddlMatchingRadius.SelectedValue = matchingRadius;
            }

            chkUrgentNeeds.Checked = Convert.ToBoolean(ds.Tables[0].Rows[0]["AlertUrgentNeeds"]);
            chkRequestAcceptedAlerts.Checked = Convert.ToBoolean(ds.Tables[0].Rows[0]["AlertRequestAccepted"]);
            chkHandoverReminders.Checked = Convert.ToBoolean(ds.Tables[0].Rows[0]["AlertHandover"]);

            chkOpenForTrade.Checked = (isOpen == 1);
            litTradeLocationDesc.Text = isOpen == 1
                ? ("Currently visible to verified buyers across " + Server.HtmlEncode(city) + ".")
                : "Store is currently in Vacation Mode (hidden from marketplace).";

            if (ddlTradeRadius.Items.FindByValue(tradeRadius) != null)
            {
                ddlTradeRadius.SelectedValue = tradeRadius;
            }

            txtMinExchange.Text = minExchange.ToString("0.##", CultureInfo.InvariantCulture);
            chkAutoAccept.Checked = (autoAccept > 0m);

            chkEmailNotif.Checked = Convert.ToBoolean(ds.Tables[0].Rows[0]["NotifyEmail"]);
            chkSmsNotif.Checked = Convert.ToBoolean(ds.Tables[0].Rows[0]["NotifySms"]);
            chkWhatsappNotif.Checked = Convert.ToBoolean(ds.Tables[0].Rows[0]["NotifyWhatsapp"]);
            chkWeeklyDigest.Checked = Convert.ToBoolean(ds.Tables[0].Rows[0]["NotifyWeeklyDigest"]);

            btnPauseAllListings.Text = "Pause All " + activeCount + " Active Listings";
            btnPauseAllListings.Enabled = (activeCount > 0);
            litModalShopName.Text = Server.HtmlEncode(shopName);
            litModalCity.Text = Server.HtmlEncode(city);
        }

        protected void btnSaveSettings_Click(object sender, EventArgs e)
        {
            int userId = getShopUserId();
            if (userId == 0)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            int lowStockThreshold;
            if (!int.TryParse(txtLowStockThreshold.Text.Trim(), out lowStockThreshold) || lowStockThreshold < 1)
            {
                lowStockThreshold = 5;
            }

            int matchingRadius;
            if (!int.TryParse(ddlMatchingRadius.SelectedValue, out matchingRadius) || matchingRadius < 1)
            {
                matchingRadius = 5;
            }

            int tradeRadius;
            if (!int.TryParse(ddlTradeRadius.SelectedValue, out tradeRadius) || tradeRadius < 1)
            {
                tradeRadius = 10;
            }

            decimal minExchange;
            if (!decimal.TryParse(txtMinExchange.Text.Trim(), NumberStyles.Any, CultureInfo.InvariantCulture, out minExchange) || minExchange < 0m)
            {
                minExchange = 0m;
            }

            decimal existingAuto = ViewState["AutoAcceptThreshold"] != null ? Convert.ToDecimal(ViewState["AutoAcceptThreshold"]) : 0m;
            decimal autoAccept = chkAutoAccept.Checked ? (existingAuto > 0m ? existingAuto : (minExchange > 0m ? minExchange : 2000m)) : 0m;
            int isOpen = chkOpenForTrade.Checked ? 1 : 0;

            startconn();
            user.updateShopSettings(
                userId,
                isOpen,
                minExchange,
                autoAccept,
                lowStockThreshold,
                matchingRadius,
                tradeRadius,
                chkUrgentNeeds.Checked,
                chkRequestAcceptedAlerts.Checked,
                chkHandoverReminders.Checked,
                chkEmailNotif.Checked,
                chkSmsNotif.Checked,
                chkWhatsappNotif.Checked,
                chkWeeklyDigest.Checked
            );

            filldata(userId);
            ShowMessage("Shop settings saved successfully!", true);
        }

        protected void btnUpdatePassword_Click(object sender, EventArgs e)
        {
            int userId = getShopUserId();
            if (userId == 0)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            string currentPwd = txtCurrentPassword.Text;
            string newPwd = txtNewPassword.Text;
            string confirmPwd = txtConfirmPassword.Text;

            if (string.IsNullOrEmpty(currentPwd) || string.IsNullOrEmpty(newPwd) || string.IsNullOrEmpty(confirmPwd))
            {
                ShowMessage("Please fill in your current password, new password, and confirmation.", false);
                return;
            }

            if (newPwd.Length < 8)
            {
                ShowMessage("New password must be at least 8 characters long.", false);
                return;
            }

            if (newPwd != confirmPwd)
            {
                ShowMessage("New password and confirmation do not match.", false);
                return;
            }

            startconn();
            bool updated = user.verifyAndChangePassword(userId, currentPwd, newPwd);
            if (updated)
            {
                txtCurrentPassword.Text = "";
                txtNewPassword.Text = "";
                txtConfirmPassword.Text = "";
                ShowMessage("Password updated successfully!", true);
            }
            else
            {
                ShowMessage("Current password is incorrect.", false);
            }
        }

        protected void btnPauseAllListings_Click(object sender, EventArgs e)
        {
            int userId = getShopUserId();
            if (userId == 0)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            startconn();
            int count = user.pauseAllActiveListings(userId);
            filldata(userId);
            ShowMessage(count + " active listing(s) paused.", true);
        }

        protected void btnConfirmDeactivate_Click(object sender, EventArgs e)
        {
            int userId = getShopUserId();
            if (userId == 0)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            startconn();
            user.deactivateShopAccount(userId);
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Pages/Login.aspx");
        }

        void ShowMessage(string msg, bool isSuccess)
        {
            pnlMessage.Visible = true;
            litMessage.Text = Server.HtmlEncode(msg);
            pnlMessage.CssClass = isSuccess ? "shop-alert shop-alert-success" : "shop-alert shop-alert-error";
        }
    }
}
