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
                    <button type="button" id="btnMarkAllRead" class="btn-shop btn-shop-outline btn-shop-sm" onclick="markAllNotificationsRead();">&#10003; Mark All Read</button>
                    <button type="button" class="btn-shop btn-shop-outline btn-shop-sm" onclick="if(confirm('Clear read notifications?')) ShopSupply.showToast('Cleared read items');">&#128465; Clear Read</button>
                </div>
            </header>

            <!-- Notification Filter Tabs -->
            <div class="shop-toolbar" style="margin-bottom:1.5rem;">
                <div style="display:flex; gap:8px; flex-wrap:wrap;">
                    <button type="button" class="filter-tab-pill notif-filter-tab is-active" data-cat="all">All</button>
                    <button type="button" class="filter-tab-pill notif-filter-tab" data-cat="urgent-needs">Urgent Needs</button>
                    <button type="button" class="filter-tab-pill notif-filter-tab" data-cat="request-updates">Request Updates</button>
                    <button type="button" class="filter-tab-pill notif-filter-tab" data-cat="connections">Connections</button>
                </div>
            </div>

            <!-- Notifications Stream -->
            <div class="notifications-list">
                
                <!-- Notification 1 (Unread Urgent Need) -->
                <article class="notification-item is-unread" data-cat="urgent-needs">
                    <div class="notification-icon-box">&#9888;</div>
                    <div class="notification-content">
                        <div style="display:flex; align-items:center; gap:8px; margin-bottom:4px;">
                            <span class="badge-pill status-pending" style="font-size:10px; padding:2px 8px;">URGENT NEED</span>
                            <span style="font:11px var(--mono); color:var(--muted);">1.2 km away</span>
                        </div>
                        <h2 class="notification-title">Kaveri Supermarket has 5 caps left &bull; Needs 15 Caps</h2>
                        <p class="notification-desc">
                            <strong>Kaveri Supermarket</strong> (Indiranagar) is running low on <strong>28mm Bottle Caps</strong> and posted an urgent Need Request for 15 caps.
                        </p>
                        <div class="notification-time">10 minutes ago &bull; Urgent Needs</div>
                    </div>
                    <div class="notification-actions">
                        <a href="Requests.aspx?mode=fulfill&item=caps" class="btn-shop btn-shop-primary btn-shop-sm">Accept &amp; Supply &rarr;</a>
                        <button type="button" class="btn-action-icon" title="Mark as read" onclick="markOneRead(this);">&#10003;</button>
                    </div>
                </article>

                <!-- Notification 2 (Unread Request Update) -->
                <article class="notification-item is-unread" data-cat="request-updates">
                    <div class="notification-icon-box">&#10004;</div>
                    <div class="notification-content">
                        <div style="display:flex; align-items:center; gap:8px; margin-bottom:4px;">
                            <span class="badge-pill status-active" style="font-size:10px; padding:2px 8px;">REQUEST UPDATE</span>
                            <span style="font:11px var(--mono); color:var(--muted);">#NEED-201</span>
                        </div>
                        <h2 class="notification-title">Metro Mart accepted your 15-Cap Need Request</h2>
                        <p class="notification-desc">
                            <strong>Metro Mart</strong> confirmed they have surplus 28mm Bottle Caps and accepted your Need Request. Ready for handover today.
                        </p>
                        <div class="notification-time">35 minutes ago &bull; Request Updates</div>
                    </div>
                    <div class="notification-actions">
                        <a href="RequestDetails.aspx?id=NEED-201" class="btn-shop btn-shop-outline btn-shop-sm">View Timeline &rarr;</a>
                        <button type="button" class="btn-action-icon" title="Mark as read" onclick="markOneRead(this);">&#10003;</button>
                    </div>
                </article>

                <!-- Notification 3 (Unread Connection Invite) -->
                <article class="notification-item is-unread" data-cat="connections">
                    <div class="notification-icon-box">&#129309;</div>
                    <div class="notification-content">
                        <div style="display:flex; align-items:center; gap:8px; margin-bottom:4px;">
                            <span class="badge-pill status-reserved" style="font-size:10px; padding:2px 8px;">CONNECTION</span>
                            <span style="font:11px var(--mono); color:var(--muted);">Verified Partner</span>
                        </div>
                        <h2 class="notification-title">Shop B Packaging invited you to connect</h2>
                        <p class="notification-desc">
                            <strong>Shop B Packaging</strong> (Koramangala) wants to join your preferred local supply network for faster Need &amp; Surplus matching.
                        </p>
                        <div class="notification-time">2 hours ago &bull; Connections</div>
                    </div>
                    <div class="notification-actions">
                        <button type="button" class="btn-shop btn-shop-primary btn-shop-sm" onclick="this.textContent='Connected \u2713'; this.disabled=true; markOneRead(this); ShopSupply.showToast('Connection accepted!');">Accept Connection</button>
                        <a href="Profile.aspx" class="btn-shop btn-shop-outline btn-shop-sm">View Profile</a>
                    </div>
                </article>

                <!-- Notification 4 (Read Urgent Need) -->
                <article class="notification-item" data-cat="urgent-needs">
                    <div class="notification-icon-box">&#128200;</div>
                    <div class="notification-content">
                        <h2 class="notification-title">FreshJuice Corner needs 50 PET Bottles</h2>
                        <p class="notification-desc">
                            <strong>FreshJuice Corner</strong> (HSR Layout) has 12 bottles left and needs 50 units of 500ml PET Bottles today.
                        </p>
                        <div class="notification-time">Yesterday at 6:45 PM &bull; Urgent Needs</div>
                    </div>
                    <div class="notification-actions">
                        <a href="Requests.aspx?mode=fulfill&item=bottles" class="btn-shop btn-shop-outline btn-shop-sm">Accept &amp; Supply &rarr;</a>
                    </div>
                </article>

                <!-- Notification 5 (Read Request Completed) -->
                <article class="notification-item" data-cat="request-updates">
                    <div class="notification-icon-box">&#10004;</div>
                    <div class="notification-content">
                        <h2 class="notification-title">Stock Exchange Completed (#REQ-1018)</h2>
                        <p class="notification-desc">
                            Exchange with <strong>Sri Ganesh Mart</strong> for 15 bags Basmati Rice was finalized. Payment of <strong>&#8377;6,900</strong> confirmed via UPI. Trade rating +5 stars recorded.
                        </p>
                        <div class="notification-time">Yesterday at 4:30 PM &bull; Request Updates</div>
                    </div>
                    <div class="notification-actions">
                        <span class="badge-pill status-active" style="font-size:10.5px;">Completed</span>
                    </div>
                </article>

                <!-- Notification 6 (Read Connection) -->
                <article class="notification-item" data-cat="connections">
                    <div class="notification-icon-box">&#127978;</div>
                    <div class="notification-content">
                        <h2 class="notification-title">Annual GSTIN Verification Renewed</h2>
                        <p class="notification-desc">
                            Your store GSTIN <strong>29AAAAA0000A1Z5</strong> and trade license verification has been confirmed for 2026-2027. Your Verified Supplier badge remains active.
                        </p>
                        <div class="notification-time">3 days ago &bull; Connections &amp; Verification</div>
                    </div>
                    <div class="notification-actions">
                        <a href="Profile.aspx" class="btn-shop btn-shop-outline btn-shop-sm">View Profile</a>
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
    <script>
        function updateUnreadCounters() {
            var unread = document.querySelectorAll('.notification-item.is-unread').length;
            var badge = document.getElementById('unreadCountBadge');
            var subBadge = document.getElementById('subnavBadge');
            if (badge) badge.textContent = unread + ' Unread';
            if (subBadge) subBadge.textContent = unread;
        }
        function markOneRead(btn) {
            var item = btn.closest('.notification-item');
            if (item) item.classList.remove('is-unread');
            updateUnreadCounters();
            if (window.ShopSupply) ShopSupply.showToast('Marked as read');
        }
        function markAllNotificationsRead() {
            document.querySelectorAll('.notification-item.is-unread').forEach(function (el) {
                el.classList.remove('is-unread');
            });
            updateUnreadCounters();
            if (window.ShopSupply) ShopSupply.showToast('All notifications marked as read.');
        }
        document.querySelectorAll('.notif-filter-tab').forEach(function (tab) {
            tab.addEventListener('click', function () {
                document.querySelectorAll('.notif-filter-tab').forEach(function (t) { t.classList.remove('is-active'); });
                this.classList.add('is-active');
                var cat = this.getAttribute('data-cat');
                document.querySelectorAll('.notification-item').forEach(function (item) {
                    item.style.display = (cat === 'all' || item.getAttribute('data-cat') === cat) ? '' : 'none';
                });
            });
        });
    </script>
</asp:Content>
