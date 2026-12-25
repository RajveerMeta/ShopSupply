<%@ Page Title="Reports & Insights - ShopSupply Admin" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="ShopSupply.Admin.Reports" %>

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
                    <a href="Reports.aspx" class="is-active">Reports</a>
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
                        <span>Reports &amp; Insights</span>
                    </nav>
                    <h1 class="shop-page-title">Network Reports &amp; Insights</h1>
                    <p class="shop-page-subtitle">Analyze most requested low-stock items, top supplying shopkeepers, and fulfillment speed across areas.</p>
                </div>
                <div class="shop-header-actions">
                    <asp:Button ID="btnExportCsv" runat="server" CssClass="btn-shop btn-shop-dark btn-shop-sm" Text="Export CSV" OnClick="btnExportCsv_Click" />
                </div>
            </header>

            <div class="shop-toolbar">
                <div class="shop-filter-group" style="width:100%; justify-content:space-between;">
                    <div style="display:flex; gap:10px; flex-wrap:wrap;">
                        <asp:DropDownList ID="ddlReportRange" runat="server" CssClass="shop-select" AutoPostBack="True" OnSelectedIndexChanged="ddlFilter_SelectedIndexChanged">
                            <asp:ListItem Value="7" Text="Last 7 Days" />
                            <asp:ListItem Value="30" Text="Last 30 Days" Selected="True" />
                            <asp:ListItem Value="90" Text="Last 90 Days" />
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlReportArea" runat="server" CssClass="shop-select" AutoPostBack="True" OnSelectedIndexChanged="ddlFilter_SelectedIndexChanged" AppendDataBoundItems="True">
                            <asp:ListItem Value="" Text="All Areas" />
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlReportCategory" runat="server" CssClass="shop-select" AutoPostBack="True" OnSelectedIndexChanged="ddlFilter_SelectedIndexChanged" AppendDataBoundItems="True">
                            <asp:ListItem Value="" Text="All Categories" />
                        </asp:DropDownList>
                    </div>
                </div>
            </div>

            <!-- Insight Summary Cards -->
            <div style="display:grid; grid-template-columns:repeat(3, minmax(0, 1fr)); gap:18px; margin-bottom:24px;">
                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.25rem;">
                        <span style="font:600 11px var(--mono); color:var(--muted); text-transform:uppercase;">Most Requested Low-Stock Items</span>
                        <div style="font:800 20px var(--display); color:var(--ink); margin:8px 0 4px;"><asp:Literal ID="litTopItemName" runat="server" Text="No Data" /></div>
                        <span style="font:12px var(--mono); color:var(--orange-dark);"><asp:Literal ID="litTopItemMeta" runat="server" Text="0 Requests" /></span>
                    </div>
                </div>
                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.25rem;">
                        <span style="font:600 11px var(--mono); color:var(--muted); text-transform:uppercase;">Top Supplying Shopkeepers</span>
                        <div style="font:800 20px var(--display); color:var(--ink); margin:8px 0 4px;"><asp:Literal ID="litTopShopName" runat="server" Text="No Data" /></div>
                        <span style="font:12px var(--mono); color:var(--status-active-text);"><asp:Literal ID="litTopShopMeta" runat="server" Text="0 Fulfilled" /></span>
                    </div>
                </div>
                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.25rem;">
                        <span style="font:600 11px var(--mono); color:var(--muted); text-transform:uppercase;">Average Acceptance Time</span>
                        <div style="font:800 20px var(--display); color:var(--status-active-text); margin:8px 0 4px;"><asp:Literal ID="litAvgAcceptTime" runat="server" Text="0 Minutes" /></div>
                        <span style="font:12px var(--mono); color:var(--muted);"><asp:Literal ID="litAvgAcceptSub" runat="server" Text="Based on accepted exchanges" /></span>
                    </div>
                </div>
            </div>

            <!-- Summary Table -->
            <div class="shop-card">
                <div class="shop-card-header">
                    <h3 class="shop-card-title">Category &amp; Area Fulfillment Summary</h3>
                </div>
                <div class="shop-table-wrapper">
                    <asp:GridView ID="gvReportSummary" runat="server"
                        AutoGenerateColumns="False"
                        CssClass="shop-gridview shop-table"
                        GridLines="None">
                        <HeaderStyle CssClass="gridview-header" />
                        <RowStyle CssClass="gridview-row" />
                        <AlternatingRowStyle CssClass="gridview-row-alt" />
                        <Columns>
                            <asp:BoundField DataField="ItemName" HeaderText="Item" />
                            <asp:BoundField DataField="Category" HeaderText="Category" />
                            <asp:BoundField DataField="Area" HeaderText="Area" />
                            <asp:BoundField DataField="NeedsCount" HeaderText="Low-Stock Needs" />
                            <asp:BoundField DataField="FulfilledCount" HeaderText="Fulfilled" />
                            <asp:BoundField DataField="AvgAcceptTime" HeaderText="Avg Acceptance" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>
    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
</asp:Content>
