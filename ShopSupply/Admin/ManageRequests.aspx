<%@ Page Title="Requests & Orders - ShopSupply Admin" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ManageRequests.aspx.cs" Inherits="ShopSupply.Admin.ManageRequests" %>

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
                    <a href="ManageShops.aspx">Shopkeepers <span class="shop-subnav-badge">4</span></a>
                    <a href="Connections.aspx">Connections</a>
                    <a href="ManageListings.aspx">Needs &amp; Surplus</a>
                    <a href="ManageRequests.aspx" class="is-active">Requests &amp; Orders</a>
                    <a href="Categories.aspx">Categories</a>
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
                        <span>Requests &amp; Orders</span>
                    </nav>
                    <h1 class="shop-page-title">Exchange Requests &amp; Disputes</h1>
                    <p class="shop-page-subtitle">Track all shop-to-shop Need fulfillments and surplus orders, and resolve any disputed transactions.</p>
                </div>
            </header>

            <asp:Label ID="lblReqNotice" runat="server" Visible="false" style="display:block; margin-bottom:1.25rem; padding:10px 14px; border-radius:8px; background:var(--status-active-bg); color:var(--status-active-text); border:1px solid var(--status-active-border); font:600 13px var(--sans);"></asp:Label>

            <div class="shop-toolbar">
                <div style="display:flex; gap:6px; flex-wrap:wrap;">
                    <button type="button" class="filter-tab-pill is-active" data-req-filter="all">All Exchanges</button>
                    <button type="button" class="filter-tab-pill" data-req-filter="pending">Pending Acceptance</button>
                    <button type="button" class="filter-tab-pill" data-req-filter="progress">Accepted / In Progress</button>
                    <button type="button" class="filter-tab-pill" data-req-filter="completed">Completed</button>
                    <button type="button" class="filter-tab-pill" data-req-filter="disputed">Disputed / Cancelled</button>
                </div>
            </div>

            <div class="shop-card">
                <div class="shop-table-wrapper">
                    <asp:GridView ID="gvAdminRequests" runat="server"
                        ClientIDMode="Static"
                        AutoGenerateColumns="False"
                        CssClass="shop-gridview shop-table"
                        GridLines="None"
                        OnRowDataBound="gvAdminRequests_RowDataBound"
                        OnRowCommand="gvAdminRequests_RowCommand">
                        <HeaderStyle CssClass="gridview-header" />
                        <RowStyle CssClass="gridview-row" />
                        <AlternatingRowStyle CssClass="gridview-row-alt" />
                        <Columns>
                            <asp:TemplateField HeaderText="Request ID">
                                <ItemTemplate>
                                    <span style="font:700 13px var(--mono); color:var(--ink);"><%# Eval("RequestId") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Requesting Shop">
                                <ItemTemplate>
                                    <strong><%# Eval("RequestingShop") %></strong>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Supplying Shop">
                                <ItemTemplate>
                                    <strong><%# Eval("SupplyingShop") %></strong>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Item &amp; Qty">
                                <ItemTemplate>
                                    <span style="font:600 13px var(--sans);"><%# Eval("ItemQty") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class='badge-pill status-<%# Eval("StatusClass") %>'>
                                        <span class="badge-dot"></span> <%# Eval("StatusText") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Updated At">
                                <ItemTemplate>
                                    <span style="font:12px var(--mono); color:var(--muted);"><%# Eval("UpdatedAt") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="text-right" ItemStyle-HorizontalAlign="Right">
                                <ItemTemplate>
                                    <div style="display:flex; gap:6px; justify-content:flex-end;">
                                        <asp:LinkButton ID="lbResolve" runat="server" CommandName="ResolveDispute" CommandArgument='<%# Eval("RequestId") %>' Visible='<%# Eval("FilterKey").ToString() == "disputed" %>' CssClass="btn-shop btn-shop-primary btn-shop-sm">Resolve Dispute</asp:LinkButton>
                                        <asp:LinkButton ID="lbForceClose" runat="server" CommandName="ForceClose" CommandArgument='<%# Eval("RequestId") %>' Visible='<%# Eval("FilterKey").ToString() != "completed" %>' CssClass="btn-shop btn-shop-outline btn-shop-sm">Force Close</asp:LinkButton>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>

    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
    <script>
        document.querySelectorAll('.filter-tab-pill[data-req-filter]').forEach(function (tab) {
            tab.addEventListener('click', function () {
                document.querySelectorAll('.filter-tab-pill[data-req-filter]').forEach(function (t) { t.classList.remove('is-active'); });
                this.classList.add('is-active');
                var key = this.getAttribute('data-req-filter');
                document.querySelectorAll('#gvAdminRequests tbody tr').forEach(function (row) {
                    if (!row.hasAttribute('data-req-key')) return;
                    row.style.display = (key === 'all' || row.getAttribute('data-req-key') === key) ? '' : 'none';
                });
            });
        });
    </script>
</asp:Content>
