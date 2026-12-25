<%@ Page Title="Create Account - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="ShopSupply.Pages.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Scoped Refined CSS for Register Page */
        .register-section {
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: calc(100vh - 140px);
            background-color: var(--cream, #f6f3ec);
            padding: 4.5rem 1.5rem 5.5rem;
            color: var(--ink, #102622);
            box-sizing: border-box;
        }

        .register-container {
            width: 100%;
            max-width: 500px;
            margin: 0 auto;
            background: #ffffff;
            border: 1px solid var(--line, #d6ded7);
            border-radius: 12px;
            padding: 3rem 2.5rem;
            box-shadow: 0 10px 32px rgba(16, 38, 34, 0.06);
            box-sizing: border-box;
        }

        .register-header {
            margin-bottom: 2rem;
            text-align: center;
        }

        .register-eyebrow {
            font: 600 11px var(--mono, 'DM Mono', monospace);
            text-transform: uppercase;
            letter-spacing: .12em;
            color: var(--orange, #ff5b2b);
            margin-bottom: 0.75rem;
            display: block;
        }

        .register-title {
            font: 800 32px/1.2 var(--display, Manrope, sans-serif);
            letter-spacing: -.03em;
            color: var(--ink, #102622);
            margin: 0 0 0.5rem;
        }

        .register-subtitle {
            font-size: 14.5px;
            color: var(--muted, #71807a);
            line-height: 1.55;
            margin: 0;
        }

        .register-form {
            display: flex;
            flex-direction: column;
            gap: 1.25rem;
        }

        .register-form-group {
            display: flex;
            flex-direction: column;
        }

        .register-label {
            font: 700 12.5px var(--display, Manrope, sans-serif);
            color: var(--ink, #102622);
            margin-bottom: 6px;
        }

        .register-input {
            width: 100%;
            height: 48px;
            padding: 0 16px;
            font-size: 14.5px;
            border: 1px solid var(--line, #d6ded7);
            border-radius: 6px;
            background-color: #ffffff;
            color: var(--ink, #102622);
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
            box-sizing: border-box;
            font-family: inherit;
        }

        .register-input::placeholder {
            color: #9db1a8;
        }

        .register-input:focus {
            outline: none;
            border-color: var(--orange, #ff5b2b);
            box-shadow: 0 0 0 3px rgba(255, 91, 43, 0.15);
        }
        
        .register-terms {
            display: flex;
            align-items: center;
            gap: 10px;
            color: var(--ink-soft, #31504a);
            font-size: 13px;
            margin: 0.25rem 0 0.25rem;
        }

        .register-terms input[type="checkbox"] {
            width: 16px;
            height: 16px;
            cursor: pointer;
            accent-color: var(--orange, #ff5b2b);
        }

        .register-terms label {
            cursor: pointer;
            margin-bottom: 0;
            font-weight: 500;
        }

        .register-field-error {
            display: block;
            color: #dc2626;
            font-size: 12px;
            font-weight: 600;
            margin-top: 5px;
        }

        .register-submit {
            width: 100%;
            height: 50px;
            font: 700 13px var(--display, Manrope, sans-serif);
            letter-spacing: .06em;
            text-transform: uppercase;
            background-color: var(--ink, #102622);
            color: #ffffff;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-top: 0.5rem;
        }

        .register-submit:hover {
            background-color: var(--orange, #ff5b2b);
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(255, 91, 43, 0.25);
        }

        .register-submit:focus {
            outline: none;
            box-shadow: 0 0 0 3px rgba(16, 38, 34, 0.3);
        }

        .register-divider {
            width: 100%;
            height: 1px;
            background-color: var(--line, #d6ded7);
            margin: 2rem 0 1.5rem;
        }

        .register-login {
            text-align: center;
            font-size: 13.5px;
            color: var(--muted, #71807a);
        }

        .register-login p {
            margin: 0 0 0.5rem;
        }

        .register-login-link {
            display: inline-block;
            color: var(--ink, #102622);
            font: 700 13.5px var(--display, Manrope, sans-serif);
            text-decoration: none;
            border-bottom: 1px solid var(--ink, #102622);
            padding-bottom: 2px;
            transition: color 0.2s, border-color 0.2s;
        }

        .register-login-link:hover {
            color: var(--orange, #ff5b2b);
            border-color: var(--orange, #ff5b2b);
        }

        /* Responsive adjustments */
        @media (max-width: 480px) {
            .register-section {
                padding: 3rem 1.25rem 4rem;
            }
            .register-container {
                padding: 2.25rem 1.5rem;
            }
            .register-title {
                font-size: 28px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <main id="top" class="register-section">
        <div class="register-container">
            
            <header class="register-header">
                <span class="register-eyebrow">ShopSupply Account</span>
                <h1 class="register-title">Create your account.</h1>
                <p class="register-subtitle">Join the local shop network and start sourcing with confidence.</p>
            </header>

            <div class="register-form">
                
                <div class="register-form-group">
                    <asp:Label ID="lblShopName" runat="server" AssociatedControlID="txtShopName" CssClass="register-label">Shop name</asp:Label>
                    <asp:TextBox ID="txtShopName" runat="server" ClientIDMode="Static" CssClass="form-control register-input" MaxLength="150" placeholder="Enter your shop name"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvShopName" runat="server" ControlToValidate="txtShopName" ValidationGroup="RegisterGroup" Display="Dynamic" CssClass="register-field-error" ErrorMessage="Shop name is required." />
                </div>

                <div class="register-form-group">
                    <asp:Label ID="lblFullName" runat="server" AssociatedControlID="txtFullName" CssClass="register-label">Full name</asp:Label>
                    <asp:TextBox ID="txtFullName" runat="server" ClientIDMode="Static" CssClass="form-control register-input" MaxLength="150" placeholder="Enter your full name"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" ValidationGroup="RegisterGroup" Display="Dynamic" CssClass="register-field-error" ErrorMessage="Full name is required." />
                </div>

                <div class="register-form-group">
                    <asp:Label ID="lblEmail" runat="server" AssociatedControlID="txtEmail" CssClass="register-label">Email address</asp:Label>
                    <asp:TextBox ID="txtEmail" runat="server" ClientIDMode="Static" CssClass="form-control register-input" TextMode="Email" MaxLength="150" placeholder="Enter your email address"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ValidationGroup="RegisterGroup" Display="Dynamic" CssClass="register-field-error" ErrorMessage="Email address is required." />
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ValidationGroup="RegisterGroup" Display="Dynamic" CssClass="register-field-error" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" ErrorMessage="Please enter a valid email address." />
                </div>

                <div class="register-form-group">
                    <asp:Label ID="lblPhone" runat="server" AssociatedControlID="txtPhone" CssClass="register-label">Phone number</asp:Label>
                    <asp:TextBox ID="txtPhone" runat="server" ClientIDMode="Static" CssClass="form-control register-input" TextMode="Phone" MaxLength="30" placeholder="Enter your phone number"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" ValidationGroup="RegisterGroup" Display="Dynamic" CssClass="register-field-error" ErrorMessage="Phone number is required." />
                    <asp:CustomValidator ID="cvPhone" runat="server" ControlToValidate="txtPhone" ValidationGroup="RegisterGroup" Display="Dynamic" CssClass="register-field-error" ClientValidationFunction="validatePhoneField" OnServerValidate="cvPhone_ServerValidate" ErrorMessage="Please enter a valid phone number (10 to 15 digits)." />
                </div>

                <div class="register-form-group">
                    <asp:Label ID="lblPassword" runat="server" AssociatedControlID="txtPassword" CssClass="register-label">Password</asp:Label>
                    <asp:TextBox ID="txtPassword" runat="server" ClientIDMode="Static" CssClass="form-control register-input" TextMode="Password" MaxLength="255" placeholder="Create a password (min. 8 characters)"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ValidationGroup="RegisterGroup" Display="Dynamic" CssClass="register-field-error" ErrorMessage="Password is required." />
                    <asp:CustomValidator ID="cvPassword" runat="server" ControlToValidate="txtPassword" ValidationGroup="RegisterGroup" Display="Dynamic" CssClass="register-field-error" ClientValidationFunction="validatePasswordField" OnServerValidate="cvPassword_ServerValidate" ErrorMessage="Password must be at least 8 characters and cannot contain only whitespace." />
                </div>

                <div class="register-form-group">
                    <asp:Label ID="lblConfirmPassword" runat="server" AssociatedControlID="txtConfirmPassword" CssClass="register-label">Confirm password</asp:Label>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" ClientIDMode="Static" CssClass="form-control register-input" TextMode="Password" MaxLength="255" placeholder="Confirm your password"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword" ValidationGroup="RegisterGroup" Display="Dynamic" CssClass="register-field-error" ErrorMessage="Please confirm your password." />
                    <asp:CompareValidator ID="cvConfirmPassword" runat="server" ControlToCompare="txtPassword" ControlToValidate="txtConfirmPassword" Operator="Equal" Type="String" ValidationGroup="RegisterGroup" Display="Dynamic" CssClass="register-field-error" ErrorMessage="Passwords do not match." />
                </div>

                <div class="register-form-group">
                    <div class="register-terms">
                        <asp:CheckBox ID="chkTerms" runat="server" ClientIDMode="Static" Text="I agree to the Terms & Privacy Policy" />
                    </div>
                    <asp:CustomValidator ID="cvTerms" runat="server" ValidationGroup="RegisterGroup" Display="Dynamic" CssClass="register-field-error" ClientValidationFunction="validateTermsField" OnServerValidate="cvTerms_ServerValidate" ErrorMessage="Please agree to Terms and Privacy Policy." />
                </div>

                <asp:Label ID="lblRegisterError" runat="server" ForeColor="Red" Visible="false" style="display:block; font-size:13.5px; font-weight:600; text-align:center;"></asp:Label>

                <asp:Button ID="btnRegister" runat="server" Text="CREATE ACCOUNT &rarr;" CssClass="btn register-submit" ValidationGroup="RegisterGroup" OnClick="btnRegister_Click" />

            </div>

            <script type="text/javascript">
                function validatePhoneField(sender, args) {
                    var value = (args.Value || '').trim();
                    var digits = value.replace(/\D/g, '');
                    var formatOk = /^\+?[0-9][0-9\s\-()]{6,29}$/.test(value);
                    args.IsValid = formatOk && digits.length >= 10 && digits.length <= 15 && value.length <= 30;
                }

                function validatePasswordField(sender, args) {
                    var value = args.Value || '';
                    args.IsValid = value.trim().length > 0 && value.length >= 8 && value.length <= 255;
                }

                function validateTermsField(sender, args) {
                    var chk = document.getElementById('chkTerms');
                    args.IsValid = !!(chk && chk.checked);
                }
            </script>

            <div class="register-divider" aria-hidden="true"></div>

            <div class="register-login">
                <p>Already have an account?</p>
                <asp:HyperLink ID="lnkLogin" runat="server" CssClass="register-login-link" NavigateUrl="~/Pages/Login.aspx">Sign in &rarr;</asp:HyperLink>
            </div>

        </div>
    </main>
</asp:Content>
<asp:Content ID="Content3" runat="server" contentplaceholderid="ContentPlaceHolder1">
</asp:Content>
