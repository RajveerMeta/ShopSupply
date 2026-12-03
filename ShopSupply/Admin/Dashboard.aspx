<%@ Page Title="Admin Overview - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="ShopSupply.Admin.Dashboard" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="<%= ResolveUrl("~/Content/shop.css") %>" />
    <style>
        .admin-kpi-grid {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 18px;
            margin-bottom: 24px;
        }
        .admin-two-col {
            display: grid;
            grid-template-columns: 1.25fr 1fr;
            gap: 24px;
            align-items: start;
        }
        @media (max-width: 1024px) {
            .admin-kpi-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); }
            .admin-two-col { grid-template-columns: 1fr; }
        }
        @media (max-width: 580px) {
            .admin-kpi-grid { grid-template-columns: 1fr; }
        }
    </style>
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
                    <a href="Dashboard.aspx" class="is-active">Overview</a>
                    <a href="ManageShops.aspx">Shopkeepers <span class="shop-subnav-badge">4</span></a>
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
            
            <!-- Page Header -->
            <header class="shop-page-header">
                <div class="shop-page-title-group">
                    <nav class="shop-breadcrumbs" aria-label="Breadcrumb">
                        <span>Admin</span>
                        <span class="sep">/</span>
                        <span>Overview</span>
                    </nav>
                    <h1 class="shop-page-title">Network Operations Overview</h1>
                    <p class="shop-page-subtitle">Monitor shopkeeper verifications, active low-stock Need Requests, surplus listings, and live shop-to-shop matches.</p>
                </div>
                <div class="shop-header-actions">
                    <a href="ManageShops.aspx" class="btn-shop btn-shop-primary btn-shop-sm">Review Shop Queue &rarr;</a>
                </div>
            </header>

            <!-- Action Queue Strip -->
            <div class="shop-card" style="margin-bottom:24px; background:var(--status-pending-bg); border:1px solid var(--status-pending-border); box-shadow:none;">
                <div class="shop-card-body" style="padding:14px 20px; display:flex; align-items:center; justify-content:space-between; flex-wrap:wrap; gap:14px;">
                    <div style="display:flex; align-items:center; gap:12px; flex-wrap:wrap;">
                        <span class="badge-pill status-pending"><span class="badge-dot"></span> ACTION QUEUE</span>
                        <span style="font:700 14px var(--display); color:var(--ink);">
                            4 shops awaiting GSTIN verification &bull; 1 disputed exchange requiring review
                        </span>
                    </div>
                    <div style="display:flex; gap:10px;">
                        <a href="ManageShops.aspx" class="btn-shop btn-shop-primary btn-shop-sm">Verify Shops &rarr;</a>
                        <a href="ManageRequests.aspx" class="btn-shop btn-shop-outline btn-shop-sm">Inspect Disputes</a>
                    </div>
                </div>
            </div>

            <!-- 4 KPI Cards -->
            <section class="admin-kpi-grid" aria-label="Platform KPIs">
                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.25rem;">
                        <span style="font:600 11px var(--mono); text-transform:uppercase; color:var(--muted); letter-spacing:.06em;">Verified Shops</span>
                        <div style="font:800 32px var(--display); color:var(--ink); margin:6px 0 4px;">512</div>
                        <span style="font:11.5px var(--mono); color:var(--status-active-text);">+14 verified this week</span>
                    </div>
                </div>

                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.25rem;">
                        <span style="font:600 11px var(--mono); text-transform:uppercase; color:var(--muted); letter-spacing:.06em;">Active Low-Stock Needs</span>
                        <div style="font:800 32px var(--display); color:var(--orange); margin:6px 0 4px;">38</div>
                        <span style="font:11.5px var(--mono); color:var(--status-pending-text);">12 urgent same-day needs</span>
                    </div>
                </div>

                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.25rem;">
                        <span style="font:600 11px var(--mono); text-transform:uppercase; color:var(--muted); letter-spacing:.06em;">Surplus Listings</span>
                        <div style="font:800 32px var(--display); color:var(--ink); margin:6px 0 4px;">248</div>
                        <span style="font:11.5px var(--mono); color:var(--muted);">Across 7 local categories</span>
                    </div>
                </div>

                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.25rem;">
                        <span style="font:600 11px var(--mono); text-transform:uppercase; color:var(--muted); letter-spacing:.06em;">Fulfillment Rate (%)</span>
                        <div style="font:800 32px var(--display); color:var(--status-active-text); margin:6px 0 4px;">96.4%</div>
                        <span style="font:11.5px var(--mono); color:var(--muted);">1,420 exchanges completed</span>
                    </div>
                </div>
            </section>

            <asp:Label ID="lblAdminNotice" runat="server" Visible="false" style="display:block; margin-bottom:1.25rem; padding:10px 14px; border-radius:8px; background:var(--status-active-bg); color:var(--status-active-text); border:1px solid var(--status-active-border); font:600 13px var(--sans);"></asp:Label>

            <!-- Two-Column Monitor -->
            <div class="admin-two-col">
                
                <!-- Left: Recent Shop Registrations -->
                <div class="shop-card">
                    <div class="shop-card-header">
                        <h3 class="shop-card-title">Recent Shop Registrations</h3>
                        <a href="ManageShops.aspx" class="btn-shop btn-shop-outline btn-shop-sm">All Shops &rarr;</a>
                    </div>
                    <div class="shop-table-wrapper">
                        <asp:GridView ID="gvRecentShops" runat="server"
                            AutoGenerateColumns="False"
                            CssClass="shop-gridview shop-table"
                            GridLines="None"
                            OnRowCommand="gvRecentShops_RowCommand">
                            <HeaderStyle CssClass="gridview-header" />
                            <RowStyle CssClass="gridview-row" />
                            <Columns>
                                <asp:TemplateField HeaderText="Shop &amp; Area">
                                    <ItemTemplate>
                                        <div class="product-item-cell">
                                            <div class="product-thumb"><%# Eval("Initials") %></div>
                                            <div class="product-meta-cell">
                                                <strong><%# Eval("ShopName") %></strong>
                                                <span><%# Eval("Area") %> &bull; <%# Eval("GSTIN") %></span>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Status">
                                    <ItemTemplate>
                                        <span class='badge-pill status-<%# Eval("StatusClass") %>'>
                                            <span class="badge-dot"></span> <%# Eval("StatusText") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="text-right" ItemStyle-HorizontalAlign="Right">
                                    <ItemTemplate>
                                        <div style="display:flex; gap:6px; justify-content:flex-end;">
                                            <asp:LinkButton ID="lbApprove" runat="server" CommandName="ApproveShop" CommandArgument='<%# Eval("ShopId") %>' Visible='<%# Eval("StatusClass").ToString() == "pending" %>' CssClass="btn-shop btn-shop-primary btn-shop-sm">Approve</asp:LinkButton>
                                            <a href="ManageShops.aspx" class="btn-shop btn-shop-outline btn-shop-sm">Review</a>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>

                <!-- Right: Live Need-to-Surplus Matches -->
                <div class="shop-card">
                    <div class="shop-card-header">
                        <h3 class="shop-card-title">Live Need-to-Surplus Matches</h3>
                        <a href="ManageRequests.aspx" class="btn-shop btn-shop-outline btn-shop-sm">View All &rarr;</a>
                    </div>
                    <div class="shop-card-body" style="display:flex; flex-direction:column; gap:12px;">
                        <div style="padding:12px 14px; background:var(--cream); border:1px solid var(--line); border-left:3px solid var(--status-active-text); border-radius:var(--radius-sm);">
                            <div style="display:flex; justify-content:space-between; align-items:center; gap:8px; margin-bottom:4px;">
                                <strong style="font-size:13.5px; color:var(--ink);">Kaveri Supermarket: 5 caps left, Needs 15</strong>
                                <span class="badge-pill status-active" style="font-size:10px; padding:2px 8px;">ACCEPTED</span>
                            </div>
                            <div style="font:11.5px var(--mono); color:var(--muted);">
                                &rarr; Accepted by <strong>Shop B Packaging</strong> (40 surplus) &bull; 12 mins ago
                            </div>
                        </div>

                        <div style="padding:12px 14px; background:var(--cream); border:1px solid var(--line); border-left:3px solid var(--orange); border-radius:var(--radius-sm);">
                            <div style="display:flex; justify-content:space-between; align-items:center; gap:8px; margin-bottom:4px;">
                                <strong style="font-size:13.5px; color:var(--ink);">FreshJuice Corner: 12 left, Needs 50 PET Bottles</strong>
                                <span class="badge-pill status-pending" style="font-size:10px; padding:2px 8px;">MATCHING</span>
                            </div>
                            <div style="font:11.5px var(--mono); color:var(--muted);">
                                &rarr; Broadcasted to 6 nearby packaging suppliers &bull; HSR Layout
                            </div>
                        </div>

                        <div style="padding:12px 14px; background:var(--cream); border:1px solid var(--line); border-left:3px solid var(--status-reserved-text); border-radius:var(--radius-sm);">
                            <div style="display:flex; justify-content:space-between; align-items:center; gap:8px; margin-bottom:4px;">
                                <strong style="font-size:13.5px; color:var(--ink);">Daily Brew Shop: 2 kg left, Needs 15 kg Coffee</strong>
                                <span class="badge-pill status-reserved" style="font-size:10px; padding:2px 8px;">DISPATCHED</span>
                            </div>
                            <div style="font:11.5px var(--mono); color:var(--muted);">
                                &rarr; Fulfilled by <strong>Cafe Wholesale Hub</strong> &bull; 0.9 km away
                            </div>
                        </div>
                    </div>
                </div>

            </div>

        </div>
    </div>

    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
</asp:Content>
