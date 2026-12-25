<%@ Page Title="Manage Shopkeepers - ShopSupply Admin" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ManageShops.aspx.cs" Inherits="ShopSupply.Admin.ManageShops" %>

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
                    <a href="ManageShops.aspx" class="is-active">Shopkeepers <span class="shop-subnav-badge"><asp:Literal ID="litPendingShopBadge" runat="server" Text="0" /></span></a>
                    <a href="Connections.aspx">Connections</a>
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
                        <span>Shopkeepers</span>
                    </nav>
                    <h1 class="shop-page-title">Manage Registered Shopkeepers</h1>
                    <p class="shop-page-subtitle">Verify GSTIN credentials, approve pending retail stores, or suspend/reactivate accounts.</p>
                </div>
                <div class="shop-header-actions">
                    <span id="shopCountBadge" class="badge-pill status-active" style="font-size:12px; padding:6px 14px;"><%= ShopCount %> shops</span>
                </div>
            </header>

            <asp:Label ID="lblShopAction" runat="server" Visible="false" style="display:block; margin-bottom:1.25rem; padding:10px 14px; border-radius:8px; background:var(--status-active-bg); color:var(--status-active-text); border:1px solid var(--status-active-border); font:600 13px var(--sans);"></asp:Label>

            <!-- Search & Filter Toolbar -->
            <div class="shop-toolbar">
                <input type="text" id="txtShopSearch" class="shop-search-input" placeholder="Search by Shop Name, Owner, Area, or GSTIN..." />
                <div class="shop-filter-group">
                    <div style="display:flex; gap:6px; flex-wrap:wrap;">
                        <button type="button" class="filter-tab-pill is-active" data-status="all">All Shops</button>
                        <button type="button" class="filter-tab-pill" data-status="pending">Pending Verification</button>
                        <button type="button" class="filter-tab-pill" data-status="verified">Verified</button>
                        <button type="button" class="filter-tab-pill" data-status="suspended">Suspended</button>
                    </div>
                </div>
            </div>

            <!-- Shops GridView -->
            <div class="shop-card">
                <div class="shop-table-wrapper">
                    <asp:GridView ID="gvShops" runat="server"
                        ClientIDMode="Static"
                        AutoGenerateColumns="False"
                        CssClass="shop-gridview shop-table"
                        GridLines="None"
                        ShowHeaderWhenEmpty="True"
                        OnRowCommand="gvShops_RowCommand">
                        <HeaderStyle CssClass="gridview-header" />
                        <RowStyle CssClass="gridview-row" />
                        <AlternatingRowStyle CssClass="gridview-row-alt" />
                        <Columns>
                            <asp:TemplateField HeaderText="Shop">
                                <ItemTemplate>
                                    <div class="product-item-cell row-meta" data-status='<%# Eval("VerificationStatus").ToString().Trim().ToLower() == "verified" ? "verified" : (Eval("VerificationStatus").ToString().Trim().ToLower() == "suspended" ? "suspended" : "pending") %>'>
                                        <div class="product-thumb"><%# Eval("ShopName").ToString().Trim().Length >= 2 ? Eval("ShopName").ToString().Trim().Substring(0, 2).ToUpper() : Eval("ShopName").ToString().Trim().ToUpper() %></div>
                                        <div class="product-meta-cell">
                                            <strong><%# Eval("ShopName") %></strong>
                                            <span>SHP-<%# Eval("Id") %></span>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Owner &amp; Contact">
                                <ItemTemplate>
                                    <strong><%# Eval("OwnerName") %></strong>
                                    <div style="font:11.5px var(--mono); color:var(--muted);"><%# Eval("Contact") %></div>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Area">
                                <ItemTemplate>
                                    <span><%# Eval("City") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="GSTIN">
                                <ItemTemplate>
                                    <span style="font:600 12px var(--mono);"><%# Eval("GSTIN") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class="badge-pill" data-status='<%# Eval("VerificationStatus").ToString().Trim().ToLower() %>'>
                                        <span class="badge-dot"></span> <%# Eval("VerificationStatus").ToString().Trim().ToLower() == "pending" ? "Pending Verification" : Eval("VerificationStatus") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Connected">
                                <ItemTemplate>
                                    <strong style="font:700 13px var(--mono);"><%# Eval("ConnectedCount") %> shops</strong>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="text-right" ItemStyle-HorizontalAlign="Right">
                                <ItemTemplate>
                                    <div style="display:flex; gap:6px; justify-content:flex-end;">
                                        <asp:LinkButton ID="lbApprove" runat="server" CommandName="ApproveShop" CommandArgument='<%# Eval("Id") %>' Visible='<%# Eval("VerificationStatus").ToString().Trim().ToLower() != "verified" && Eval("VerificationStatus").ToString().Trim().ToLower() != "suspended" %>' CssClass="btn-shop btn-shop-primary btn-shop-sm">Approve</asp:LinkButton>
                                        <asp:LinkButton ID="lbSuspend" runat="server" CommandName="SuspendShop" CommandArgument='<%# Eval("Id") %>' Visible='<%# Eval("VerificationStatus").ToString().Trim().ToLower() == "verified" %>' CssClass="btn-shop btn-shop-outline btn-shop-sm">Suspend</asp:LinkButton>
                                        <asp:LinkButton ID="lbReactivate" runat="server" CommandName="ReactivateShop" CommandArgument='<%# Eval("Id") %>' Visible='<%# Eval("VerificationStatus").ToString().Trim().ToLower() == "suspended" %>' CssClass="btn-shop btn-shop-primary btn-shop-sm">Reactivate</asp:LinkButton>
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
        (function () {
            var search = document.getElementById('txtShopSearch');
            var tabs = document.querySelectorAll('.filter-tab-pill[data-status]');
            var rows = document.querySelectorAll('#gvShops tbody tr');
            var badge = document.getElementById('shopCountBadge');
            var activeStatus = 'all';

            function filterShops() {
                var q = (search ? search.value : '').trim().toLowerCase();
                var count = 0;
                rows.forEach(function (row) {
                    var meta = row.querySelector('.row-meta');
                    if (!meta) return;
                    var st = meta.getAttribute('data-status');
                    var text = row.textContent.toLowerCase();
                    var show = (activeStatus === 'all' || st === activeStatus) && (!q || text.indexOf(q) !== -1);
                    row.style.display = show ? '' : 'none';
                    if (show) count++;
                });
                if (badge) badge.textContent = count + ' shops';
            }

            if (search) search.addEventListener('input', filterShops);
            tabs.forEach(function (tab) {
                tab.addEventListener('click', function () {
                    tabs.forEach(function (t) { t.classList.remove('is-active'); });
                    this.classList.add('is-active');
                    activeStatus = this.getAttribute('data-status') || 'all';
                    filterShops();
                });
            });
        })();
    </script>
</asp:Content>
