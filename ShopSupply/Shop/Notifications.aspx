<%@ Page Title="Notification Center - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Notifications.aspx.cs" Inherits="ShopSupply.Shop.Notifications" %>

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
                    <div class="shop-avatar-badge" aria-hidden="true">GV</div>
                    <div class="shop-identity-info">
                        <h2>Green Valley Provisions <span class="badge-pill status-active" style="font-size:10px; padding:2px 8px;">Verified Supplier</span></h2>
                        <p>#42 100ft Road, Indiranagar, Bengaluru &bull; GSTIN: 29AAAAA0000A1Z5</p>
                    </div>
                </div>
                <div class="shop-topbar-actions">
                    <a href="Dashboard.aspx" class="btn-shop btn-shop-outline btn-shop-sm" style="color:#ffffff; border-color:rgba(255,255,255,0.2);">&larr; Back to Dashboard</a>
                </div>
            </div>
            
            <!-- Secondary Navigation Menu -->
            <div class="shop-container">
                <nav class="shop-subnav" aria-label="Shop Navigation">
                    <a href="Dashboard.aspx">Dashboard</a>
                    <a href="PostStock.aspx">Post Stock</a>
                    <a href="MyStock.aspx">My Stock</a>
                    <a href="Requests.aspx">Requests <span class="shop-subnav-badge">4</span></a>
                    <a href="Notifications.aspx" class="is-active">Notifications <span class="shop-subnav-badge" id="subnavBadge">3</span></a>
                    <a href="Profile.aspx">My Profile</a>
                    <a href="ShopSettings.aspx">Shop Settings</a>
                </nav>
            </div>
        </div>

        <div class="shop-container">
            
            <!-- Notifications Header -->
            <header class="shop-page-header">
                <div class="shop-page-title-group">
                    <nav class="shop-breadcrumbs" aria-label="Breadcrumb">
                        <a href="Dashboard.aspx">Dashboard</a>
                        <span class="sep">/</span>
                        <span>Notification Center</span>
                    </nav>
                    <div style="display:flex; align-items:center; gap:12px; margin-bottom:6px;">
                        <span id="unreadCountBadge" class="badge-pill status-pending" style="font-size:11px;">3 Unread</span>
                        <span style="font:600 11px var(--mono); color:var(--muted);">7 Total Updates in Last 7 Days</span>
                    </div>
                    <h1 class="shop-page-title">Shop Notifications &amp; Alerts</h1>
                </div>

                <div class="shop-header-actions">
                    <button type="button" id="btnMarkAllRead" class="btn-shop btn-shop-outline btn-shop-sm">&#10003; Mark All as Read</button>
                    <button type="button" class="btn-shop btn-shop-outline btn-shop-sm" onclick="if(confirm('Clear read notifications?')) ShopSupply.showToast('Cleared read items');">&#128465; Clear Read</button>
                </div>
            </header>

            <!-- Notification Filter Tabs -->
            <div class="shop-toolbar" style="margin-bottom:1.5rem;">
                <div style="display:flex; gap:8px; flex-wrap:wrap;">
                    <button type="button" class="filter-tab-pill notif-filter-tab is-active" data-cat="all">All Notifications (7)</button>
                    <button type="button" class="filter-tab-pill notif-filter-tab" data-cat="requests">Requests &amp; Trade (3)</button>
                    <button type="button" class="filter-tab-pill notif-filter-tab" data-cat="stock">Inventory Alerts (2)</button>
                    <button type="button" class="filter-tab-pill notif-filter-tab" data-cat="system">System &amp; Verification (2)</button>
                </div>
            </div>

            <!-- Notifications Stream -->
            <div class="notifications-list">
                
                <!-- Notification 1 (Unread Request) -->
                <article class="notification-item is-unread" data-cat="requests">
                    <div class="notification-icon-box">&#129309;</div>
                    <div class="notification-content">
                        <h2 class="notification-title">New Stock Request Received (#REQ-1042)</h2>
                        <p class="notification-desc">
                            <strong>Kaveri Supermarket</strong> in Jayanagar submitted a purchase proposal for <strong>30 packets of Fortune Sunlite Sunflower Oil 1L</strong> at &#8377;115/packet (Total: &#8377;3,450).
                        </p>
                        <div class="notification-time">25 minutes ago &bull; Requests Category</div>
                    </div>
                    <div class="notification-actions">
                        <a href="RequestDetails.aspx?id=REQ-1042" class="btn-shop btn-shop-primary btn-shop-sm">Review Proposal &rarr;</a>
                        <button type="button" class="btn-action-icon" title="Mark as read" onclick="this.closest('.notification-item').classList.remove('is-unread'); ShopSupply.showToast('Marked as read');">&#10003;</button>
                    </div>
                </article>

                <!-- Notification 2 (Unread Request) -->
                <article class="notification-item is-unread" data-cat="requests">
                    <div class="notification-icon-box">&#128666;</div>
                    <div class="notification-content">
                        <h2 class="notification-title">Outgoing Order Confirmed (#OUT-508)</h2>
                        <p class="notification-desc">
                            <strong>Balaji Traders &amp; Wholesalers (Chickpet)</strong> has accepted your purchase proposal for <strong>100 packets of Tata Salt 1kg</strong> at &#8377;22/packet. Handover is ready.
                        </p>
                        <div class="notification-time">2 hours ago &bull; Trade Fulfillment</div>
                    </div>
                    <div class="notification-actions">
                        <a href="Requests.aspx" class="btn-shop btn-shop-outline btn-shop-sm">View Handover OTP &rarr;</a>
                        <button type="button" class="btn-action-icon" title="Mark as read" onclick="this.closest('.notification-item').classList.remove('is-unread'); ShopSupply.showToast('Marked as read');">&#10003;</button>
                    </div>
                </article>

                <!-- Notification 3 (Unread Stock Alert) -->
                <article class="notification-item is-unread" data-cat="stock">
                    <div class="notification-icon-box">&#9888;</div>
                    <div class="notification-content">
                        <h2 class="notification-title">Low Stock Alert on Listed Item</h2>
                        <p class="notification-desc">
                            Your active listing for <strong>Real Fruit Power Mixed Fruit Juice 1L</strong> has reached low inventory threshold with only <strong>8 cartons</strong> remaining.
                        </p>
                        <div class="notification-time">5 hours ago &bull; Stock Alerts</div>
                    </div>
                    <div class="notification-actions">
                        <a href="MyStock.aspx" class="btn-shop btn-shop-outline btn-shop-sm">Manage Inventory &rarr;</a>
                        <button type="button" class="btn-action-icon" title="Mark as read" onclick="this.closest('.notification-item').classList.remove('is-unread'); ShopSupply.showToast('Marked as read');">&#10003;</button>
                    </div>
                </article>

                <!-- Notification 4 (Read Stock Benchmark) -->
                <article class="notification-item" data-cat="stock">
                    <div class="notification-icon-box">&#128200;</div>
                    <div class="notification-content">
                        <h2 class="notification-title">Surplus Price Benchmark Update</h2>
                        <p class="notification-desc">
                            Basmati rice listings across Bengaluru independent shops traded at an average of <strong>&#8377;465 per 5kg bag</strong> today. Your listed price of &#8377;460 is highly competitive.
                        </p>
                        <div class="notification-time">Yesterday at 6:45 PM &bull; Market Trends</div>
                    </div>
                    <div class="notification-actions">
                        <a href="StockDetails.aspx?id=2" class="btn-shop btn-shop-outline btn-shop-sm">View Item</a>
                    </div>
                </article>

                <!-- Notification 5 (Read Request Completed) -->
                <article class="notification-item" data-cat="requests">
                    <div class="notification-icon-box">&#10004;</div>
                    <div class="notification-content">
                        <h2 class="notification-title">Stock Exchange Completed (#REQ-1018)</h2>
                        <p class="notification-desc">
                            Exchange with <strong>Sri Ganesh Mart</strong> for 15 bags Basmati Rice was finalized. Payment of <strong>&#8377;6,900</strong> confirmed via UPI. Trade rating +5 stars recorded.
                        </p>
                        <div class="notification-time">Yesterday at 4:30 PM &bull; Requests Category</div>
                    </div>
                    <div class="notification-actions">
                        <span class="badge-pill status-active" style="font-size:10.5px;">Completed</span>
                    </div>
                </article>

                <!-- Notification 6 (Read System Verification) -->
                <article class="notification-item" data-cat="system">
                    <div class="notification-icon-box">&#127978;</div>
                    <div class="notification-content">
                        <h2 class="notification-title">Annual GSTIN Verification Renewed</h2>
                        <p class="notification-desc">
                            Your store GSTIN <strong>29AAAAA0000A1Z5</strong> and trade license verification has been confirmed for 2026-2027. Your Verified Supplier Tier 2 badge remains active.
                        </p>
                        <div class="notification-time">3 days ago &bull; Compliance &amp; Verification</div>
                    </div>
                    <div class="notification-actions">
                        <a href="Profile.aspx" class="btn-shop btn-shop-outline btn-shop-sm">Inspect Badge</a>
                    </div>
                </article>

                <!-- Notification 7 (Read Security) -->
                <article class="notification-item" data-cat="system">
                    <div class="notification-icon-box">&#128274;</div>
                    <div class="notification-content">
                        <h2 class="notification-title">Security Notice: New Login Session</h2>
                        <p class="notification-desc">
                            A sign-in session was recognized from <strong>Chrome on Windows</strong> (Bengaluru, Karnataka). If this was you, no action is required.
                        </p>
                        <div class="notification-time">4 days ago &bull; Account Security</div>
                    </div>
                    <div class="notification-actions">
                        <a href="ShopSettings.aspx" class="btn-shop btn-shop-outline btn-shop-sm">Security Settings</a>
                    </div>
                </article>

            </div>

        </div>

    </div>

    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
</asp:Content>
