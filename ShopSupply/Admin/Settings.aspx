<%@ Page Title="Platform Settings - ShopSupply Admin" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Settings.aspx.cs" Inherits="ShopSupply.Admin.Settings" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="<%= ResolveUrl("~/Content/shop.css") %>" />
</asp:Content>

<asp:Content ID="ContentEmpty" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <div class="shop-portal">
        <div class="shop-topbar">
            <div class="shop-topbar-inner">
                <div class="shop-identity">
                    <div class="shop-avatar-badge" aria-hidden="true">AD</div>
                    <div class="shop-identity-info">
                        <h2>ShopSupply Admin Console <span class="badge-pill status-active" style="font-size:10px; padding:2px 8px;">Super Admin</span></h2>
                        <p>Platform Operations &bull; B2B Retail Network Oversight</p>
                    </div>
                </div>
                <div class="shop-topbar-actions">
                    <a href="<%= ResolveUrl("~/Pages/BrowseStock.aspx") %>" class="btn-shop btn-shop-outline btn-shop-sm" style="color:#ffffff; border-color:rgba(255,255,255,0.2);">View Live Marketplace &rarr;</a>
                </div>
            </div>
            <div class="shop-container">
                <nav class="shop-subnav" aria-label="Admin Navigation">
                    <a href="Dashboard.aspx">Overview</a>
                    <a href="ManageShops.aspx">Shopkeepers <span class="shop-subnav-badge"><asp:Literal ID="litPendingShopBadge" runat="server" Text="0" /></span></a>
                    <a href="Connections.aspx">Connections</a>
                    <a href="ManageListings.aspx">Needs &amp; Surplus</a>
                    <a href="ManageRequests.aspx">Requests &amp; Orders</a>
                    <a href="Categories.aspx">Categories</a>
                    <a href="Reports.aspx">Reports</a>
                    <a href="Settings.aspx" class="is-active">Settings</a>
                </nav>
            </div>
        </div>

        <div class="shop-container">
            <header class="shop-page-header">
                <div class="shop-page-title-group">
                    <nav class="shop-breadcrumbs" aria-label="Breadcrumb">
                        <a href="Dashboard.aspx">Overview</a>
                        <span class="sep">/</span>
                        <span>Platform Settings</span>
                    </nav>
                    <h1 class="shop-page-title">Platform Rules &amp; Configuration</h1>
                    <p class="shop-page-subtitle">Manage shopkeeper verification rules, local matching defaults, and urgent low-stock broadcast alerts.</p>
                </div>
            </header>

            <asp:Label ID="lblSettingsSaved" runat="server" Visible="false" style="display:block; margin-bottom:1.25rem; padding:10px 14px; border-radius:8px; background:var(--status-active-bg); color:var(--status-active-text); border:1px solid var(--status-active-border); font:600 13px var(--sans);"></asp:Label>

            <div style="display:flex; flex-direction:column; gap:20px; max-width:860px;">
                <!-- 1. Verification Rules -->
                <div class="shop-card">
                    <div class="shop-card-header">
                        <h3 class="shop-card-title">1. Verification Rules</h3>
                    </div>
                    <div class="shop-card-body" style="display:flex; flex-direction:column; gap:12px;">
                        <label style="display:flex; align-items:center; justify-content:space-between; cursor:pointer;">
                            <div>
                                <strong style="font-size:14px; color:var(--ink); display:block;">Require GSTIN Verification</strong>
                                <span style="font-size:12.5px; color:var(--muted);">Shops must submit a valid GSTIN before posting surplus or accepting Needs.</span>
                            </div>
                            <asp:CheckBox ID="chkRequireGstin" runat="server" Checked="true" />
                        </label>
                        <label style="display:flex; align-items:center; justify-content:space-between; cursor:pointer;">
                            <div>
                                <strong style="font-size:14px; color:var(--ink); display:block;">Manual Admin Approval Before Trading</strong>
                                <span style="font-size:12.5px; color:var(--muted);">Hold newly registered shops in Pending Verification until approved by an Admin.</span>
                            </div>
                            <asp:CheckBox ID="chkManualApproval" runat="server" Checked="true" />
                        </label>
                    </div>
                </div>

                <!-- 2. Matching & Radius -->
                <div class="shop-card">
                    <div class="shop-card-header">
                        <h3 class="shop-card-title">2. Matching &amp; Radius</h3>
                    </div>
                    <div class="shop-card-body">
                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="txtDefaultRadius">Default Nearby Radius (km)</label>
                                <asp:TextBox ID="txtDefaultRadius" runat="server" ClientIDMode="Static" TextMode="Number" CssClass="shop-input" Text="5" min="1"></asp:TextBox>
                            </div>
                            <div class="shop-form-group">
                                <label class="shop-label" for="txtAutoExpiryDays">Auto-Expiry Days for Unaccepted Need Posts</label>
                                <asp:TextBox ID="txtAutoExpiryDays" runat="server" ClientIDMode="Static" TextMode="Number" CssClass="shop-input" Text="3" min="1"></asp:TextBox>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- 3. Notification Rules -->
                <div class="shop-card">
                    <div class="shop-card-header">
                        <h3 class="shop-card-title">3. Notification Rules</h3>
                    </div>
                    <div class="shop-card-body" style="display:flex; flex-direction:column; gap:12px;">
                        <label style="display:flex; align-items:center; justify-content:space-between; cursor:pointer;">
                            <div>
                                <strong style="font-size:14px; color:var(--ink); display:block;">Urgent Low-Stock Broadcast Alerts</strong>
                                <span style="font-size:12.5px; color:var(--muted);">Automatically notify nearby shops with matching surplus when an urgent Need Request is posted.</span>
                            </div>
                            <asp:CheckBox ID="chkBroadcastAlerts" runat="server" Checked="true" />
                        </label>
                    </div>
                </div>

                <div style="display:flex; justify-content:flex-end;">
                    <asp:Button ID="btnSavePlatformSettings" runat="server" CssClass="btn-shop btn-shop-primary" Text="Save Platform Settings" OnClick="btnSavePlatformSettings_Click" />
                </div>
            </div>
        </div>
    </div>
    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
</asp:Content>
