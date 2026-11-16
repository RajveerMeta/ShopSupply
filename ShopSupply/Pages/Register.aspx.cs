using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Pages
{
    public partial class Register : Page
    {
        protected Label lblRegisterError;

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            lblRegisterError.Text = "";
            lblRegisterError.Visible = false;

            if (txtFullName.Text.Trim() == "" || txtEmail.Text.Trim() == "" || txtPassword.Text == "" || txtConfirmPassword.Text == "")
            {
                lblRegisterError.Text = "Please fill all required fields";
                lblRegisterError.Visible = true;
                return;
            }

            if (txtPassword.Text != txtConfirmPassword.Text)
            {
                lblRegisterError.Text = "Passwords do not match";
                lblRegisterError.Visible = true;
                return;
            }

            if (!chkTerms.Checked)
            {
                lblRegisterError.Text = "Please agree to Terms and Privacy Policy";
                lblRegisterError.Visible = true;
                return;
            }

            try
            {
                Users_bl user = new Users_bl();
                user.getcon();

                DataSet ds = user.selectByEmail(txtEmail.Text.Trim());

                if (ds.Tables[0].Rows.Count > 0)
                {
                    lblRegisterError.Text = "Email already registered. Please sign in";
                    lblRegisterError.Visible = true;
                    return;
                }

                user.insert(txtFullName.Text.Trim(), txtEmail.Text.Trim(), txtPassword.Text);
                Response.Redirect("~/Pages/Login.aspx");
            }
            catch (Exception)
            {
                lblRegisterError.Text = "Registration failed. Please try again.";
                lblRegisterError.Visible = true;
            }
        }
    }
}
