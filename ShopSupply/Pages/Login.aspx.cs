using System;
using System.Data;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Pages
{
    public partial class Login : Page
    {
        Users_bl user;
        DataSet ds;
        protected Label lblLoginError;

        void startconn()
        {
            user = new Users_bl();
            user.getcon();
        }

        protected void Page_Init(object sender, EventArgs e)
        {
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            lblLoginError.Text = "";
            lblLoginError.Visible = false;

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            if (email == "")
            {
                lblLoginError.Text = "Please enter your email.";
                lblLoginError.Visible = true;
                return;
            }

            if (email.Length > 150 || !Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                lblLoginError.Text = "Please enter a valid email address.";
                lblLoginError.Visible = true;
                return;
            }

            if (password == "")
            {
                lblLoginError.Text = "Please enter your password.";
                lblLoginError.Visible = true;
                return;
            }

            if (!Page.IsValid)
            {
                return;
            }

            startconn();
            ds = user.login(email, password);

            if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                string role = ds.Tables[0].Rows[0]["Role"].ToString().Trim();

                if (role.ToLower() == "admin")
                {
                    Session["UserId"] = ds.Tables[0].Rows[0]["Id"].ToString();
                    Session["ShopName"] = ds.Tables[0].Rows[0]["ShopName"].ToString();
                    Session["OwnerName"] = ds.Tables[0].Rows[0]["OwnerName"].ToString();
                    Session["Email"] = ds.Tables[0].Rows[0]["Email"].ToString();
                    Session["Role"] = "Admin";
                    Response.Redirect("~/Admin/Dashboard.aspx");
                }
                else if (role.ToLower() == "shop")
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
                    Session.Clear();
                    lblLoginError.Text = "Invalid user role.";
                    lblLoginError.Visible = true;
                }
            }
            else
            {
                Session.Clear();
                lblLoginError.Text = "Invalid email or password.";
                lblLoginError.Visible = true;
            }
        }
    }
}
