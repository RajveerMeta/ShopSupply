<%@ Page Title="Stock Requests - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Requests.aspx.cs" Inherits="ShopSupply.Shop.Requests" %>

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
                    <a href="<%= ResolveUrl("~/Pages/BrowseStock.aspx") %>" class="btn-shop btn-shop-outline btn-shop-sm" style="color:#ffffff; border-color:rgba(255,255,255,0.2);">Browse More Needs &amp; Surplus &rarr;</a>
                </div>
            </div>
            
            <!-- Secondary Navigation Menu -->
            <div class="shop-container">
                <nav class="shop-subnav" aria-label="Shop Navigation">
                    <a href="Dashboard.aspx">Dashboard</a>
                    <a href="PostStock.aspx">Post Stock</a>
                    <a href="MyStock.aspx">My Stock</a>
                    <a href="Requests.aspx" class="is-active">Requests <span class="shop-subnav-badge">4</span></a>
                    <a href="Notifications.aspx">Notifications <span class="shop-subnav-badge">3</span></a>
                    <a href="Profile.aspx">My Profile</a>
                    <a href="ShopSettings.aspx">Shop Settings</a>
                </nav>
            </div>
        </div>

        <div class="shop-container">
            
            <!-- Requests Header -->
            <header class="shop-page-header">
                <div class="shop-page-title-group">
                    <nav class="shop-breadcrumbs" aria-label="Breadcrumb">
                        <a href="Dashboard.aspx">Dashboard</a>
                        <span class="sep">/</span>
                        <span>Stock Exchange Requests</span>
                    </nav>
                    <h1 class="shop-page-title">Exchange &amp; Purchase Requests</h1>
                    <p class="shop-page-subtitle">Manage incoming proposals from local retail stores and track your outgoing purchase orders for nearby surplus inventory.</p>
                </div>
                
                <div class="shop-header-actions">
                    <!-- Dual Section Tabs -->
                    <div style="display:flex; background:var(--cream); padding:4px; border-radius:var(--radius-sm); border:1px solid var(--line);">
                        <button type="button" id="tabIncoming" class="filter-tab-pill is-active" style="border:none;">Incoming Requests (4)</button>
                        <button type="button" id="tabOutgoing" class="filter-tab-pill" style="border:none;">Outgoing Orders (3)</button>
                    </div>
                </div>
            </header>

            <!-- Need Fulfillment Confirmation Banner (?mode=fulfill) -->
            <asp:Panel ID="pnlFulfillConfirm" runat="server" Visible="false" style="margin-bottom:1.5rem;">
                <div class="shop-card" style="border:1px solid var(--orange); background:var(--paper);">
                    <div class="shop-card-body" style="display:flex; align-items:center; justify-content:space-between; flex-wrap:wrap; gap:16px;">
                        <div>
                            <div style="display:flex; align-items:center; gap:8px; margin-bottom:6px;">
                                <span class="badge-pill status-pending"><span class="badge-dot"></span> NEED FULFILLMENT</span>
                                <span style="font:600 11px var(--mono); color:var(--muted);">Nearby Shopkeeper Request</span>
                            </div>
                            <h3 style="font:700 16px var(--display); color:var(--ink); margin:0 0 4px;">
                                <asp:Literal ID="litFulfillTitle" runat="server" Text="Accept &amp; Supply: 28mm Bottle Caps (5 left &bull; Needs 15 Caps)"></asp:Literal>
                            </h3>
                            <p style="font-size:13px; color:var(--muted); margin:0;">
                                <asp:Literal ID="litFulfillMeta" runat="server" Text="Requested by Shop A (Indiranagar &bull; 1.2 km) &bull; Confirm to lock this fulfillment and notify the requesting shopkeeper."></asp:Literal>
                            </p>
                        </div>
                        <div style="display:flex; gap:10px; align-items:center;">
                            <a href="Requests.aspx" class="btn-shop btn-shop-outline btn-shop-sm">Cancel</a>
                            <asp:Button ID="btnConfirmFulfill" runat="server" CssClass="btn-shop btn-shop-primary btn-shop-sm" Text="Confirm Accept &amp; Supply &rarr;" OnClick="btnConfirmFulfill_Click" />
                        </div>
                    </div>
                </div>
            </asp:Panel>

            <asp:Label ID="lblActionStatus" runat="server" Visible="false" style="display:block; margin-bottom:1.25rem; padding:10px 14px; border-radius:8px; background:var(--status-active-bg); color:var(--status-active-text); border:1px solid var(--status-active-border); font:600 13px var(--sans);"></asp:Label>

            <!-- SECTION 1: INCOMING REQUESTS -->
            <div id="sectionIncoming">
                
                <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.25rem;">
                    <div style="font:700 16px var(--display); color:var(--ink);">
                        Incoming Buyer Offers on Your Listed Surplus
                    </div>
                    <span class="badge-pill status-pending" style="font-size:11px;">2 Pending Action</span>
                </div>

                <div class="shop-card">
                    <div class="shop-table-wrapper">
                        <asp:GridView ID="gvIncomingRequests" runat="server"
                            ClientIDMode="Static"
                            AutoGenerateColumns="False"
                            CssClass="shop-gridview shop-table"
                            GridLines="None"
                            ShowHeaderWhenEmpty="True"
                            OnRowCommand="gvIncomingRequests_RowCommand">
                            <HeaderStyle CssClass="gridview-header" />
                            <RowStyle CssClass="gridview-row" />
                            <AlternatingRowStyle CssClass="gridview-row-alt" />
                            <EmptyDataTemplate>
                                <div class="shop-gridview-empty">
                                    <p>No incoming stock requests found.</p>
                                </div>
                            </EmptyDataTemplate>
                            <Columns>
                                <asp:TemplateField HeaderText="Request ID &bull; Received" HeaderStyle-Width="18%">
                                    <ItemTemplate>
                                        <div style="font:700 13px var(--mono); color:var(--ink); margin-bottom:2px;"><%# Eval("RequestId") %></div>
                                        <div style="font:11px var(--mono); color:var(--muted);"><%# Eval("DateReceived") %></div>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Product &bull; Quantity" HeaderStyle-Width="28%">
                                    <ItemTemplate>
                                        <div class="product-item-cell">
                                            <div class="product-thumb"><%# Eval("ProductCode") %></div>
                                            <div class="product-meta-cell">
                                                <strong><%# Eval("ProductName") %></strong>
                                                <span><%# Eval("SKU") %> &bull; Qty: <%# Eval("RequestedQty") %></span>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Requester Shop" HeaderStyle-Width="20%">
                                    <ItemTemplate>
                                        <strong><%# Eval("RequesterName") %></strong>
                                        <div style="font:11.5px var(--mono); color:var(--muted); margin-top:2px;">
                                            <span><%# Eval("RequesterLocation") %> &bull; <%# Eval("RequesterRating") %> &#9733;</span>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Proposed Value" HeaderStyle-Width="16%">
                                    <ItemTemplate>
                                        <div class="table-price">
                                            <strong style="color:var(--ink);"><%# Eval("OfferedAmount") %></strong>
                                            <span><%# Eval("UnitRate") %></span>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Type" HeaderStyle-Width="13%">
                                    <ItemTemplate>
                                        <span class='badge-pill status-<%# Eval("RequestTypeClass") %>' style="font-size:10px;">
                                            <span class="badge-dot"></span> <%# Eval("RequestType") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Status" HeaderStyle-Width="14%">
                                    <ItemTemplate>
                                        <span class='badge-pill status-<%# Eval("StatusClass") %>'>
                                            <span class="badge-dot"></span> <%# Eval("StatusText") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="text-right" ItemStyle-HorizontalAlign="Right">
                                    <ItemTemplate>
                                        <div style="display:flex; gap:6px; justify-content:flex-end; flex-wrap:wrap;">
                                            <asp:LinkButton ID="lbAccept" runat="server" CommandName="AcceptReq" CommandArgument='<%# Eval("RequestId") %>' Visible='<%# Eval("ActionType").ToString() == "review" %>' CssClass="btn-shop btn-shop-primary btn-shop-sm">Accept</asp:LinkButton>
                                            <asp:LinkButton ID="lbDecline" runat="server" CommandName="DeclineReq" CommandArgument='<%# Eval("RequestId") %>' Visible='<%# Eval("ActionType").ToString() == "review" %>' CssClass="btn-shop btn-shop-outline btn-shop-sm">Decline</asp:LinkButton>
                                            <asp:LinkButton ID="lbDispatch" runat="server" CommandName="DispatchReq" CommandArgument='<%# Eval("RequestId") %>' Visible='<%# Eval("ActionType").ToString() == "accepted" %>' CssClass="btn-shop btn-shop-primary btn-shop-sm">Mark Dispatched</asp:LinkButton>
                                            <asp:LinkButton ID="lbComplete" runat="server" CommandName="CompleteReq" CommandArgument='<%# Eval("RequestId") %>' Visible='<%# Eval("ActionType").ToString() == "dispatched" %>' CssClass="btn-shop btn-shop-primary btn-shop-sm">Mark Completed</asp:LinkButton>
                                            <a href='<%# "RequestDetails.aspx?id=" + Eval("RequestId") %>' class="btn-shop btn-shop-outline btn-shop-sm">Review &rarr;</a>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>

            </div>

            <!-- SECTION 2: OUTGOING ORDERS (Hidden by default, toggled via JS) -->
            <div id="sectionOutgoing" style="display:none;">
                
                <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.25rem;">
                    <div style="font:700 16px var(--display); color:var(--ink);">
                        Outgoing Purchase Proposals You Sent to Other Stores
                    </div>
                    <span class="badge-pill status-active" style="font-size:11px;">1 Ready For Pickup</span>
                </div>

                <div class="shop-card">
                    <div class="shop-table-wrapper">
                        <asp:GridView ID="gvOutgoingRequests" runat="server"
                            ClientIDMode="Static"
                            AutoGenerateColumns="False"
                            CssClass="shop-gridview shop-table"
                            GridLines="None"
                            ShowHeaderWhenEmpty="True">
                            <HeaderStyle CssClass="gridview-header" />
                            <RowStyle CssClass="gridview-row" />
                            <AlternatingRowStyle CssClass="gridview-row-alt" />
                            <EmptyDataTemplate>
                                <div class="shop-gridview-empty">
                                    <p>No outgoing stock orders found.</p>
                                </div>
                            </EmptyDataTemplate>
                            <Columns>
                                <asp:TemplateField HeaderText="Order ID &bull; Sent Date" HeaderStyle-Width="18%">
                                    <ItemTemplate>
                                        <div style="font:700 13px var(--mono); color:var(--ink); margin-bottom:2px;"><%# Eval("OrderId") %></div>
                                        <div style="font:11px var(--mono); color:var(--muted);"><%# Eval("DateSent") %></div>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Product &bull; Quantity" HeaderStyle-Width="28%">
                                    <ItemTemplate>
                                        <div class="product-item-cell">
                                            <div class="product-thumb"><%# Eval("ProductCode") %></div>
                                            <div class="product-meta-cell">
                                                <strong><%# Eval("ProductName") %></strong>
                                                <span><%# Eval("SKU") %> &bull; Qty: <%# Eval("OrderedQty") %></span>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Supplier Store" HeaderStyle-Width="20%">
                                    <ItemTemplate>
                                        <strong><%# Eval("SellerName") %></strong>
                                        <div style="font:11.5px var(--mono); color:var(--muted); margin-top:2px;">
                                            <span><%# Eval("SellerLocation") %> &bull; <%# Eval("SellerRating") %> &#9733;</span>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Total Bill" HeaderStyle-Width="16%">
                                    <ItemTemplate>
                                        <div class="table-price">
                                            <strong style="color:var(--status-active-text);"><%# Eval("TotalBill") %></strong>
                                            <span><%# Eval("UnitRate") %></span>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Type" HeaderStyle-Width="13%">
                                    <ItemTemplate>
                                        <span class='badge-pill status-<%# Eval("OrderTypeClass") %>' style="font-size:10px;">
                                            <span class="badge-dot"></span> <%# Eval("OrderType") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Status" HeaderStyle-Width="15%">
                                    <ItemTemplate>
                                        <span class='badge-pill status-<%# Eval("StatusClass") %>'>
                                            <span class="badge-dot"></span> <%# Eval("StatusText") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="text-right" ItemStyle-HorizontalAlign="Right">
                                    <ItemTemplate>
                                        <div style="display:flex; gap:6px; justify-content:flex-end;">
                                            <a href='<%# "RequestDetails.aspx?id=" + Eval("OrderId") %>' class="btn-shop btn-shop-outline btn-shop-sm">Track &rarr;</a>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>

            </div>

        </div>

    </div>

    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
</asp:Content>
