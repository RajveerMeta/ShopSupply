using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Pages
{
    public partial class Login : Page
    {
        protected Label lblLoginError;

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            lblLoginError.Text = "";
            lblLoginError.Visible = false;

            if (txtEmail.Text.Trim() == "" || txtPassword.Text == "")
            {
                lblLoginError.Text = "Please enter email and password";
                lblLoginError.Visible = true;
                return;
            }

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            if (string.Equals(email, "admin@shopsupply.in", StringComparison.OrdinalIgnoreCase) && password == "admin123")
            {
                Session["UserId"] = "0";
                Session["ShopName"] = "ShopSupply Admin";
                Session["OwnerName"] = "Platform Admin";
                Session["Email"] = email;
                Session["Role"] = "Admin";
                Response.Redirect("~/Admin/Dashboard.aspx");
                return;
            }

            if (string.Equals(email, "shop@shopsupply.in", StringComparison.OrdinalIgnoreCase) && password == "shop123")
            {
                Session["UserId"] = "1";
                Session["ShopName"] = "Green Valley Provisions";
                Session["OwnerName"] = "Rajesh Mehta";
                Session["Email"] = email;
                Session["Role"] = "Shop";
                Response.Redirect("~/Shop/Dashboard.aspx");
                return;
            }

            DataSet ds = null;

            try
            {
                Users_bl user = new Users_bl();
                user.getcon();

                ds = user.login(email, password);
            }
            catch (Exception)
            {
                lblLoginError.Text = "Database unavailable. Use Demo Shopkeeper or Demo Admin login below.";
                lblLoginError.Visible = true;
                return;
            }

            if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                Session["UserId"] = ds.Tables[0].Rows[0]["Id"].ToString();
                Session["ShopName"] = ds.Tables[0].Rows[0]["ShopName"].ToString();
                Session["OwnerName"] = ds.Tables[0].Rows[0]["OwnerName"].ToString();
                Session["Email"] = ds.Tables[0].Rows[0]["Email"].ToString();
                Session["Role"] = "Shop";

                Response.Redirect("~/Shop/Dashboard.aspx");
            }
            else
            {
                lblLoginError.Text = "Invalid email or password";
                lblLoginError.Visible = true;
            }
        }

        protected void btnDemoShop_Click(object sender, EventArgs e)
        {
            Session["UserId"] = "1";
            Session["ShopName"] = "Green Valley Provisions";
            Session["OwnerName"] = "Rajesh Mehta";
            Session["Email"] = "shop@shopsupply.in";
            Session["Role"] = "Shop";
            Response.Redirect("~/Shop/Dashboard.aspx");
        }

        protected void btnDemoAdmin_Click(object sender, EventArgs e)
        {
            Session["UserId"] = "0";
            Session["ShopName"] = "ShopSupply Admin";
            Session["OwnerName"] = "Platform Admin";
            Session["Email"] = "admin@shopsupply.in";
            Session["Role"] = "Admin";
            Response.Redirect("~/Admin/Dashboard.aspx");
        }
    }
}
