<%@ Page Title="B2B Connections - ShopSupply Admin" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Connections.aspx.cs" Inherits="ShopSupply.Admin.Connections" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="<%= ResolveUrl("~/Content/shop.css") %>" />
</asp:Content>

<asp:Content ID="ContentEmpty" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <div class="shop-portal">
        
        <!-- Admin Command Topbar -->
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
            
            <!-- Admin Subnav -->
            <div class="shop-container">
                <nav class="shop-subnav" aria-label="Admin Navigation">
                    <a href="Dashboard.aspx">Overview</a>
                    <a href="ManageShops.aspx">Shopkeepers <span class="shop-subnav-badge"><asp:Literal ID="litPendingShopBadge" runat="server" Text="0" /></span></a>
                    <a href="Connections.aspx" class="is-active">Connections</a>
                    <a href="ManageListings.aspx">Needs &amp; Surplus</a>
                    <a href="ManageRequests.aspx">Requests &amp; Orders</a>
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
                        <span>Connections</span>
                    </nav>
                    <h1 class="shop-page-title">B2B Shop-to-Shop Connections</h1>
                    <p class="shop-page-subtitle">Oversee active local retail partnerships, regional clusters, and pending connection approvals.</p>
                </div>
            </header>

            <!-- Summary Strip -->
            <div style="display:grid; grid-template-columns:repeat(3, minmax(0, 1fr)); gap:16px; margin-bottom:24px;">
                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.15rem 1.25rem;">
                        <span style="font:600 10.5px var(--mono); color:var(--muted); text-transform:uppercase;">Active Connections</span>
                        <div style="font:800 28px var(--display); color:var(--ink); margin-top:4px;"><asp:Literal ID="litActiveConnCount" runat="server" Text="0" /></div>
                    </div>
                </div>
                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.15rem 1.25rem;">
                        <span style="font:600 10.5px var(--mono); color:var(--muted); text-transform:uppercase;">Pending Invites</span>
                        <div style="font:800 28px var(--display); color:var(--orange); margin-top:4px;"><asp:Literal ID="litPendingConnCount" runat="server" Text="0" /></div>
                    </div>
                </div>
                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.15rem 1.25rem;">
                        <span style="font:600 10.5px var(--mono); color:var(--muted); text-transform:uppercase;">Regional Clusters</span>
                        <div style="font:700 15px var(--display); color:var(--ink); margin-top:8px;"><asp:Literal ID="litClustersSummary" runat="server" Text="Local Network" /></div>
                    </div>
                </div>
            </div>

            <asp:Label ID="lblConnStatus" runat="server" Visible="false" style="display:block; margin-bottom:1.25rem; padding:10px 14px; border-radius:8px; background:var(--status-active-bg); color:var(--status-active-text); border:1px solid var(--status-active-border); font:600 13px var(--sans);"></asp:Label>

            <div class="shop-toolbar">
                <div style="display:flex; gap:6px; flex-wrap:wrap;">
                    <button type="button" class="filter-tab-pill is-active" data-conn-status="all">All Connections</button>
                    <button type="button" class="filter-tab-pill" data-conn-status="active">Active</button>
                    <button type="button" class="filter-tab-pill" data-conn-status="pending">Pending</button>
                    <button type="button" class="filter-tab-pill" data-conn-status="blocked">Blocked</button>
                </div>
            </div>

            <div class="shop-card">
                <div class="shop-table-wrapper">
                    <asp:GridView ID="gvConnections" runat="server"
                        ClientIDMode="Static"
                        AutoGenerateColumns="False"
                        CssClass="shop-gridview shop-table"
                        GridLines="None"
                        OnRowCommand="gvConnections_RowCommand">
                        <HeaderStyle CssClass="gridview-header" />
                        <RowStyle CssClass="gridview-row" />
                        <AlternatingRowStyle CssClass="gridview-row-alt" />
                        <Columns>
                            <asp:TemplateField HeaderText="Connected Shop Pair">
                                <ItemTemplate>
                                    <div class="row-meta" data-conn-status='<%# Eval("Status").ToString().Trim().ToLower() == "active" ? "active" : (Eval("Status").ToString().Trim().ToLower() == "blocked" ? "blocked" : "pending") %>'>
                                        <strong style="font-size:14px; color:var(--ink);"><%# Eval("ShopA") %> &#8596; <%# Eval("ShopB") %></strong>
                                        <div style="font:11.5px var(--mono); color:var(--muted);"><%# Eval("Cluster") %> &bull; <%# Eval("ConnCode") %></div>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Connection Status">
                                <ItemTemplate>
                                    <span class="badge-pill" data-status='<%# Eval("Status").ToString().Trim().ToLower() %>'>
                                        <span class="badge-dot"></span> <%# Eval("Status") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Completed Exchanges">
                                <ItemTemplate>
                                    <strong style="font:700 13px var(--mono);"><%# Eval("ExchangesCount") %></strong>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="text-right" ItemStyle-HorizontalAlign="Right">
                                <ItemTemplate>
                                    <div style="display:flex; gap:6px; justify-content:flex-end;">
                                        <asp:LinkButton ID="lbApproveConn" runat="server" CommandName="ApproveConn" CommandArgument='<%# Eval("Id") %>' Visible='<%# Eval("Status").ToString().Trim().ToLower() != "active" %>' CssClass="btn-shop btn-shop-primary btn-shop-sm">Approve</asp:LinkButton>
                                        <asp:LinkButton ID="lbDisconnect" runat="server" CommandName="DisconnectConn" CommandArgument='<%# Eval("Id") %>' Visible='<%# Eval("Status").ToString().Trim().ToLower() != "blocked" %>' CssClass="btn-shop btn-shop-outline btn-shop-sm">Disconnect</asp:LinkButton>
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
        document.querySelectorAll('.filter-tab-pill[data-conn-status]').forEach(function (tab) {
            tab.addEventListener('click', function () {
                document.querySelectorAll('.filter-tab-pill[data-conn-status]').forEach(function (t) { t.classList.remove('is-active'); });
                this.classList.add('is-active');
                var st = this.getAttribute('data-conn-status');
                document.querySelectorAll('#gvConnections tbody tr').forEach(function (row) {
                    var meta = row.querySelector('.row-meta');
                    if (!meta) return;
                    row.style.display = (st === 'all' || meta.getAttribute('data-conn-status') === st) ? '' : 'none';
                });
            });
        });
    </script>
</asp:Content>
