<%@ Page Title="My Stock - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="MyStock.aspx.cs" Inherits="ShopSupply.Shop.MyStock" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="<%= ResolveUrl("~/Content/shop.css") %>" />
</asp:Content>

<asp:Content ID="ContentEmpty" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <div class="shop-portal">
        
        <!-- Shop Owner Secondary Command Topbar -->
        <div class="shop-topbar">
            <div class="shop-topbar-inner">
                <div class="shop-identity">
                    <div class="shop-avatar-badge" aria-hidden="true"><%= GetShopAvatar() %></div>
                    <div class="shop-identity-info">
                        <h2><%= GetShopName() %> <span class="badge-pill status-active" style="font-size:10px; padding:2px 8px;">Verified Supplier</span></h2>
                        <p><%= GetShopDetails() %></p>
                    </div>
                </div>
                <div class="shop-topbar-actions">
                    <a href="PostStock.aspx" class="btn-shop btn-shop-primary btn-shop-sm">+ Post New Stock</a>
                </div>
            </div>
            
            <!-- Secondary Navigation Menu -->
            <div class="shop-container">
                <nav class="shop-subnav" aria-label="Shop Navigation">
                    <a href="Dashboard.aspx">Dashboard</a>
                    <a href="PostStock.aspx">Post Stock</a>
                    <a href="MyStock.aspx" class="is-active">My Stock</a>
                    <a href="Requests.aspx">Requests <span class="shop-subnav-badge">4</span></a>
                    <a href="Notifications.aspx">Notifications <span class="shop-subnav-badge">3</span></a>
                    <a href="Profile.aspx">My Profile</a>
                    <a href="ShopSettings.aspx">Shop Settings</a>
                </nav>
            </div>
        </div>

        <div class="shop-container">
            
            <!-- My Stock Header -->
            <header class="shop-page-header">
                <div class="shop-page-title-group">
                    <nav class="shop-breadcrumbs" aria-label="Breadcrumb">
                        <a href="Dashboard.aspx">Dashboard</a>
                        <span class="sep">/</span>
                        <span>My Stock</span>
                    </nav>
                    <h1 class="shop-page-title">Manage Listed Stock</h1>
                    <p class="shop-page-subtitle">Track, filter, update or withdraw surplus inventory currently listed on the ShopSupply retailer marketplace.</p>
                </div>
                <div class="shop-header-actions">
                    <span id="stockActiveCount" class="badge-pill status-active" style="font-size:12px; padding:6px 14px;">
                        <%= GetStockCountText() %>
                    </span>
                    <a href="PostStock.aspx?mode=need" class="btn-shop btn-shop-outline btn-shop-sm">+ Post Low-Stock Need</a>
                    <a href="PostStock.aspx?mode=surplus" class="btn-shop btn-shop-primary btn-shop-sm">+ List More Surplus</a>
                </div>
            </header>

            <!-- Interactive Toolbar (Search, Category Filter, Post Type Pills) -->
            <div class="shop-toolbar">
                <input type="text" id="txtStockSearch" class="shop-search-input" placeholder="Search by product name, brand, or SKU..." />
                
                <div class="shop-filter-group">
                    <select id="ddlStockCategory" class="shop-select">
                        <option value="">All Categories</option>
                        <option value="Packaging / Caps">Packaging / Caps</option>
                        <option value="Grocery & Staples">Grocery &amp; Staples</option>
                        <option value="Beverages">Beverages</option>
                        <option value="Household & Cleaning">Household &amp; Cleaning</option>
                        <option value="Personal Care">Personal Care</option>
                        <option value="Packaged Foods">Packaged Foods</option>
                        <option value="Dairy & Bakery">Dairy &amp; Bakery</option>
                    </select>

                    <div style="display:flex; gap:6px; flex-wrap:wrap;">
                        <button type="button" class="filter-tab-pill is-active" data-post-type="all">All Listings</button>
                        <button type="button" class="filter-tab-pill" data-post-type="need">My Need Posts</button>
                        <button type="button" class="filter-tab-pill" data-post-type="surplus">My Surplus Posts</button>
                    </div>
                </div>
            </div>

            <!-- Stock Data Table Card -->
            <div class="shop-card">
                <div class="shop-table-wrapper">
                    <asp:GridView ID="gvMyStock" runat="server"
                        ClientIDMode="Static"
                        AutoGenerateColumns="False"
                        CssClass="shop-gridview shop-table"
                        GridLines="None"
                        ShowHeaderWhenEmpty="True"
                        OnRowDataBound="gvMyStock_RowDataBound"
                        OnRowCommand="gvMyStock_RowCommand">
                        <HeaderStyle CssClass="gridview-header" />
                        <RowStyle CssClass="gridview-row" />
                        <AlternatingRowStyle CssClass="gridview-row-alt" />
                        <EmptyDataTemplate>
                            <div class="shop-gridview-empty" style="text-align:center; padding:3.5rem 1.5rem; color:var(--muted);">
                                <svg width="42" height="42" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" style="margin-bottom:0.75rem; color:var(--muted);"><rect x="2" y="7" width="20" height="14" rx="2" ry="2"></rect><path d="M16 21V5a2 2 0 0 0-2-2h-4a2 2 0 0 0-2 2v16"></path></svg>
                                <p style="font-weight:700; font-size:16px; margin-bottom:0.35rem; color:var(--ink);">No surplus stock listed yet</p>
                                <p style="font-size:13.5px; margin-bottom:1.5rem; color:var(--muted);">Start listing your surplus inventory to trade or sell to nearby verified retailers.</p>
                                <a href="PostStock.aspx" class="btn-shop btn-shop-primary btn-shop-sm">+ Post New Stock</a>
                            </div>
                        </EmptyDataTemplate>
                        <Columns>
                            <asp:TemplateField HeaderText="Product Details" HeaderStyle-Width="30%">
                                <ItemTemplate>
                                    <div class="product-item-cell">
                                        <div class="product-thumb"><%# GetProductThumb(Eval("ProductName").ToString(), Eval("ProductCode").ToString()) %></div>
                                        <div class="product-meta-cell">
                                            <strong><%# Eval("ProductName") %></strong>
                                            <span><%# Eval("ProductCode") %> &bull; <%# Eval("Brand") %></span>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Post Type" HeaderStyle-Width="11%">
                                <ItemTemplate>
                                    <span class='badge-pill status-<%# GetPostTypeClass(Eval("Status").ToString(), Eval("ProductCode").ToString()) %>'>
                                        <span class="badge-dot"></span> <%# GetPostTypeLabel(Eval("Status").ToString(), Eval("ProductCode").ToString()) %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Category" HeaderStyle-Width="14%">
                                <ItemTemplate>
                                    <span style="font:600 11.5px var(--mono, 'DM Mono', monospace); color:var(--ink);"><%# Eval("Category") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Quantity" HeaderStyle-Width="17%">
                                <ItemTemplate>
                                    <strong style="font:700 12.5px var(--mono, 'DM Mono', monospace);"><%# GetQuantityDisplay(Eval("Quantity"), Eval("Unit"), Eval("Description"), Eval("Status"), Eval("ProductCode")) %></strong>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Price (Per Unit)" HeaderStyle-Width="14%">
                                <ItemTemplate>
                                    <div class="table-price">
                                        <strong>&#8377;<%# string.Format("{0:N2}", Eval("SellingPrice")) %></strong>
                                        <del>&#8377;<%# string.Format("{0:N2}", Eval("OriginalPrice")) %></del>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Status" HeaderStyle-Width="12%">
                                <ItemTemplate>
                                    <span class='badge-pill status-<%# GetStatusClass(Eval("Status").ToString()) %>'>
                                        <span class="badge-dot"></span> <%# Eval("Status") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Date Listed" HeaderStyle-Width="14%">
                                <ItemTemplate>
                                    <span style="font-family:'DM Mono', monospace; color:var(--muted); font-size:12px;">
                                        <%# Eval("DateListed", "{0:dd MMM yyyy}") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="text-right" ItemStyle-HorizontalAlign="Right">
                                <ItemTemplate>
                                    <div class="table-actions">
                                        <a href='<%# "StockDetails.aspx?id=" + Eval("Id") %>' class="btn-action-icon" title="View details">
                                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8z"></path><circle cx="12" cy="12" r="3"></circle></svg>
                                        </a>
                                        <a href='<%# "PostStock.aspx?edit=" + Eval("Id") %>' class="btn-action-icon" title="Edit listing">
                                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path></svg>
                                        </a>
                                        <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteStock" CommandArgument='<%# Eval("Id") %>' OnClientClick="return confirm('Are you sure you want to delete this stock item?');" CssClass="btn-action-icon" title="Delete listing" style="color:var(--status-rejected-text); border:none; background:transparent; cursor:pointer; padding:4px 6px;">
                                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path><line x1="10" y1="11" x2="10" y2="17"></line><line x1="14" y1="11" x2="14" y2="17"></line></svg>
                                        </asp:LinkButton>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

                <!-- Pagination UI Footer -->
                <div class="shop-card-body" style="padding:1rem 1.5rem; border-top:1px solid var(--line-subtle);">
                    <div class="shop-pagination">
                        <span>Showing <%= GetStockCount() %> listed inventory products</span>
                    </div>
                </div>
            </div>

        </div>

    </div>

    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
    <script>
        (function () {
            var searchInput = document.getElementById('txtStockSearch');
            var categoryFilter = document.getElementById('ddlStockCategory');
            var typeTabs = document.querySelectorAll('.filter-tab-pill[data-post-type]');
            var tableRows = document.querySelectorAll('#gvMyStock tbody tr');
            var countSpan = document.getElementById('stockActiveCount');
            var activePostType = 'all';

            function filterMyStock() {
                var query = (searchInput ? searchInput.value.toLowerCase().trim() : '');
                var category = (categoryFilter ? categoryFilter.value.toLowerCase().trim() : '');
                var visibleCount = 0;

                tableRows.forEach(function (row) {
                    if (!row.hasAttribute('data-post-type')) return;
                    var name = (row.getAttribute('data-name') || '').toLowerCase();
                    var cat = (row.getAttribute('data-category') || '').toLowerCase();
                    var pType = (row.getAttribute('data-post-type') || '').toLowerCase();

                    var matchesSearch = !query || name.indexOf(query) !== -1 || cat.indexOf(query) !== -1;
                    var matchesCat = !category || cat === category;
                    var matchesType = activePostType === 'all' || pType === activePostType;

                    if (matchesSearch && matchesCat && matchesType) {
                        row.style.display = '';
                        visibleCount++;
                    } else {
                        row.style.display = 'none';
                    }
                });

                if (countSpan) {
                    countSpan.textContent = visibleCount + ' items displayed';
                }
            }

            if (searchInput) searchInput.addEventListener('input', filterMyStock);
            if (categoryFilter) categoryFilter.addEventListener('change', filterMyStock);

            typeTabs.forEach(function (tab) {
                tab.addEventListener('click', function () {
                    typeTabs.forEach(function (t) { t.classList.remove('is-active'); });
                    this.classList.add('is-active');
                    activePostType = this.getAttribute('data-post-type') || 'all';
                    filterMyStock();
                });
            });
        })();
    </script>
</asp:Content>
