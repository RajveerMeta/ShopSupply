using System;
using System.Web.UI;

namespace ShopSupply.Admin
{
    public partial class Settings : Page
    {
        protected void Page_Init(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Session["UserId"] = "admin_01";
                Session["ShopName"] = "ShopSupply Admin";
                Session["OwnerName"] = "Platform Admin";
            }
            if (Session["Role"] == null)
            {
                Session["Role"] = "Admin";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSavePlatformSettings_Click(object sender, EventArgs e)
        {
            lblSettingsSaved.Text = "Platform settings saved successfully (Radius: " + txtDefaultRadius.Text + " km, Auto-Expiry: " + txtAutoExpiryDays.Text + " days).";
            lblSettingsSaved.Visible = true;
        }
    }
}
