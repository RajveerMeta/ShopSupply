<%@ Page Title="Shop Settings - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ShopSettings.aspx.cs" Inherits="ShopSupply.Shop.ShopSettings" %>
<%@ Register Src="~/Shop/ShopTopbar.ascx" TagPrefix="uc" TagName="ShopTopbar" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="<%= ResolveUrl("~/Content/shop.css") %>" />
</asp:Content>

<asp:Content ID="ContentEmpty" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <div class="shop-portal">
        
        <uc:ShopTopbar ID="ShopTopbar1" runat="server" ActiveTab="ShopSettings" ActionText="&larr; Back to Dashboard" ActionUrl="Dashboard.aspx" IsActionPrimary="false" />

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
                        <asp:Label ID="lblStatusBadge" runat="server" CssClass="badge-pill status-active" Text="&#10003; Account Active &bull; Open for Exchange" />
                        <span style="font:600 11px var(--mono); color:var(--muted);">Last Updated: <asp:Literal ID="litLastUpdated" runat="server" Text="Default" /></span>
                    </div>
                    <h1 class="shop-page-title">Store &amp; Account Preferences</h1>
                </div>

                <div class="shop-header-actions">
                    <asp:Button ID="btnSaveAll" runat="server" CssClass="btn-shop btn-shop-primary btn-shop-sm" Text="&#10004; Save All Changes" OnClick="btnSaveSettings_Click" />
                </div>
            </header>

            <asp:Panel ID="pnlMessage" runat="server" Visible="false" style="margin-bottom:1.25rem; padding:12px 16px; border-radius:var(--radius-sm); font:600 13.5px var(--body, sans-serif);">
                <asp:Literal ID="litMessage" runat="server" />
            </asp:Panel>

            <!-- Settings Layout -->
            <div class="shop-form-layout">
                
                <!-- Main Settings Form Column -->
                <div class="shop-form-column">

                    <!-- Section 1: Low-Stock & Matching Preferences -->
                    <div class="shop-form-card">
                        <h2 class="shop-form-section-title">1. Low-Stock &amp; Matching Preferences</h2>
                        <p class="shop-form-section-desc">Configure automatic low-stock alert thresholds, local matching radius, and Need/Surplus notification triggers.</p>

                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="txtLowStockThreshold">Default Low-Stock Alert Threshold</label>
                                <asp:TextBox ID="txtLowStockThreshold" runat="server" ClientIDMode="Static" TextMode="Number" CssClass="shop-input" Text="5" min="1" />
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="ddlMatchingRadius">Nearby Matching Radius</label>
                                <asp:DropDownList ID="ddlMatchingRadius" runat="server" ClientIDMode="Static" CssClass="shop-select" style="width:100%;">
                                    <asp:ListItem Value="2" Text="Within 2 km" />
                                    <asp:ListItem Value="5" Text="Within 5 km" Selected="True" />
                                    <asp:ListItem Value="10" Text="Within 10 km" />
                                    <asp:ListItem Value="25" Text="Within 25 km" />
                                </asp:DropDownList>
                            </div>
                        </div>

                        <div style="display:flex; flex-direction:column; gap:12px; margin-top:0.5rem;">
                            <label style="display:flex; align-items:center; justify-content:space-between; padding-bottom:10px; border-bottom:1px solid var(--line-subtle); cursor:pointer;">
                                <div>
                                    <strong style="font-size:13.5px; color:var(--ink); display:block;">Urgent Nearby Needs</strong>
                                    <span style="font-size:12px; color:var(--muted);">Alert me when a shopkeeper within my matching radius posts a low-stock Need Request.</span>
                                </div>
                                <asp:CheckBox ID="chkUrgentNeeds" runat="server" Checked="true" />
                            </label>

                            <label style="display:flex; align-items:center; justify-content:space-between; padding-bottom:10px; border-bottom:1px solid var(--line-subtle); cursor:pointer;">
                                <div>
                                    <strong style="font-size:13.5px; color:var(--ink); display:block;">Request Accepted Alerts</strong>
                                    <span style="font-size:12px; color:var(--muted);">Instant notification when a nearby supplier accepts my Need Request.</span>
                                </div>
                                <asp:CheckBox ID="chkRequestAcceptedAlerts" runat="server" Checked="true" />
                            </label>

                            <label style="display:flex; align-items:center; justify-content:space-between; cursor:pointer;">
                                <div>
                                    <strong style="font-size:13.5px; color:var(--ink); display:block;">Handover Reminders</strong>
                                    <span style="font-size:12px; color:var(--muted);">Remind me 30 minutes before scheduled pickup or dispatch.</span>
                                </div>
                                <asp:CheckBox ID="chkHandoverReminders" runat="server" Checked="true" />
                            </label>
                        </div>

                        <div style="display:flex; justify-content:flex-end; margin-top:1.25rem;">
                            <asp:Button ID="btnSavePreferences" runat="server" CssClass="btn-shop btn-shop-primary btn-shop-sm" Text="Save Preferences" OnClick="btnSaveSettings_Click" />
                        </div>
                    </div>
                    
                    <!-- Section 2: Trading & Marketplace Visibility -->
                    <div class="shop-form-card">
                        <h2 class="shop-form-section-title">2. Marketplace Trading &amp; Visibility</h2>
                        <p class="shop-form-section-desc">Control whether your surplus stock appears to other local retailers and set your operational radius.</p>

                        <div style="background:var(--cream); padding:1rem 1.25rem; border-radius:var(--radius-sm); display:flex; justify-content:space-between; align-items:center; margin-bottom:1.25rem;">
                            <div>
                                <strong style="font-size:14px; color:var(--ink); display:block;">Store Trading Status</strong>
                                <span style="font-size:12.5px; color:var(--muted);"><asp:Literal ID="litTradeLocationDesc" runat="server" Text="Currently visible to verified buyers in your local network." /></span>
                            </div>
                            <label style="display:inline-flex; align-items:center; gap:8px; cursor:pointer; font:700 13px var(--mono);">
                                <asp:CheckBox ID="chkOpenForTrade" runat="server" Checked="true" />
                                <span>Open for Trade</span>
                            </label>
                        </div>

                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="ddlTradeRadius">Preferred Trade Radius</label>
                                <asp:DropDownList ID="ddlTradeRadius" runat="server" ClientIDMode="Static" CssClass="shop-select" style="width:100%;">
                                    <asp:ListItem Value="5" Text="Within 5 km (Neighborhood only)" />
                                    <asp:ListItem Value="10" Text="Within 10 km (Local Cluster)" Selected="True" />
                                    <asp:ListItem Value="25" Text="Within 25 km (Citywide)" />
                                    <asp:ListItem Value="50" Text="All Regional Network" />
                                </asp:DropDownList>
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="txtMinExchange">Min. Exchange Order Value (&#8377;)</label>
                                <asp:TextBox ID="txtMinExchange" runat="server" ClientIDMode="Static" TextMode="Number" CssClass="shop-input" Text="500" min="0" />
                            </div>
                        </div>

                        <div class="shop-form-group">
                            <label style="display:flex; align-items:center; gap:10px; cursor:pointer; font-size:13.5px; color:var(--ink-soft);">
                                <asp:CheckBox ID="chkAutoAccept" runat="server" Checked="true" />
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
                                <asp:CheckBox ID="chkEmailNotif" runat="server" Checked="true" />
                            </label>

                            <label style="display:flex; align-items:center; justify-content:space-between; padding-bottom:12px; border-bottom:1px solid var(--line-subtle); cursor:pointer;">
                                <div>
                                    <strong style="font-size:13.5px; color:var(--ink); display:block;">SMS Alerts for Handover Reminders</strong>
                                    <span style="font-size:12px; color:var(--muted);">Text messages with buyer pickup codes and driver arrival times.</span>
                                </div>
                                <asp:CheckBox ID="chkSmsNotif" runat="server" Checked="true" />
                            </label>

                            <label style="display:flex; align-items:center; justify-content:space-between; padding-bottom:12px; border-bottom:1px solid var(--line-subtle); cursor:pointer;">
                                <div>
                                    <strong style="font-size:13.5px; color:var(--ink); display:block;">WhatsApp Trade Updates</strong>
                                    <span style="font-size:12px; color:var(--muted);">Direct WhatsApp message when your listed item is marked reserved.</span>
                                </div>
                                <asp:CheckBox ID="chkWhatsappNotif" runat="server" Checked="true" />
                            </label>

                            <label style="display:flex; align-items:center; justify-content:space-between; cursor:pointer;">
                                <div>
                                    <strong style="font-size:13.5px; color:var(--ink); display:block;">Weekly Surplus Market Digest</strong>
                                    <span style="font-size:12px; color:var(--muted);">Weekly overview of top traded grocery and FMCG items in your city.</span>
                                </div>
                                <asp:CheckBox ID="chkWeeklyDigest" runat="server" Checked="false" />
                            </label>
                        </div>
                    </div>

                    <!-- Section 4: Change Password -->
                    <div class="shop-form-card">
                        <h2 class="shop-form-section-title">4. Account Security &amp; Password</h2>
                        <p class="shop-form-section-desc">Keep your shop credentials secure to protect your business trade records.</p>

                        <div class="shop-form-group">
                            <label class="shop-label" for="txtCurrentPassword">Current Password</label>
                            <asp:TextBox ID="txtCurrentPassword" runat="server" ClientIDMode="Static" TextMode="Password" CssClass="shop-input" placeholder="Enter existing password" />
                        </div>

                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="txtNewPassword">New Password</label>
                                <asp:TextBox ID="txtNewPassword" runat="server" ClientIDMode="Static" TextMode="Password" CssClass="shop-input" placeholder="Minimum 8 characters" />
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="txtConfirmPassword">Confirm New Password</label>
                                <asp:TextBox ID="txtConfirmPassword" runat="server" ClientIDMode="Static" TextMode="Password" CssClass="shop-input" placeholder="Re-enter new password" />
                            </div>
                        </div>

                        <div style="display:flex; justify-content:flex-end; margin-top:8px;">
                            <asp:Button ID="btnUpdatePassword" runat="server" CssClass="btn-shop btn-shop-dark btn-shop-sm" Text="&#128274; Update Password" OnClick="btnUpdatePassword_Click" />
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
                            Temporarily hide all listings or deactivate your retailer account.
                        </p>
                        
                        <div style="display:flex; flex-direction:column; gap:8px;">
                            <asp:Button ID="btnPauseAllListings" runat="server" CssClass="btn-shop btn-shop-outline btn-shop-sm" style="width:100%;" Text="Pause All Active Listings" OnClientClick="return confirm('Pause all active surplus listings?');" OnClick="btnPauseAllListings_Click" />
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
                <p>Are you sure you want to deactivate <strong><asp:Literal ID="litModalShopName" runat="server" Text="your shop" /></strong>?</p>
                <p style="font-size:12.5px; color:var(--muted);">
                    All active listings will be paused from the <asp:Literal ID="litModalCity" runat="server" Text="local" /> retailer exchange, and your store will be closed for trade.
                </p>
            </div>
            <div class="shop-modal-footer">
                <button type="button" class="btn-shop btn-shop-outline" onclick="ShopSupply.closeModal('deactivateModal')">Cancel</button>
                <asp:Button ID="btnConfirmDeactivate" runat="server" CssClass="btn-shop btn-shop-danger" Text="Confirm Deactivation" OnClick="btnConfirmDeactivate_Click" />
            </div>
        </div>
    </div>

    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
</asp:Content>
