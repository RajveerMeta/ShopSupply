
using System;
using System.Data;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Pages
{
    public partial class Register : Page
    {
        Users_bl user;
        DataSet ds;
        protected Label lblRegisterError;

        void startconn()
        {
            user = new Users_bl();
            user.getcon();
        }

        protected void Page_Init(object sender, EventArgs e)
        {
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            lblRegisterError.Text = "";
            lblRegisterError.Visible = false;

            string shopName = txtShopName.Text.Trim();
            string ownerName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string password = txtPassword.Text;
            string confirmPassword = txtConfirmPassword.Text;

            if (shopName == "")
            {
                ShowError("Please enter your shop name.");
                return;
            }

            if (shopName.Length > 150)
            {
                ShowError("Shop name must not exceed 150 characters.");
                return;
            }

            if (ownerName == "")
            {
                ShowError("Please enter your full name.");
                return;
            }

            if (ownerName.Length > 150)
            {
                ShowError("Full name must not exceed 150 characters.");
                return;
            }

            if (email == "")
            {
                ShowError("Please enter your email address.");
                return;
            }

            if (email.Length > 150 || !Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                ShowError("Please enter a valid email address.");
                return;
            }

            if (phone == "")
            {
                ShowError("Please enter your phone number.");
                return;
            }

            string digits = Regex.Replace(phone, @"\D", "");

            if (phone.Length > 30 || digits.Length < 10 || digits.Length > 15 ||
                !Regex.IsMatch(phone, @"^\+?[0-9\s\-()]+$"))
            {
                ShowError("Please enter a valid phone number (10 to 15 digits).");
                return;
            }

            if (password == "")
            {
                ShowError("Please enter a password.");
                return;
            }

            if (string.IsNullOrWhiteSpace(password))
            {
                ShowError("Password cannot contain only whitespace.");
                return;
            }

            if (password.Length < 8)
            {
                ShowError("Password must be at least 8 characters long.");
                return;
            }

            if (password.Length > 255)
            {
                ShowError("Password must not exceed 255 characters.");
                return;
            }

            if (password != confirmPassword)
            {
                ShowError("Passwords do not match.");
                return;
            }

            if (!chkTerms.Checked)
            {
                ShowError("Please agree to Terms and Privacy Policy.");
                return;
            }

            if (!Page.IsValid)
            {
                return;
            }

            startconn();
            ds = user.selectByEmail(email);

            if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                ShowError("Email already registered. Please sign in.");
                return;
            }

            user.insert(shopName, ownerName, email, password, phone);
            Response.Redirect("~/Pages/Login.aspx");
        }

        protected void cvPhone_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string digits = Regex.Replace(args.Value ?? "", @"\D", "");
            args.IsValid = digits.Length >= 10 && digits.Length <= 15;
        }

        protected void cvPassword_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = !string.IsNullOrWhiteSpace(args.Value)
                && args.Value.Length >= 8
                && args.Value.Length <= 255;
        }

        protected void cvTerms_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = chkTerms.Checked;
        }

        private void ShowError(string message)
        {
            lblRegisterError.Text = message;
            lblRegisterError.Visible = true;
        }
    }
}
