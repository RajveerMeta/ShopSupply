<%@ Page Title="Shop Settings - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ShopSettings.aspx.cs" Inherits="ShopSupply.Shop.ShopSettings" %>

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
                    <a href="Notifications.aspx">Notifications <span class="shop-subnav-badge">3</span></a>
                    <a href="Profile.aspx">My Profile</a>
                    <a href="ShopSettings.aspx" class="is-active">Shop Settings</a>
                </nav>
            </div>
        </div>

        <div class="shop-container">
            
            <!-- Settings Header -->
            <header class="shop-page-header">
                <div class="shop-page-title-group">
                    <nav class="shop-breadcrumbs" aria-label="Breadcrumb">
                        <a href="Dashboard.aspx">Dashboard</a>
                        <span class="sep">/</span>
                        <span>Shop Settings</span>
                    </nav>
                    <div style="display:flex; align-items:center; gap:12px; margin-bottom:6px;">
                        <span class="badge-pill status-active">&#10003; Account Active &bull; All Systems Operational</span>
                        <span style="font:600 11px var(--mono); color:var(--muted);">Last Updated: 28 Oct 2026</span>
                    </div>
                    <h1 class="shop-page-title">Store &amp; Account Preferences</h1>
                </div>

                <div class="shop-header-actions">
                    <button type="button" class="btn-shop btn-shop-primary btn-shop-sm" onclick="ShopSupply.showToast('✓ Settings saved successfully!');">&#10004; Save All Changes</button>
                </div>
            </header>

            <!-- Settings Layout -->
            <div class="shop-form-layout">
                
                <!-- Main Settings Form Column -->
                <div class="shop-form-column">

                    <!-- Section 0: Low-Stock & Matching Preferences -->
                    <div class="shop-form-card">
                        <h2 class="shop-form-section-title">1. Low-Stock &amp; Matching Preferences</h2>
                        <p class="shop-form-section-desc">Configure automatic low-stock alert thresholds, local matching radius, and Need/Surplus notification triggers.</p>

                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="txtLowStockThreshold">Default Low-Stock Alert Threshold</label>
                                <input type="number" id="txtLowStockThreshold" class="shop-input" value="5" min="1" />
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="ddlMatchingRadius">Nearby Matching Radius</label>
                                <select id="ddlMatchingRadius" class="shop-select" style="width:100%;">
                                    <option value="2">Within 2 km</option>
                                    <option value="5" selected>Within 5 km</option>
                                    <option value="10">Within 10 km</option>
                                    <option value="25">Within 25 km</option>
                                </select>
                            </div>
                        </div>

                        <div style="display:flex; flex-direction:column; gap:12px; margin-top:0.5rem;">
                            <label style="display:flex; align-items:center; justify-content:space-between; padding-bottom:10px; border-bottom:1px solid var(--line-subtle); cursor:pointer;">
                                <div>
                                    <strong style="font-size:13.5px; color:var(--ink); display:block;">Urgent Nearby Needs</strong>
                                    <span style="font-size:12px; color:var(--muted);">Alert me when a shopkeeper within my matching radius posts a low-stock Need Request.</span>
                                </div>
                                <input type="checkbox" checked style="width:18px; height:18px; accent-color:var(--orange);" />
                            </label>

                            <label style="display:flex; align-items:center; justify-content:space-between; padding-bottom:10px; border-bottom:1px solid var(--line-subtle); cursor:pointer;">
                                <div>
                                    <strong style="font-size:13.5px; color:var(--ink); display:block;">Request Accepted Alerts</strong>
                                    <span style="font-size:12px; color:var(--muted);">Instant notification when a nearby supplier accepts my Need Request.</span>
                                </div>
                                <input type="checkbox" checked style="width:18px; height:18px; accent-color:var(--orange);" />
                            </label>

                            <label style="display:flex; align-items:center; justify-content:space-between; cursor:pointer;">
                                <div>
                                    <strong style="font-size:13.5px; color:var(--ink); display:block;">Handover Reminders</strong>
                                    <span style="font-size:12px; color:var(--muted);">Remind me 30 minutes before scheduled pickup or dispatch.</span>
                                </div>
                                <input type="checkbox" checked style="width:18px; height:18px; accent-color:var(--orange);" />
                            </label>
                        </div>

                        <div style="display:flex; justify-content:flex-end; margin-top:1.25rem;">
                            <button type="button" class="btn-shop btn-shop-primary btn-shop-sm" onclick="ShopSupply.showToast('Low-stock & matching preferences saved!');">Save Preferences</button>
                        </div>
                    </div>
                    
                    <!-- Section 2: Trading & Marketplace Visibility -->
                    <div class="shop-form-card">
                        <h2 class="shop-form-section-title">2. Marketplace Trading &amp; Visibility</h2>
                        <p class="shop-form-section-desc">Control whether your surplus stock appears to other local retailers and set your operational radius.</p>

                        <div style="background:var(--cream); padding:1rem 1.25rem; border-radius:var(--radius-sm); display:flex; justify-content:space-between; align-items:center; margin-bottom:1.25rem;">
                            <div>
                                <strong style="font-size:14px; color:var(--ink); display:block;">Store Trading Status</strong>
                                <span style="font-size:12.5px; color:var(--muted);">Currently visible to verified buyers across Bengaluru.</span>
                            </div>
                            <label style="display:inline-flex; align-items:center; gap:8px; cursor:pointer; font:700 13px var(--mono);">
                                <input type="checkbox" checked style="width:18px; height:18px; accent-color:var(--orange);" onchange="ShopSupply.showToast(this.checked ? 'Store status: Open for Trade' : 'Store status: Vacation Mode (Hidden)');" />
                                <span>Open for Trade</span>
                            </label>
                        </div>

                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="ddlTradeRadius">Preferred Trade Radius</label>
                                <select id="ddlTradeRadius" class="shop-select" style="width:100%;">
                                    <option value="5">Within 5 km (Neighborhood only)</option>
                                    <option value="10" selected>Within 10 km (East Bengaluru)</option>
                                    <option value="25">Within 25 km (Greater Bengaluru)</option>
                                    <option value="50">All Karnataka Region</option>
                                </select>
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="txtMinExchange">Min. Exchange Order Value (&#8377;)</label>
                                <input type="number" id="txtMinExchange" class="shop-input" value="500" />
                            </div>
                        </div>

                        <div class="shop-form-group">
                            <label style="display:flex; align-items:center; gap:10px; cursor:pointer; font-size:13.5px; color:var(--ink-soft);">
                                <input type="checkbox" checked style="width:17px; height:17px; accent-color:var(--orange);" />
                                <span>Auto-accept purchase requests that meet 100% asking price from 4.8+ rated retailers.</span>
                            </label>
                        </div>
                    </div>

                    <!-- Section 3: Notifications Preferences -->
                    <div class="shop-form-card">
                        <h2 class="shop-form-section-title">3. Notification &amp; Alert Channels</h2>
                        <p class="shop-form-section-desc">Choose how you wish to receive updates about new proposals, buyer pickups, and stock alerts.</p>

                        <div style="display:flex; flex-direction:column; gap:14px;">
                            <label style="display:flex; align-items:center; justify-content:space-between; padding-bottom:12px; border-bottom:1px solid var(--line-subtle); cursor:pointer;">
                                <div>
                                    <strong style="font-size:13.5px; color:var(--ink); display:block;">Email Notifications</strong>
                                    <span style="font-size:12px; color:var(--muted);">Instant alerts when a buyer sends a trade proposal.</span>
                                </div>
                                <input type="checkbox" checked style="width:18px; height:18px; accent-color:var(--orange);" />
                            </label>

                            <label style="display:flex; align-items:center; justify-content:space-between; padding-bottom:12px; border-bottom:1px solid var(--line-subtle); cursor:pointer;">
                                <div>
                                    <strong style="font-size:13.5px; color:var(--ink); display:block;">SMS Alerts for Handover Reminders</strong>
                                    <span style="font-size:12px; color:var(--muted);">Text messages with buyer pickup codes and driver arrival times.</span>
                                </div>
                                <input type="checkbox" checked style="width:18px; height:18px; accent-color:var(--orange);" />
                            </label>

                            <label style="display:flex; align-items:center; justify-content:space-between; padding-bottom:12px; border-bottom:1px solid var(--line-subtle); cursor:pointer;">
                                <div>
                                    <strong style="font-size:13.5px; color:var(--ink); display:block;">WhatsApp Trade Updates</strong>
                                    <span style="font-size:12px; color:var(--muted);">Direct WhatsApp message when your listed item is marked reserved.</span>
                                </div>
                                <input type="checkbox" checked style="width:18px; height:18px; accent-color:var(--orange);" />
                            </label>

                            <label style="display:flex; align-items:center; justify-content:space-between; cursor:pointer;">
                                <div>
                                    <strong style="font-size:13.5px; color:var(--ink); display:block;">Weekly Surplus Market Digest</strong>
                                    <span style="font-size:12px; color:var(--muted);">Weekly overview of top traded grocery and FMCG items in Bengaluru.</span>
                                </div>
                                <input type="checkbox" style="width:18px; height:18px; accent-color:var(--orange);" />
                            </label>
                        </div>
                    </div>

                    <!-- Section 4: Change Password -->
                    <div class="shop-form-card">
                        <h2 class="shop-form-section-title">4. Account Security &amp; Password</h2>
                        <p class="shop-form-section-desc">Keep your shop credentials secure to protect your business trade records.</p>

                        <div class="shop-form-group">
                            <label class="shop-label" for="txtCurrentPassword">Current Password</label>
                            <input type="password" id="txtCurrentPassword" class="shop-input" placeholder="Enter existing password" />
                        </div>

                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="txtNewPassword">New Password</label>
                                <input type="password" id="txtNewPassword" class="shop-input" placeholder="Minimum 8 characters" />
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="txtConfirmPassword">Confirm New Password</label>
                                <input type="password" id="txtConfirmPassword" class="shop-input" placeholder="Re-enter new password" />
                            </div>
                        </div>

                        <div style="display:flex; justify-content:flex-end; margin-top:8px;">
                            <button type="button" class="btn-shop btn-shop-dark btn-shop-sm" onclick="ShopSupply.showToast('✓ Password updated successfully!');">&#128274; Update Password</button>
                        </div>
                    </div>

                </div>

                <!-- Right Sidebar: Account Status & Danger Zone -->
                <div class="shop-preview-column">
                    
                    <!-- Membership Status -->
                    <div class="shop-form-card">
                        <h3 class="shop-card-title" style="margin-bottom:12px;">Account Subscription</h3>
                        <div style="background:var(--cream); padding:1rem; border-radius:var(--radius-sm); margin-bottom:1rem;">
                            <span style="font:600 10.5px var(--mono); color:var(--muted); text-transform:uppercase;">Current Tier</span>
                            <div style="font:800 18px var(--display); color:var(--ink); margin:2px 0 4px;">ShopSupply Pro Member</div>
                            <span style="font:11.5px var(--mono); color:var(--status-active-text);">&#10003; Free Local Retailer Initiative</span>
                        </div>
                        <ul style="margin:0; padding-left:1.15rem; font-size:12.5px; color:var(--muted); line-height:1.6;">
                            <li>Unlimited surplus stock listings</li>
                            <li>Zero commission on shop-to-shop trades</li>
                            <li>Instant SMS gate pass generation</li>
                            <li>Priority phone concierge support</li>
                        </ul>
                    </div>

                    <!-- Danger Zone -->
                    <div class="shop-form-card" style="border-color:var(--status-rejected-border);">
                        <h3 class="shop-card-title" style="color:var(--status-rejected-text); margin-bottom:8px;">Danger Zone</h3>
                        <p style="font-size:12.5px; color:var(--muted); margin:0 0 12px; line-height:1.45;">
                            Temporarily hide all listings or permanently close your retailer account.
                        </p>
                        
                        <div style="display:flex; flex-direction:column; gap:8px;">
                            <button type="button" class="btn-shop btn-shop-outline btn-shop-sm" style="width:100%;" onclick="if(confirm('Pause all 18 active listings?')) ShopSupply.showToast('All listings paused.');">
                                Pause All 18 Listings
                            </button>
                            <button type="button" class="btn-shop btn-shop-danger btn-shop-sm" style="width:100%;" onclick="ShopSupply.openModal('deactivateModal');">
                                Deactivate Account
                            </button>
                        </div>
                    </div>

                </div>

            </div>

        </div>

    </div>

    <!-- Deactivate Modal -->
    <div id="deactivateModal" class="shop-modal-backdrop">
        <div class="shop-modal-card">
            <div class="shop-modal-header">
                <h3 style="color:var(--status-rejected-text);">Deactivate ShopSupply Account</h3>
                <button type="button" class="shop-modal-close" onclick="ShopSupply.closeModal('deactivateModal')">&times;</button>
            </div>
            <div class="shop-modal-body">
                <p>Are you sure you want to request deactivation for <strong>Green Valley Provisions</strong>?</p>
                <p style="font-size:12.5px; color:var(--muted);">
                    All active listings will be withdrawn from the Bengaluru retailer exchange, and pending trade proposals will be canceled.
                </p>
            </div>
            <div class="shop-modal-footer">
                <button type="button" class="btn-shop btn-shop-outline" onclick="ShopSupply.closeModal('deactivateModal')">Cancel</button>
                <button type="button" class="btn-shop btn-shop-danger" onclick="ShopSupply.closeModal('deactivateModal'); ShopSupply.showToast('Deactivation request registered.');">Confirm Deactivation</button>
            </div>
        </div>
    </div>

    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
</asp:Content>
