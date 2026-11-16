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
                    <asp:Label ID="lblFullName" runat="server" AssociatedControlID="txtFullName" CssClass="register-label">Full name</asp:Label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control register-input" placeholder="Enter your full name"></asp:TextBox>
                </div>

                <div class="register-form-group">
                    <asp:Label ID="lblEmail" runat="server" AssociatedControlID="txtEmail" CssClass="register-label">Email address</asp:Label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control register-input" TextMode="Email" placeholder="Enter your email address"></asp:TextBox>
                </div>

                <div class="register-form-group">
                    <asp:Label ID="lblPassword" runat="server" AssociatedControlID="txtPassword" CssClass="register-label">Password</asp:Label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control register-input" TextMode="Password" placeholder="Create a password"></asp:TextBox>
                </div>

                <div class="register-form-group">
                    <asp:Label ID="lblConfirmPassword" runat="server" AssociatedControlID="txtConfirmPassword" CssClass="register-label">Confirm password</asp:Label>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control register-input" TextMode="Password" placeholder="Confirm your password"></asp:TextBox>
                </div>

                <div class="register-terms">
                    <asp:CheckBox ID="chkTerms" runat="server" Text="I agree to the Terms & Privacy Policy" />
                </div>

                <asp:Label ID="lblRegisterError" runat="server" ForeColor="Red" Visible="false" style="display:block; font-size:13.5px; font-weight:600; text-align:center;"></asp:Label>

                <asp:Button ID="btnRegister" runat="server" Text="CREATE ACCOUNT &rarr;" CssClass="btn register-submit" OnClick="btnRegister_Click" />

            </div>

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
