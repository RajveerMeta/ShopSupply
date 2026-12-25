using System;
using System.Data;
using System.Web.UI;

namespace ShopSupply.Admin
{
    public partial class Settings : Page
    {
        Admin_bl admin;
        DataSet ds;

        void startconn()
        {
            admin = new Admin_bl();
            admin.getcon();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null || Session["Role"] == null || Session["Role"].ToString().Trim().ToLower() != "admin")
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                filldata();
            }
        }

        void filldata()
        {
            startconn();
            litPendingShopBadge.Text = admin.selectPendingShopCount().ToString();

            ds = admin.selectPlatformSettings();
            if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                chkRequireGstin.Checked = Convert.ToBoolean(ds.Tables[0].Rows[0]["RequireGstin"]);
                chkManualApproval.Checked = Convert.ToBoolean(ds.Tables[0].Rows[0]["ManualApproval"]);
                txtDefaultRadius.Text = ds.Tables[0].Rows[0]["DefaultRadiusKm"].ToString();
                txtAutoExpiryDays.Text = ds.Tables[0].Rows[0]["AutoExpiryDays"].ToString();
                chkBroadcastAlerts.Checked = Convert.ToBoolean(ds.Tables[0].Rows[0]["BroadcastAlerts"]);
            }
        }

        protected void btnSavePlatformSettings_Click(object sender, EventArgs e)
        {
            int radius;
            if (!int.TryParse(txtDefaultRadius.Text.Trim(), out radius) || radius < 1) radius = 5;

            int expiryDays;
            if (!int.TryParse(txtAutoExpiryDays.Text.Trim(), out expiryDays) || expiryDays < 1) expiryDays = 3;

            startconn();
            admin.updatePlatformSettings(chkRequireGstin.Checked, chkManualApproval.Checked, radius, expiryDays, chkBroadcastAlerts.Checked);
            txtDefaultRadius.Text = radius.ToString();
            txtAutoExpiryDays.Text = expiryDays.ToString();

            lblSettingsSaved.Text = "Platform settings saved to database (Radius: " + radius + " km, Auto-Expiry: " + expiryDays + " days).";
            lblSettingsSaved.Visible = true;
        }
    }
}
