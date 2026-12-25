<%@ Page Title="Needs & Surplus - ShopSupply Admin" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ManageListings.aspx.cs" Inherits="ShopSupply.Admin.ManageListings" %>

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
                    <a href="ManageListings.aspx" class="is-active">Needs &amp; Surplus</a>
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
                        <span>Needs &amp; Surplus</span>
                    </nav>
                    <h1 class="shop-page-title">Moderate Needs &amp; Surplus Posts</h1>
                    <p class="shop-page-subtitle">Review active low-stock Need Requests, surplus inventory listings, flagged posts, and expired entries.</p>
                </div>
            </header>

            <asp:Label ID="lblListingStatus" runat="server" Visible="false" style="display:block; margin-bottom:1.25rem; padding:10px 14px; border-radius:8px; background:var(--status-active-bg); color:var(--status-active-text); border:1px solid var(--status-active-border); font:600 13px var(--sans);"></asp:Label>

            <div class="shop-toolbar">
                <input type="text" id="txtListingSearch" class="shop-search-input" placeholder="Search by item name, category, or shop..." />
                <div class="shop-filter-group">
                    <div style="display:flex; gap:6px; flex-wrap:wrap;">
                        <button type="button" class="filter-tab-pill is-active" data-filter="all">All Posts</button>
                        <button type="button" class="filter-tab-pill" data-filter="need">Urgent Needs</button>
                        <button type="button" class="filter-tab-pill" data-filter="surplus">Surplus Stock</button>
                        <button type="button" class="filter-tab-pill" data-filter="flagged">Flagged</button>
                        <button type="button" class="filter-tab-pill" data-filter="expired">Expired</button>
                    </div>
                </div>
            </div>

            <div class="shop-card">
                <div class="shop-table-wrapper">
                    <asp:GridView ID="gvListings" runat="server"
                        ClientIDMode="Static"
                        AutoGenerateColumns="False"
                        CssClass="shop-gridview shop-table"
                        GridLines="None"
                        OnRowCommand="gvListings_RowCommand">
                        <HeaderStyle CssClass="gridview-header" />
                        <RowStyle CssClass="gridview-row" />
                        <AlternatingRowStyle CssClass="gridview-row-alt" />
                        <Columns>
                            <asp:TemplateField HeaderText="Item &amp; Category">
                                <ItemTemplate>
                                    <div class="product-meta-cell row-meta" data-type='<%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? "need" : "surplus" %>' data-state='<%# (Eval("Status").ToString().ToLower() == "flagged" || Eval("Status").ToString().ToLower() == "removed" || Eval("Status").ToString().ToLower() == "expired") ? Eval("Status").ToString().ToLower() : "active" %>'>
                                        <strong><%# Eval("ProductName") %></strong>
                                        <span><%# Eval("Category") %> &bull; <%# Eval("ProductCode") %></span>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Post Type">
                                <ItemTemplate>
                                    <span class="badge-pill" data-status='<%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? "need" : "surplus" %>'>
                                        <span class="badge-dot"></span> <%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? "NEED" : "SURPLUS" %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Posting Shop">
                                <ItemTemplate>
                                    <strong><%# Eval("ShopName") %></strong>
                                    <div style="font:11.5px var(--mono); color:var(--muted);"><%# Eval("City") %></div>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Quantity">
                                <ItemTemplate>
                                    <strong style="font:700 12.5px var(--mono);"><%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? ("Needs " + Eval("Quantity") + " " + Eval("Unit")) : (Eval("Quantity") + " " + Eval("Unit") + " available") %></strong>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Posted Date">
                                <ItemTemplate>
                                    <span style="font:12px var(--mono); color:var(--muted);"><%# Eval("DateListed", "{0:dd MMM yyyy}") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class="badge-pill" data-status='<%# Eval("Status").ToString().Trim().ToLower() %>'>
                                        <span class="badge-dot"></span> <%# Eval("Status") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="text-right" ItemStyle-HorizontalAlign="Right">
                                <ItemTemplate>
                                    <div style="display:flex; gap:6px; justify-content:flex-end;">
                                        <asp:LinkButton ID="lbFlag" runat="server" CommandName="FlagItem" CommandArgument='<%# Eval("Id") %>' Visible='<%# Eval("Status").ToString().ToLower() != "flagged" && Eval("Status").ToString().ToLower() != "removed" && Eval("Status").ToString().ToLower() != "expired" %>' CssClass="btn-shop btn-shop-outline btn-shop-sm">Flag</asp:LinkButton>
                                        <asp:LinkButton ID="lbRemove" runat="server" CommandName="RemoveItem" CommandArgument='<%# Eval("Id") %>' Visible='<%# Eval("Status").ToString().ToLower() != "removed" %>' CssClass="btn-shop btn-shop-danger btn-shop-sm">Remove</asp:LinkButton>
                                        <asp:LinkButton ID="lbRestore" runat="server" CommandName="RestoreItem" CommandArgument='<%# Eval("Id") %>' Visible='<%# Eval("Status").ToString().ToLower() == "flagged" || Eval("Status").ToString().ToLower() == "removed" || Eval("Status").ToString().ToLower() == "expired" %>' CssClass="btn-shop btn-shop-primary btn-shop-sm">Restore</asp:LinkButton>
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
            var search = document.getElementById('txtListingSearch');
            var tabs = document.querySelectorAll('.filter-tab-pill[data-filter]');
            var rows = document.querySelectorAll('#gvListings tbody tr');
            var activeFilter = 'all';

            function applyFilter() {
                var q = (search ? search.value : '').trim().toLowerCase();
                rows.forEach(function (row) {
                    var meta = row.querySelector('.row-meta');
                    if (!meta) return;
                    var t = meta.getAttribute('data-type');
                    var st = meta.getAttribute('data-state');
                    var text = row.textContent.toLowerCase();
                    var matchTab = activeFilter === 'all'
                        || (activeFilter === 'need' && t === 'need')
                        || (activeFilter === 'surplus' && t === 'surplus')
                        || (activeFilter === 'flagged' && st === 'flagged')
                        || (activeFilter === 'expired' && st === 'expired');
                    row.style.display = (matchTab && (!q || text.indexOf(q) !== -1)) ? '' : 'none';
                });
            }

            if (search) search.addEventListener('input', applyFilter);
            tabs.forEach(function (tab) {
                tab.addEventListener('click', function () {
                    tabs.forEach(function (t) { t.classList.remove('is-active'); });
                    this.classList.add('is-active');
                    activeFilter = this.getAttribute('data-filter') || 'all';
                    applyFilter();
                });
            });
        })();
    </script>
</asp:Content>
