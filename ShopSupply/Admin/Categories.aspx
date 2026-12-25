<%@ Page Title="Categories & Units - ShopSupply Admin" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Categories.aspx.cs" Inherits="ShopSupply.Admin.Categories" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="<%= ResolveUrl("~/Content/shop.css") %>" />
    <style>
        .cat-split { display: grid; grid-template-columns: 0.9fr 1.4fr; gap: 24px; align-items: start; }
        @media (max-width: 900px) { .cat-split { grid-template-columns: 1fr; } }
    </style>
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
                    <a href="Categories.aspx" class="is-active">Categories</a>
                    <a href="Reports.aspx">Reports</a>
                    <a href="Settings.aspx">Settings</a>
                </nav>
            </div>
        </div>

        <div class="shop-container">
            <header class="shop-page-header">
                <div class="shop-page-title-group">
                    <nav class="shop-breadcrumbs" aria-label="Breadcrumb">
                        <a href="Dashboard.aspx">Overview</a>
                        <span class="sep">/</span>
                        <span>Categories &amp; Units</span>
                    </nav>
                    <h1 class="shop-page-title">Categories &amp; Default Units</h1>
                    <p class="shop-page-subtitle">Configure product categories, default units of measurement, and suggested low-stock alert thresholds.</p>
                </div>
            </header>

            <asp:Label ID="lblCatStatus" runat="server" Visible="false" style="display:block; margin-bottom:1.25rem; padding:10px 14px; border-radius:8px; background:var(--status-active-bg); color:var(--status-active-text); border:1px solid var(--status-active-border); font:600 13px var(--sans);"></asp:Label>

            <div class="cat-split">
                <!-- Left: Add/Edit Category Form -->
                <div class="shop-card">
                    <div class="shop-card-header">
                        <h3 class="shop-card-title"><asp:Literal ID="litFormTitle" runat="server" Text="Add New Category"></asp:Literal></h3>
                    </div>
                    <div class="shop-card-body">
                        <asp:HiddenField ID="hfEditCatId" runat="server" />
                        <div class="shop-form-group">
                            <label class="shop-label" for="txtCatName">Category Name <span class="req">*</span></label>
                            <asp:TextBox ID="txtCatName" runat="server" ClientIDMode="Static" CssClass="shop-input" placeholder="e.g. Packaging / Caps"></asp:TextBox>
                        </div>
                        <div class="shop-form-group">
                            <label class="shop-label" for="ddlDefaultUnit">Default Unit</label>
                            <asp:DropDownList ID="ddlDefaultUnit" runat="server" ClientIDMode="Static" CssClass="shop-select" style="width:100%;">
                                <asp:ListItem Value="Pieces / Caps" Text="Pieces / Caps"></asp:ListItem>
                                <asp:ListItem Value="Boxes" Text="Boxes"></asp:ListItem>
                                <asp:ListItem Value="Kg" Text="Kg"></asp:ListItem>
                                <asp:ListItem Value="Liters" Text="Liters"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="shop-form-group">
                            <label class="shop-label" for="txtThreshold">Suggested Low-Stock Threshold</label>
                            <asp:TextBox ID="txtThreshold" runat="server" ClientIDMode="Static" TextMode="Number" CssClass="shop-input" Text="5" min="1"></asp:TextBox>
                        </div>
                        <div class="shop-form-group">
                            <label style="display:flex; align-items:center; gap:8px; cursor:pointer; font-size:13.5px;">
                                <asp:CheckBox ID="chkCatActive" runat="server" Checked="true" />
                                <span>Category Active on Marketplace</span>
                            </label>
                        </div>
                        <div style="display:flex; gap:10px; justify-content:flex-end; margin-top:1rem;">
                            <asp:Button ID="btnSaveCategory" runat="server" CssClass="btn-shop btn-shop-primary btn-shop-sm" Text="Save Category" OnClick="btnSaveCategory_Click" />
                        </div>
                    </div>
                </div>

                <!-- Right: Existing Categories -->
                <div class="shop-card">
                    <div class="shop-card-header">
                        <h3 class="shop-card-title">Existing Categories</h3>
                    </div>
                    <div class="shop-table-wrapper">
                        <asp:GridView ID="gvCategories" runat="server"
                            AutoGenerateColumns="False"
                            CssClass="shop-gridview shop-table"
                            GridLines="None"
                            OnRowCommand="gvCategories_RowCommand">
                            <HeaderStyle CssClass="gridview-header" />
                            <RowStyle CssClass="gridview-row" />
                            <AlternatingRowStyle CssClass="gridview-row-alt" />
                            <Columns>
                                <asp:TemplateField HeaderText="Category">
                                    <ItemTemplate>
                                        <strong><%# Server.HtmlEncode(Eval("Name").ToString()) %></strong>
                                        <div style="font:11.5px var(--mono); color:var(--muted);">Default: <%# Server.HtmlEncode(Eval("DefaultUnit").ToString()) %> &bull; Threshold: <%# Eval("Threshold") %></div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Listings">
                                    <ItemTemplate>
                                        <strong style="font:700 13px var(--mono);"><%# Eval("ListingCount") %></strong>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Status">
                                    <ItemTemplate>
                                        <span class='badge-pill status-<%# Convert.ToBoolean(Eval("IsActive")) ? "active" : "inactive" %>'>
                                            <span class="badge-dot"></span> <%# Convert.ToBoolean(Eval("IsActive")) ? "Active" : "Paused" %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="text-right" ItemStyle-HorizontalAlign="Right">
                                    <ItemTemplate>
                                        <div style="display:flex; gap:6px; justify-content:flex-end;">
                                            <asp:LinkButton ID="lbEditCat" runat="server" CommandName="EditCat" CommandArgument='<%# Eval("Id") %>' CssClass="btn-shop btn-shop-outline btn-shop-sm">Edit</asp:LinkButton>
                                            <asp:LinkButton ID="lbToggleCat" runat="server" CommandName="ToggleCat" CommandArgument='<%# Eval("Id") %>' CssClass="btn-shop btn-shop-outline btn-shop-sm">Toggle Status</asp:LinkButton>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
</asp:Content>
