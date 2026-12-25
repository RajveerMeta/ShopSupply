<%@ Page Title="Request Details - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="RequestDetails.aspx.cs" Inherits="ShopSupply.Shop.RequestDetails" %>
<%@ Register Src="~/Shop/ShopTopbar.ascx" TagPrefix="uc" TagName="ShopTopbar" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="<%= ResolveUrl("~/Content/shop.css") %>" />
</asp:Content>

<asp:Content ID="ContentEmpty" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <div class="shop-portal">
        
        <uc:ShopTopbar ID="ShopTopbar1" runat="server" ActiveTab="Requests" ActionText="&larr; Back to Requests" ActionUrl="Requests.aspx" IsActionPrimary="false" />

        <div class="shop-container">

            <asp:Panel ID="pnlNotFound" runat="server" Visible="false" CssClass="shop-card" style="margin-top:2rem; box-shadow:none;">
                <div class="shop-card-body" style="text-align:center; padding:3rem 1.5rem;">
                    <h2 style="font:700 20px var(--display); color:var(--ink); margin:0 0 8px;">Request not found</h2>
                    <p style="font-size:14px; color:var(--muted); margin:0 0 18px;">
                        This trade request does not exist or does not belong to your shop account.
                    </p>
                    <a href="Requests.aspx" class="btn-shop btn-shop-primary btn-shop-sm">&larr; Back to Requests</a>
                </div>
            </asp:Panel>

            <asp:Panel ID="pnlDetails" runat="server">

                <asp:Panel ID="pnlMessage" runat="server" Visible="false" style="margin-top:1.5rem; margin-bottom:1.5rem; padding:12px 16px; border-radius:var(--radius-sm); font:600 13.5px var(--body, sans-serif);">
                    <asp:Literal ID="litMessage" runat="server" />
                </asp:Panel>

                <asp:DataList ID="dlRequestDetails" runat="server" RepeatLayout="Flow" RepeatDirection="Horizontal" CssClass="dl-contents" OnItemCommand="dlRequestDetails_ItemCommand">
                    <ItemTemplate>

                        <!-- Request Details Header -->
                        <header class="shop-page-header">
                            <div class="shop-page-title-group">
                                <nav class="shop-breadcrumbs" aria-label="Breadcrumb">
                                    <a href="Dashboard.aspx">Dashboard</a>
                                    <span class="sep">/</span>
                                    <a href="Requests.aspx">Requests</a>
                                    <span class="sep">/</span>
                                    <span>Trade Proposal #<%# Server.HtmlEncode(Eval("RequestCode").ToString().Trim()) %></span>
                                </nav>
                                <div style="display:flex; align-items:center; gap:12px; margin-bottom:6px; flex-wrap:wrap;">
                                    <span class="badge-pill" data-status='<%# Eval("Status").ToString().Trim().ToLower() %>'>
                                        <%# Eval("Status").ToString().Trim().ToLower() == "pending" ? "Pending Seller Action" : Server.HtmlEncode(Eval("Status").ToString().Trim()) %>
                                    </span>
                                    <span style="font:600 11px var(--mono); color:var(--muted);">Initiated <%# Eval("CreatedAt", "{0:dd MMM yyyy, hh:mm tt}") %> &bull; Updated <%# Eval("UpdatedAt", "{0:dd MMM yyyy, hh:mm tt}") %></span>
                                </div>
                                <h1 class="shop-page-title">Exchange Proposal: <%# Server.HtmlEncode(Eval("RequestCode").ToString().Trim()) %></h1>
                            </div>

                            <asp:Panel ID="pnlSellerActions" runat="server" Visible='<%# Convert.ToInt32(Eval("SellerShopId")) == currentUserId %>' CssClass="shop-header-actions" style="display:flex; gap:8px; flex-wrap:wrap; align-items:center;">
                                <asp:LinkButton ID="btnDecline" runat="server" CommandName="DeclineReq" Visible='<%# Eval("Status").ToString().Trim().ToLower() == "pending" %>' CssClass="btn-shop btn-shop-danger btn-shop-sm" OnClientClick="return confirm('Decline this request?');">&#10006; Decline</asp:LinkButton>
                                <button type="button" id="btnCounterModal" runat="server" visible='<%# Eval("Status").ToString().Trim().ToLower() == "pending" %>' class="btn-shop btn-shop-outline btn-shop-sm" onclick="ShopSupply.openModal('counterModal');">&#8646; Counter Offer</button>
                                <asp:LinkButton ID="btnAccept" runat="server" CommandName="AcceptReq" Visible='<%# Eval("Status").ToString().Trim().ToLower() == "pending" %>' CssClass="btn-shop btn-shop-primary btn-shop-sm">&#10004; Accept</asp:LinkButton>
                                <asp:LinkButton ID="btnDispatch" runat="server" CommandName="DispatchReq" Visible='<%# Eval("Status").ToString().Trim().ToLower() == "accepted" || Eval("Status").ToString().Trim().ToLower() == "approved" %>' CssClass="btn-shop btn-shop-outline btn-shop-sm">Mark Dispatched</asp:LinkButton>
                                <asp:LinkButton ID="btnComplete" runat="server" CommandName="CompleteReq" Visible='<%# Eval("Status").ToString().Trim().ToLower() == "accepted" || Eval("Status").ToString().Trim().ToLower() == "approved" || Eval("Status").ToString().Trim().ToLower() == "dispatched" %>' CssClass="btn-shop btn-shop-outline btn-shop-sm">Mark Completed</asp:LinkButton>
                            </asp:Panel>
                        </header>

                        <!-- Two-Shop Route Connection Card & Status Timeline -->
                        <div class="shop-card" style="margin-bottom:1.75rem;">
                            <div class="shop-card-header">
                                <h3 class="shop-card-title">Shop-to-Shop Connection</h3>
                                <span class="badge-pill status-pending" style="font-size:10.5px;">
                                    <%# Convert.ToInt32(Eval("SellerShopId")) == currentUserId ? "Incoming Request (Seller View)" : "Outgoing Order (Buyer View)" %>
                                </span>
                            </div>
                            <div class="shop-card-body">
                                <div style="display:grid; grid-template-columns:1fr 1fr; gap:24px; align-items:center;">
                                    <div>
                                        <div class="route" style="padding:8px 0;">
                                            <div class="shop-avatar avatar-orange"><%# Server.HtmlEncode(Eval("BuyerShop").ToString().Trim().Length >= 2 ? Eval("BuyerShop").ToString().Trim().Substring(0, 2).ToUpper() : "BY") %></div>
                                            <div class="route-copy">
                                                <strong>Requesting Shop: <%# Server.HtmlEncode(Eval("BuyerShop").ToString().Trim()) %></strong>
                                                <span><%# Server.HtmlEncode(Eval("BuyerCity").ToString().Trim() != "" ? Eval("BuyerCity").ToString().Trim() : "Local Shop") %></span>
                                            </div>
                                            <span class="route-arrow">&#8594;</span>
                                        </div>
                                        <div class="route-line" style="height:18px; margin-left:19px;">
                                            <span></span><span></span>
                                        </div>
                                        <div class="route route-two" style="padding:8px 0;">
                                            <div class="shop-avatar avatar-cream"><%# Server.HtmlEncode(Eval("SellerShop").ToString().Trim().Length >= 2 ? Eval("SellerShop").ToString().Trim().Substring(0, 2).ToUpper() : "SL") %></div>
                                            <div class="route-copy">
                                                <strong>Supplying Shop: <%# Server.HtmlEncode(Eval("SellerShop").ToString().Trim()) %></strong>
                                                <span><%# Server.HtmlEncode(Eval("SellerCity").ToString().Trim() != "" ? Eval("SellerCity").ToString().Trim() : "Verified Supplier") %></span>
                                            </div>
                                            <span class="route-check">&#10003;</span>
                                        </div>
                                    </div>

                                    <!-- 4-Step Status Timeline -->
                                    <div style="background:var(--cream); border:1px solid var(--line); border-radius:var(--radius-sm); padding:1rem 1.25rem;">
                                        <div style="font:600 10.5px var(--mono); text-transform:uppercase; letter-spacing:.08em; color:var(--muted); margin-bottom:12px;">
                                            Fulfillment Status Timeline
                                        </div>
                                        <div style="display:grid; grid-template-columns:repeat(4, 1fr); gap:8px; text-align:center;">
                                            <div class="step-pill step-pill-done">1. Requested</div>
                                            <div class='<%# (Eval("Status").ToString().Trim().ToLower() == "declined" || Eval("Status").ToString().Trim().ToLower() == "rejected") ? "step-pill step-pill-declined" : ((Eval("Status").ToString().Trim().ToLower() == "accepted" || Eval("Status").ToString().Trim().ToLower() == "approved" || Eval("Status").ToString().Trim().ToLower() == "dispatched" || Eval("Status").ToString().Trim().ToLower() == "completed") ? "step-pill step-pill-done" : "step-pill") %>'>
                                                <%# (Eval("Status").ToString().Trim().ToLower() == "declined" || Eval("Status").ToString().Trim().ToLower() == "rejected") ? "2. Declined" : "2. Accepted" %>
                                            </div>
                                            <div class='<%# (Eval("Status").ToString().Trim().ToLower() == "dispatched" || Eval("Status").ToString().Trim().ToLower() == "completed") ? "step-pill step-pill-done" : "step-pill" %>'>3. Dispatched</div>
                                            <div class='<%# Eval("Status").ToString().Trim().ToLower() == "completed" ? "step-pill step-pill-done" : "step-pill" %>'>4. Completed</div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Main Layout: Product & Partner Details -->
                        <div class="details-grid">

                            <!-- Left: Trade Item & Financial Breakdown -->
                            <div class="details-left">

                                <!-- Product Info Card -->
                                <div class="shop-card">
                                    <div class="shop-card-header">
                                        <h3 class="shop-card-title">&#128230; Product Requested</h3>
                                        <a href='<%# "StockDetails.aspx?id=" + Eval("StockId") %>' style="font:600 12px var(--mono); color:var(--orange);">Inspect Stock Card &rarr;</a>
                                    </div>
                                    <div class="shop-card-body">
                                        <div class="product-item-cell" style="margin-bottom:1.25rem;">
                                            <div class="product-thumb" style="width:56px; height:56px; font-size:16px;"><%# Server.HtmlEncode(Eval("ProductName").ToString().Trim().Length >= 3 ? Eval("ProductName").ToString().Trim().Substring(0, 3).ToUpper() : "STK") %></div>
                                            <div class="product-meta-cell">
                                                <strong style="font-size:16px;"><%# Server.HtmlEncode(Eval("ProductName").ToString().Trim()) %></strong>
                                                <span><%# Server.HtmlEncode(Eval("ProductCode").ToString().Trim() != "" ? Eval("ProductCode").ToString().Trim() : Eval("RequestCode").ToString().Trim()) %> &bull; Category: <%# Server.HtmlEncode(Eval("Category").ToString().Trim()) %></span>
                                                <div style="font:11.5px var(--mono); color:var(--muted); margin-top:2px;">
                                                    Current Listed Stock Quantity: <%# Eval("StockQty") %> <%# Server.HtmlEncode(Eval("Unit").ToString().Trim()) %>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Commercial Terms Table -->
                                        <table class="shop-table" style="border:1px solid var(--line); border-radius:var(--radius-sm); overflow:hidden;">
                                            <tbody>
                                                <tr>
                                                    <td style="color:var(--muted); width:45%;">Listed Price</td>
                                                    <td style="font:700 13.5px var(--mono);">&#8377;<%# Eval("SellingPrice", "{0:N2}") %> / <%# Server.HtmlEncode(Eval("Unit").ToString().Trim()) %></td>
                                                </tr>
                                                <tr>
                                                    <td style="color:var(--muted);">Agreed / Proposed Rate</td>
                                                    <td style="font:700 14px var(--mono); color:var(--orange-dark);">&#8377;<%# Eval("UnitRate", "{0:N2}") %> / <%# Server.HtmlEncode(Eval("Unit").ToString().Trim()) %></td>
                                                </tr>
                                                <tr>
                                                    <td style="color:var(--muted);">Requested Quantity</td>
                                                    <td style="font:700 14px var(--mono);"><%# Eval("RequestedQty") %> <%# Server.HtmlEncode(Eval("Unit").ToString().Trim()) %></td>
                                                </tr>
                                                <tr>
                                                    <td style="color:var(--muted);">Pickup / Handover Time</td>
                                                    <td style="font:600 13px var(--mono); color:var(--ink);"><%# Server.HtmlEncode(Eval("PickupTime").ToString().Trim() != "" ? Eval("PickupTime").ToString().Trim() : "To be scheduled") %></td>
                                                </tr>
                                                <tr>
                                                    <td style="color:var(--muted);">Gate Pass Code</td>
                                                    <td style="font:600 13px var(--mono); color:var(--ink);"><%# Server.HtmlEncode(Eval("GatePassCode").ToString().Trim() != "" ? Eval("GatePassCode").ToString().Trim() : "Issued on Acceptance") %></td>
                                                </tr>
                                                <tr style="background:var(--cream);">
                                                    <td style="font:700 14px var(--display); color:var(--ink);">Total Transaction Value</td>
                                                    <td style="font:800 20px var(--mono); color:var(--ink);">&#8377;<%# Eval("OfferedAmount", "{0:N2}") %></td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>

                                <!-- Buyer Message & Notes -->
                                <div class="shop-card">
                                    <div class="shop-card-header">
                                        <h3 class="shop-card-title">&#128172; Buyer Note &amp; Seller Response</h3>
                                    </div>
                                    <div class="shop-card-body">
                                        <div style="background:var(--cream); padding:1rem 1.25rem; border-radius:var(--radius-sm); border-left:4px solid var(--orange); margin-bottom:0.75rem;">
                                            <p style="font-size:14px; line-height:1.6; color:var(--ink); margin:0;">
                                                <%# Server.HtmlEncode(Eval("BuyerMessage").ToString().Trim() != "" ? Eval("BuyerMessage").ToString().Trim() : "No additional buyer message provided.") %>
                                            </p>
                                        </div>
                                        <span style="font:11px var(--mono); color:var(--muted); display:block;">
                                            Message from <%# Server.HtmlEncode(Eval("BuyerOwner").ToString().Trim() + " (" + Eval("BuyerShop").ToString().Trim() + ")") %>
                                        </span>

                                        <asp:Panel ID="pnlSellerNote" runat="server" Visible='<%# Eval("SellerNote") != DBNull.Value && Eval("SellerNote").ToString().Trim() != "" %>' style="margin-top:1rem; padding:1rem 1.25rem; background:var(--status-active-bg); border-radius:var(--radius-sm); border-left:4px solid var(--status-active-text);">
                                            <div style="font:700 11px var(--mono); color:var(--status-active-text); margin-bottom:4px;">SELLER NOTE / COUNTER OFFER</div>
                                            <p style="font-size:13.5px; line-height:1.5; color:var(--ink); margin:0;">
                                                <%# Server.HtmlEncode(Eval("SellerNote").ToString().Trim()) %>
                                            </p>
                                        </asp:Panel>
                                    </div>
                                </div>

                                <!-- Audit Trail & Timeline -->
                                <div class="shop-card">
                                    <div class="shop-card-header">
                                        <h3 class="shop-card-title">&#128337; Audit Trail &amp; Exchange Log</h3>
                                    </div>
                                    <div class="shop-card-body">
                                        <div style="display:flex; flex-direction:column; gap:14px; font-size:13px;">
                                            <div style="display:flex; gap:12px;">
                                                <span style="font:600 11px var(--mono); color:var(--muted); width:115px;"><%# Eval("CreatedAt", "{0:dd MMM, hh:mm tt}") %></span>
                                                <span>Proposal #<%# Server.HtmlEncode(Eval("RequestCode").ToString().Trim()) %> created by <%# Server.HtmlEncode(Eval("BuyerShop").ToString().Trim()) %>.</span>
                                            </div>
                                            <div style="display:flex; gap:12px;">
                                                <span style="font:600 11px var(--mono); color:var(--orange); width:115px;"><%# Eval("UpdatedAt", "{0:dd MMM, hh:mm tt}") %></span>
                                                <span style="color:var(--ink);">Current status: <%# Server.HtmlEncode(Eval("Status").ToString().Trim()) %><%# Eval("GatePassCode").ToString().Trim() != "" ? Server.HtmlEncode(" (Gate Pass: " + Eval("GatePassCode").ToString().Trim() + ")") : "" %></span>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                            </div>

                            <!-- Right: Counterparty Profile & Verification -->
                            <div class="details-right">

                                <div class="shop-card">
                                    <div class="shop-card-header">
                                        <h3 class="shop-card-title">&#127978; <%# Convert.ToInt32(Eval("SellerShopId")) == currentUserId ? "Requester Business Profile" : "Supplier Business Profile" %></h3>
                                    </div>
                                    <div class="shop-card-body">
                                        <div style="display:flex; align-items:center; gap:14px; margin-bottom:1.25rem;">
                                            <div class="shop-avatar-badge" style="background:var(--ink); width:50px; height:50px;">
                                                <%# Server.HtmlEncode((Convert.ToInt32(Eval("SellerShopId")) == currentUserId ? Eval("BuyerShop").ToString().Trim() : Eval("SellerShop").ToString().Trim()).Length >= 2 ? (Convert.ToInt32(Eval("SellerShopId")) == currentUserId ? Eval("BuyerShop").ToString().Trim() : Eval("SellerShop").ToString().Trim()).Substring(0, 2).ToUpper() : "SP") %>
                                            </div>
                                            <div>
                                                <h4 style="font:800 17px var(--display); color:var(--ink); margin:0 0 2px;"><%# Server.HtmlEncode(Convert.ToInt32(Eval("SellerShopId")) == currentUserId ? Eval("BuyerShop").ToString().Trim() : Eval("SellerShop").ToString().Trim()) %></h4>
                                                <div style="font:11.5px var(--mono); color:var(--muted);">Owner: <%# Server.HtmlEncode(Convert.ToInt32(Eval("SellerShopId")) == currentUserId ? Eval("BuyerOwner").ToString().Trim() : Eval("SellerOwner").ToString().Trim()) %></div>
                                            </div>
                                        </div>

                                        <div style="display:flex; flex-direction:column; gap:10px; font-size:13px; margin-bottom:1.5rem;">
                                            <div style="display:flex; justify-content:space-between; border-bottom:1px solid var(--line-subtle); padding-bottom:8px; gap:12px;">
                                                <span style="color:var(--muted);">Store Location</span>
                                                <span style="font-weight:600; text-align:right;"><%# Server.HtmlEncode((Convert.ToInt32(Eval("SellerShopId")) == currentUserId ? Eval("BuyerAddr").ToString().Trim() : Eval("SellerAddr").ToString().Trim()) != "" ? (Convert.ToInt32(Eval("SellerShopId")) == currentUserId ? Eval("BuyerAddr").ToString().Trim() : Eval("SellerAddr").ToString().Trim()) : "Not provided") %></span>
                                            </div>
                                            <div style="display:flex; justify-content:space-between; border-bottom:1px solid var(--line-subtle); padding-bottom:8px;">
                                                <span style="color:var(--muted);">City</span>
                                                <span style="font-weight:600; color:var(--orange);"><%# Server.HtmlEncode((Convert.ToInt32(Eval("SellerShopId")) == currentUserId ? Eval("BuyerCity").ToString().Trim() : Eval("SellerCity").ToString().Trim()) != "" ? (Convert.ToInt32(Eval("SellerShopId")) == currentUserId ? Eval("BuyerCity").ToString().Trim() : Eval("SellerCity").ToString().Trim()) : "Local Area") %></span>
                                            </div>
                                            <div style="display:flex; justify-content:space-between; border-bottom:1px solid var(--line-subtle); padding-bottom:8px;">
                                                <span style="color:var(--muted);">Trade Rating</span>
                                                <span style="font-weight:700; color:var(--ink);">&#11088; <%# string.Format("{0:0.0}", Convert.ToInt32(Eval("SellerShopId")) == currentUserId ? Eval("BuyerRating") : Eval("SellerRating")) %> / 5.0</span>
                                            </div>
                                            <div style="display:flex; justify-content:space-between; border-bottom:1px solid var(--line-subtle); padding-bottom:8px;">
                                                <span style="color:var(--muted);">GSTIN Number</span>
                                                <span style="font:11.5px var(--mono); font-weight:600;"><%# Server.HtmlEncode((Convert.ToInt32(Eval("SellerShopId")) == currentUserId ? Eval("BuyerGstin").ToString().Trim() : Eval("SellerGstin").ToString().Trim()) != "" ? (Convert.ToInt32(Eval("SellerShopId")) == currentUserId ? Eval("BuyerGstin").ToString().Trim() : Eval("SellerGstin").ToString().Trim()) : "Not provided") %></span>
                                            </div>
                                            <div style="display:flex; justify-content:space-between; border-bottom:1px solid var(--line-subtle); padding-bottom:8px;">
                                                <span style="color:var(--muted);">Direct Contact</span>
                                                <span style="font:11.5px var(--mono);"><%# Server.HtmlEncode((Convert.ToInt32(Eval("SellerShopId")) == currentUserId ? Eval("BuyerPhone").ToString().Trim() : Eval("SellerPhone").ToString().Trim()) != "" ? (Convert.ToInt32(Eval("SellerShopId")) == currentUserId ? Eval("BuyerPhone").ToString().Trim() : Eval("SellerPhone").ToString().Trim()) : "Not provided") %></span>
                                            </div>
                                        </div>

                                        <span class="badge-pill status-active" style="width:100%; justify-content:center; padding:6px 0;">
                                            &#10003; Verified Community Retail Partner
                                        </span>
                                    </div>
                                </div>

                                <!-- Pickup Safety & Protocol -->
                                <div class="shop-card" style="background:var(--cream); border:1px solid var(--line);">
                                    <div class="shop-card-body">
                                        <h4 style="font:700 14px var(--display); margin:0 0 8px; color:var(--ink);">&#128274; Trade Protocol</h4>
                                        <p style="font-size:12.5px; color:var(--muted); line-height:1.5; margin:0 0 10px;">
                                            Always verify the Gate Pass code and confirm payment before releasing goods during pickup.
                                        </p>
                                        <a href="Requests.aspx" class="btn-shop btn-shop-outline btn-shop-sm" style="width:100%; text-align:center; box-sizing:border-box;">
                                            &larr; All Shop Requests
                                        </a>
                                    </div>
                                </div>

                            </div>

                        </div>

                    </ItemTemplate>
                </asp:DataList>

            </asp:Panel>

        </div>

    </div>

    <!-- Counter Offer Modal -->
    <div id="counterModal" class="shop-modal-backdrop">
        <div class="shop-modal-card">
            <div class="shop-modal-header">
                <h3>Propose Counter Offer</h3>
                <button type="button" class="shop-modal-close" onclick="ShopSupply.closeModal('counterModal')">&times;</button>
            </div>
            <div class="shop-modal-body">
                <p>Adjust unit rate for <strong><asp:Literal ID="litModalBuyerName" runat="server" Mode="Encode" /></strong>:</p>
                <div class="shop-form-group">
                    <label class="shop-label" for="<%= txtCounterPrice.ClientID %>">Counter Price (&#8377; per unit)</label>
                    <asp:TextBox ID="txtCounterPrice" runat="server" TextMode="Number" step="0.01" CssClass="shop-input" />
                </div>
                <div class="shop-form-group">
                    <label class="shop-label" for="<%= txtCounterNotes.ClientID %>">Note to Buyer</label>
                    <asp:TextBox ID="txtCounterNotes" runat="server" TextMode="MultiLine" Rows="3" CssClass="shop-textarea" placeholder="e.g. Best rate we can offer for this batch." />
                </div>
            </div>
            <div class="shop-modal-footer">
                <button type="button" class="btn-shop btn-shop-outline" onclick="ShopSupply.closeModal('counterModal')">Cancel</button>
                <asp:Button ID="btnSubmitCounter" runat="server" Text="Submit Counter Offer" CssClass="btn-shop btn-shop-primary" OnClick="btnSubmitCounter_Click" />
            </div>
        </div>
    </div>

    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
</asp:Content>
