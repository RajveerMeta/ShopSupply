<%@ Page Title="Notification Center - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Notifications.aspx.cs" Inherits="ShopSupply.Shop.Notifications" %>
<%@ Register Src="~/Shop/ShopTopbar.ascx" TagPrefix="uc" TagName="ShopTopbar" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="<%= ResolveUrl("~/Content/shop.css") %>" />
</asp:Content>

<asp:Content ID="ContentEmpty" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <div class="shop-portal">
        
        <uc:ShopTopbar ID="ShopTopbar1" runat="server" ActiveTab="Notifications" ActionText="&larr; Back to Dashboard" ActionUrl="Dashboard.aspx" IsActionPrimary="false" />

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
                        <span id="unreadCountBadge" class="badge-pill status-pending" style="font-size:11px;"><asp:Literal ID="litUnreadCount" runat="server" Text="0" /> Unread</span>
                        <span style="font:600 11px var(--mono); color:var(--muted);"><asp:Literal ID="litTotalCount" runat="server" Text="0" /> Total Notifications</span>
                    </div>
                    <h1 class="shop-page-title">Shop Notifications &amp; Alerts</h1>
                </div>

                <div class="shop-header-actions" style="display:flex; gap:10px; align-items:center;">
                    <asp:LinkButton ID="btnMarkAllRead" runat="server" CssClass="btn-shop btn-shop-outline btn-shop-sm" OnClick="btnMarkAllRead_Click">&#10003; Mark All Read</asp:LinkButton>
                    <asp:LinkButton ID="btnClearRead" runat="server" CssClass="btn-shop btn-shop-outline btn-shop-sm" OnClientClick="return confirm('Clear all read notifications?');" OnClick="btnClearRead_Click">&#128465; Clear Read</asp:LinkButton>
                </div>
            </header>

            <asp:Panel ID="pnlMessage" runat="server" Visible="false" style="margin-bottom:1.25rem; padding:12px 16px; border-radius:var(--radius-sm); font:600 13.5px var(--body, sans-serif);">
                <asp:Literal ID="litMessage" runat="server" />
            </asp:Panel>

            <!-- Notification Filter Tabs -->
            <div class="shop-toolbar" style="margin-bottom:1.5rem;">
                <div style="display:flex; gap:8px; flex-wrap:wrap;">
                    <button type="button" class="filter-tab-pill notif-filter-tab is-active" data-cat="all">All</button>
                    <button type="button" class="filter-tab-pill notif-filter-tab" data-cat="request">Requests</button>
                    <button type="button" class="filter-tab-pill notif-filter-tab" data-cat="exchange">Exchanges</button>
                    <button type="button" class="filter-tab-pill notif-filter-tab" data-cat="inventory">Inventory &amp; Needs</button>
                </div>
            </div>

            <!-- Notifications Stream -->
            <div class="notifications-list">
                <asp:DataList ID="dlNotifications" runat="server" RepeatLayout="Flow" RepeatDirection="Horizontal" CssClass="dl-contents" OnItemCommand="dlNotifications_ItemCommand">
                    <ItemTemplate>
                        <article class='notification-item <%# Convert.ToBoolean(Eval("IsRead")) ? "" : "is-unread" %>' data-cat='<%# Eval("Category").ToString().ToLower().Contains("request") ? "request" : (Eval("Category").ToString().ToLower().Contains("exchange") ? "exchange" : ((Eval("Category").ToString().ToLower().Contains("inventory") || Eval("Category").ToString().ToLower().Contains("need")) ? "inventory" : "other")) %>'>
                            <div class="notification-icon-box"></div>
                            <div class="notification-content">
                                <div style="display:flex; align-items:center; gap:8px; margin-bottom:4px; flex-wrap:wrap;">
                                    <span class="badge-pill" data-status='<%# Eval("Category").ToString().Trim().ToLower() %>' style="font-size:10px; padding:2px 8px;"><%# Server.HtmlEncode(Eval("Category").ToString().ToUpper()) %></span>
                                    <span style="font:11px var(--mono); color:var(--muted);"><%# Convert.ToBoolean(Eval("IsRead")) ? "Read" : "Unread Alert" %></span>
                                </div>
                                <h2 class="notification-title"><%# Server.HtmlEncode(Eval("Title").ToString()) %></h2>
                                <p class="notification-desc"><%# Server.HtmlEncode(Eval("Message").ToString()) %></p>
                                <div class="notification-time"><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("dd MMM yyyy, hh:mm tt") %> &bull; <%# Server.HtmlEncode(Eval("Category").ToString()) %></div>
                            </div>
                            <div class="notification-actions">
                                <a href='<%# (Eval("Category").ToString().ToLower().Contains("inventory") || Eval("Category").ToString().ToLower().Contains("need")) ? "MyStock.aspx" : "Requests.aspx" %>' class="btn-shop btn-shop-outline btn-shop-sm">View &rarr;</a>
                                <asp:LinkButton ID="btnMarkOne" runat="server" CommandName="MarkRead" CommandArgument='<%# Eval("Id") %>' Visible='<%# !Convert.ToBoolean(Eval("IsRead")) %>' CssClass="btn-action-icon" ToolTip="Mark as read">&#10003;</asp:LinkButton>
                            </div>
                        </article>
                    </ItemTemplate>
                </asp:DataList>

                <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="text-align:center; padding:3rem 1.5rem;">
                        <h3 style="font:700 18px var(--display); color:var(--ink); margin:0 0 8px;">No notifications yet</h3>
                        <p style="font-size:14px; color:var(--muted); margin:0 0 18px;">
                            New trade requests, stock updates, and alerts for your store will appear here.
                        </p>
                        <a href="Dashboard.aspx" class="btn-shop btn-shop-primary btn-shop-sm">&larr; Back to Dashboard</a>
                    </div>
                </asp:Panel>
            </div>

        </div>

    </div>

    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
    <script>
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
