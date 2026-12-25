<%@ Page Title="Sign In - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="ShopSupply.Pages.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Scoped Refined CSS for Login Page */
        .login-section {
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: calc(100vh - 140px);
            background-color: var(--cream, #f6f3ec);
            padding: 4.5rem 1.5rem 5.5rem;
            color: var(--ink, #102622);
            box-sizing: border-box;
        }

        .login-container {
            width: 100%;
            max-width: 460px;
            margin: 0 auto;
            background: #ffffff;
            border: 1px solid var(--line, #d6ded7);
            border-radius: 12px;
            padding: 3rem 2.5rem;
            box-shadow: 0 10px 32px rgba(16, 38, 34, 0.06);
            box-sizing: border-box;
        }

        .login-header {
            margin-bottom: 2rem;
            text-align: center;
        }

        .login-eyebrow {
            font: 600 11px var(--mono, 'DM Mono', monospace);
            text-transform: uppercase;
            letter-spacing: .12em;
            color: var(--orange, #ff5b2b);
            margin-bottom: 0.75rem;
            display: block;
        }

        .login-title {
            font: 800 32px/1.2 var(--display, Manrope, sans-serif);
            letter-spacing: -.03em;
            color: var(--ink, #102622);
            margin: 0 0 0.5rem;
        }

        .login-subtitle {
            font-size: 14.5px;
            color: var(--muted, #71807a);
            line-height: 1.55;
            margin: 0;
        }

        .login-form {
            display: flex;
            flex-direction: column;
            gap: 1.25rem;
        }

        .login-form-group {
            display: flex;
            flex-direction: column;
        }

        .login-label {
            font: 700 12.5px var(--display, Manrope, sans-serif);
            color: var(--ink, #102622);
            margin-bottom: 6px;
        }

        .login-input {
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

        .login-input::placeholder {
            color: #9db1a8;
        }

        .login-input:focus {
            outline: none;
            border-color: var(--orange, #ff5b2b);
            box-shadow: 0 0 0 3px rgba(255, 91, 43, 0.15);
        }

        .login-options {
            display: flex;
            align-items: center;
            justify-content: space-between;
            font-size: 13px;
            margin: 0.25rem 0 0.25rem;
        }

        .login-remember {
            display: flex;
            align-items: center;
            gap: 8px;
            color: var(--ink-soft, #31504a);
        }

        .login-remember input[type="checkbox"] {
            width: 16px;
            height: 16px;
            cursor: pointer;
            accent-color: var(--orange, #ff5b2b);
        }

        .login-remember label {
            cursor: pointer;
            margin-bottom: 0;
            font-weight: 500;
        }

        .login-link {
            color: var(--ink-soft, #31504a);
            font-weight: 600;
            text-decoration: none;
            border-bottom: 1px solid transparent;
            transition: color 0.2s, border-color 0.2s;
        }

        .login-link:hover {
            color: var(--orange, #ff5b2b);
            border-bottom-color: var(--orange, #ff5b2b);
        }

        .login-field-error {
            display: block;
            color: #dc2626;
            font-size: 12px;
            font-weight: 600;
            margin-top: 5px;
        }

        .login-submit {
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

        .login-submit:hover {
            background-color: var(--orange, #ff5b2b);
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(255, 91, 43, 0.25);
        }

        .login-submit:focus {
            outline: none;
            box-shadow: 0 0 0 3px rgba(16, 38, 34, 0.3);
        }

        .login-divider {
            width: 100%;
            height: 1px;
            background-color: var(--line, #d6ded7);
            margin: 2rem 0 1.5rem;
        }

        .login-register {
            text-align: center;
            font-size: 13.5px;
            color: var(--muted, #71807a);
        }

        .login-register p {
            margin: 0 0 0.5rem;
        }

        .login-register-link {
            display: inline-block;
            color: var(--ink, #102622);
            font: 700 13.5px var(--display, Manrope, sans-serif);
            text-decoration: none;
            border-bottom: 1px solid var(--ink, #102622);
            padding-bottom: 2px;
            transition: color 0.2s, border-color 0.2s;
        }

        .login-register-link:hover {
            color: var(--orange, #ff5b2b);
            border-color: var(--orange, #ff5b2b);
        }

        /* Responsive adjustments */
        @media (max-width: 480px) {
            .login-section {
                padding: 3rem 1.25rem 4rem;
            }
            .login-container {
                padding: 2.25rem 1.5rem;
            }
            .login-title {
                font-size: 28px;
            }
            .login-options {
                flex-direction: row;
                flex-wrap: wrap;
                gap: 0.75rem;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <main id="top" class="login-section">
        <div class="login-container">
            
            <header class="login-header">
                <span class="login-eyebrow">ShopSupply Account</span>
                <h1 class="login-title">Welcome back.</h1>
                <p class="login-subtitle">Sign in to continue to your ShopSupply retailer portal.</p>
            </header>

            <div class="login-form">
                
                <div class="login-form-group">
                    <asp:Label ID="lblEmail" runat="server" AssociatedControlID="txtEmail" CssClass="login-label">Email address</asp:Label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control login-input" TextMode="Email" MaxLength="150" placeholder="Enter your email address"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ValidationGroup="LoginGroup" Display="Dynamic" CssClass="login-field-error" ErrorMessage="Please enter your email." />
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ValidationGroup="LoginGroup" Display="Dynamic" CssClass="login-field-error" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" ErrorMessage="Please enter a valid email address." />
                </div>

                <div class="login-form-group">
                    <asp:Label ID="lblPassword" runat="server" AssociatedControlID="txtPassword" CssClass="login-label">Password</asp:Label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control login-input" TextMode="Password" MaxLength="255" placeholder="Enter your password"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ValidationGroup="LoginGroup" Display="Dynamic" CssClass="login-field-error" ErrorMessage="Please enter your password." />
                </div>

                <div class="login-options">
                    <div class="login-remember">
                        <asp:CheckBox ID="chkRemember" runat="server" Text="Remember me" />
                    </div>
                </div>

                <asp:Label ID="lblLoginError" runat="server" ForeColor="Red" Visible="false" style="display:block; font-size:13.5px; font-weight:600; text-align:center;"></asp:Label>

                <asp:Button ID="btnLogin" runat="server" Text="SIGN IN &rarr;" CssClass="btn login-submit" ValidationGroup="LoginGroup" OnClick="btnLogin_Click" />

            </div>

            <div class="login-divider" aria-hidden="true"></div>

            <div class="login-register">
                <p>Don't have a ShopSupply account?</p>
                <asp:HyperLink ID="lnkRegister" runat="server" CssClass="login-register-link" NavigateUrl="~/Pages/Register.aspx">Create an account &rarr;</asp:HyperLink>
            </div>

        </div>
    </main>
</asp:Content>
<asp:Content ID="Content3" runat="server" contentplaceholderid="ContentPlaceHolder1">
</asp:Content>
