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

            DataSet ds = null;

            try
            {
                Users_bl user = new Users_bl();
                user.getcon();

                ds = user.login(txtEmail.Text.Trim(), txtPassword.Text);
            }
            catch (Exception)
            {
                lblLoginError.Text = "Login failed. Please try again.";
                lblLoginError.Visible = true;
                return;
            }

            if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                Session["UserId"] = ds.Tables[0].Rows[0]["Id"].ToString();
                Session["ShopName"] = ds.Tables[0].Rows[0]["ShopName"].ToString();
                Session["OwnerName"] = ds.Tables[0].Rows[0]["OwnerName"].ToString();
                Session["Email"] = ds.Tables[0].Rows[0]["Email"].ToString();

                Response.Redirect("~/Shop/Dashboard.aspx");
            }
            else
            {
                lblLoginError.Text = "Invalid email or password";
                lblLoginError.Visible = true;
            }
        }
    }
}
