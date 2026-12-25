<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="ShopTopbar.ascx.cs" Inherits="ShopSupply.Shop.ShopTopbar" %>

<!-- Shop Owner Secondary Command Topbar -->
<div class="shop-topbar">
    <div class="shop-topbar-inner">
        <div class="shop-identity">
            <div class="shop-avatar-badge" aria-hidden="true"><%= shopAvatar %></div>
            <div class="shop-identity-info">
                <h2><%= shopName %> <span class="badge-pill status-active" style="font-size:10px; padding:2px 8px;">Verified Supplier</span></h2>
                <p><%= shopMeta %></p>
            </div>
        </div>
        <div class="shop-topbar-actions">
            <% if (ShowTradeStatus) { %>
                <div class="shop-badge-status">
                    <span class="status-dot"></span> <%= tradeStatusText %>
                </div>
            <% } %>
            <% if (ActionText != "" && ActionUrl != "") { %>
                <% if (IsActionPrimary) { %>
                    <a href="<%= ResolveUrl(ActionUrl) %>" class="btn-shop btn-shop-primary btn-shop-sm"><%= ActionText %></a>
                <% } else { %>
                    <a href="<%= ResolveUrl(ActionUrl) %>" class="btn-shop btn-shop-outline btn-shop-sm" style="color:#ffffff; border-color:rgba(255,255,255,0.2);"><%= ActionText %></a>
                <% } %>
            <% } %>
        </div>
    </div>

    <!-- Secondary Navigation Menu -->
    <div class="shop-container">
        <nav class="shop-subnav" aria-label="Shop Navigation">
            <a href="<%= ResolveUrl("~/Shop/Dashboard.aspx") %>" class="<%= GetActiveClass("Dashboard") %>">Dashboard</a>
            <a href="<%= ResolveUrl("~/Shop/PostStock.aspx") %>" class="<%= GetActiveClass("PostStock") %>">Post Stock</a>
            <a href="<%= ResolveUrl("~/Shop/MyStock.aspx") %>" class="<%= GetActiveClass("MyStock") %>">My Stock</a>
            <a href="<%= ResolveUrl("~/Shop/Requests.aspx") %>" class="<%= GetActiveClass("Requests") %>">Requests <span class="shop-subnav-badge"><%= pendingReqCount %></span></a>
            <a href="<%= ResolveUrl("~/Shop/Notifications.aspx") %>" class="<%= GetActiveClass("Notifications") %>">Notifications <span class="shop-subnav-badge" id="subnavBadge"><%= unreadNotifCount %></span></a>
            <a href="<%= ResolveUrl("~/Shop/Profile.aspx") %>" class="<%= GetActiveClass("Profile") %>">My Profile</a>
            <a href="<%= ResolveUrl("~/Shop/ShopSettings.aspx") %>" class="<%= GetActiveClass("ShopSettings") %>">Shop Settings</a>
        </nav>
    </div>
</div>
