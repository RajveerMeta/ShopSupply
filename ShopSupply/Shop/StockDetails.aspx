<%@ Page Title="Stock Details - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="StockDetails.aspx.cs" Inherits="ShopSupply.Shop.StockDetails" %>
<%@ Register Src="~/Shop/ShopTopbar.ascx" TagPrefix="uc" TagName="ShopTopbar" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="<%= ResolveUrl("~/Content/shop.css") %>" />
</asp:Content>

<asp:Content ID="ContentEmpty" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <div class="shop-portal">
        
        <uc:ShopTopbar ID="ShopTopbar1" runat="server" ActiveTab="MyStock" ActionText="&larr; Back to My Stock" ActionUrl="MyStock.aspx" IsActionPrimary="false" />

        <div class="shop-container">

            <asp:Panel ID="pnlNotFound" runat="server" Visible="false" CssClass="shop-card" style="margin-top:2rem; box-shadow:none;">
                <div class="shop-card-body" style="text-align:center; padding:3rem 1.5rem;">
                    <h2 style="font:700 20px var(--display); color:var(--ink); margin:0 0 8px;">Stock listing not found</h2>
                    <p style="font-size:14px; color:var(--muted); margin:0 0 18px;">
                        This item may have been removed or is no longer available.
                    </p>
                    <a href="MyStock.aspx" class="btn-shop btn-shop-primary btn-shop-sm">&larr; Back to My Stock</a>
                </div>
            </asp:Panel>

            <asp:Panel ID="pnlDetails" runat="server">

                <asp:Panel ID="pnlMessage" runat="server" Visible="false" style="margin-top:1.5rem; margin-bottom:1.5rem; padding:12px 16px; border-radius:var(--radius-sm); font:600 13.5px var(--body, sans-serif);">
                    <asp:Literal ID="litMessage" runat="server" />
                </asp:Panel>

                <asp:DataList ID="dlStockDetails" runat="server" RepeatLayout="Flow" RepeatDirection="Horizontal" CssClass="dl-contents" OnItemCommand="dlStockDetails_ItemCommand">
                    <ItemTemplate>

                        <!-- Breadcrumbs & Header -->
                        <header class="shop-page-header">
                            <div class="shop-page-title-group">
                                <nav class="shop-breadcrumbs" aria-label="Breadcrumb">
                                    <a href="Dashboard.aspx">Dashboard</a>
                                    <span class="sep">/</span>
                                    <a href="MyStock.aspx">My Stock</a>
                                    <span class="sep">/</span>
                                    <span><%# Server.HtmlEncode(Eval("ProductName").ToString().Trim()) %></span>
                                </nav>
                                <div style="display:flex; align-items:center; gap:12px; margin-bottom:6px; flex-wrap:wrap;">
                                    <span class="badge-pill" data-status='<%# (Eval("Status").ToString().Trim().ToLower() == "need" || Eval("ProductCode").ToString().Trim().ToUpper().StartsWith("NEED-")) ? "need" : Eval("Status").ToString().Trim().ToLower() %>'>
                                        <%# (Eval("Status").ToString().Trim().ToLower() == "need" || Eval("ProductCode").ToString().Trim().ToUpper().StartsWith("NEED-")) ? "NEEDED" : (Eval("Status").ToString().Trim().ToLower() == "paused" ? "Paused" : (Eval("Status").ToString().Trim().ToLower() == "reserved" ? "Reserved" : "Active Listing")) %>
                                    </span>
                                    <span style="font:600 11px var(--mono); color:var(--muted);">
                                        <%# Server.HtmlEncode(Eval("ProductCode").ToString().Trim() != "" ? Eval("ProductCode").ToString().Trim() : ("STK-" + Eval("Id"))) %> &bull; <%# Server.HtmlEncode(Eval("Category").ToString().Trim()) %>
                                    </span>
                                </div>
                                <h1 class="shop-page-title"><%# Server.HtmlEncode(Eval("ProductName").ToString().Trim()) %></h1>
                            </div>

                            <asp:Panel ID="pnlOwnerActions" runat="server" Visible='<%# Convert.ToInt32(Eval("UserId")) == currentUserId %>' CssClass="shop-header-actions" style="display:flex; gap:8px; flex-wrap:wrap; align-items:center;">
                                <a href='<%# "PostStock.aspx?edit=" + Eval("Id") %>' class="btn-shop btn-shop-primary btn-shop-sm">&#9998; Edit Listing</a>
                                <asp:LinkButton ID="btnTogglePause" runat="server" CommandName="TogglePause" Visible='<%# !(Eval("Status").ToString().Trim().ToLower() == "need" || Eval("ProductCode").ToString().Trim().ToUpper().StartsWith("NEED-")) %>' CssClass="btn-shop btn-shop-outline btn-shop-sm">
                                    <%# Eval("Status").ToString().Trim().ToLower() == "paused" ? "\u25B6 Activate" : "\u23F8 Pause" %>
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDeleteStock" runat="server" CommandName="DeleteStock" CssClass="btn-shop btn-shop-danger btn-shop-sm" OnClientClick="return confirm('Delete this stock listing?');">&#128465; Delete</asp:LinkButton>
                            </asp:Panel>
                        </header>

                        <!-- Details Grid: Gallery & Specs -->
                        <div class="details-grid">

                            <!-- Left Column: Showcase Media & Verification -->
                            <div class="details-gallery">
                                <div class="details-main-img" style="overflow:hidden; position:relative;">
                                    <img src='<%# ResolveUrl("~/" + Eval("Image").ToString().Trim()) %>' alt="" style='<%# Eval("Image").ToString().Trim().ToLower().StartsWith("images/") ? "width:100%; height:100%; object-fit:cover;" : "display:none;" %>' />
                                    <span style='<%# Eval("Image").ToString().Trim().ToLower().StartsWith("images/") ? "display:none;" : "font:800 58px var(--display); letter-spacing:-0.08em; color:var(--orange);" %>'>
                                        <%# Server.HtmlEncode(Eval("ProductName").ToString().Trim().Length >= 3 ? Eval("ProductName").ToString().Trim().Substring(0, 3).ToUpper() : "STK") %>
                                    </span>
                                    <div style="position:absolute; bottom:12px; left:12px; background:rgba(16,38,34,0.85); color:#ffffff; padding:4px 10px; border-radius:var(--radius-sm); font:600 11px var(--mono);">
                                        <%# (Eval("Status").ToString().Trim().ToLower() == "need" || Eval("ProductCode").ToString().Trim().ToUpper().StartsWith("NEED-")) ? "Urgent Shop Need" : Server.HtmlEncode(Eval("Status").ToString().Trim() + " Inventory") %>
                                    </div>
                                </div>

                                <!-- Listing Source & Owner Card -->
                                <div style="margin-top:1.5rem; background:var(--cream); border:1px solid var(--line-subtle); border-radius:var(--radius-sm); padding:1.25rem;">
                                    <h4 style="font:700 13px var(--display); margin:0 0 6px; color:var(--ink);">&#128737; Listing Verification</h4>
                                    <p style="font-size:12px; color:var(--muted); margin:0 0 8px; line-height:1.45;">
                                        Listed by <strong><%# Server.HtmlEncode(Eval("ShopName").ToString().Trim()) %></strong> (<%# Server.HtmlEncode(Eval("City").ToString().Trim() != "" ? Eval("City").ToString().Trim() : "Local Shop") %>).
                                        Brand / Type: <strong><%# Server.HtmlEncode(Eval("Brand").ToString().Trim() != "" ? Eval("Brand").ToString().Trim() : "General") %></strong>.
                                    </p>
                                    <span style="font:600 10.5px var(--mono); color:var(--status-active-text);">&#10003; Posted on <%# Eval("DateListed", "{0:dd MMM yyyy}") %></span>
                                </div>
                            </div>

                            <!-- Right Column: Product Breakdown & Trade Terms -->
                            <div class="details-content">

                                <asp:Panel ID="pnlNeedView" runat="server" Visible='<%# (Eval("Status").ToString().Trim().ToLower() == "need" || Eval("ProductCode").ToString().Trim().ToUpper().StartsWith("NEED-")) %>'>
                                    <div class="price-showcase-box" style="border-left:4px solid var(--orange);">
                                        <div>
                                            <span style="font:600 11px var(--mono); color:var(--muted); text-transform:uppercase; display:block; margin-bottom:2px;">Low-Stock Need Request</span>
                                            <div style="display:flex; align-items:baseline; gap:10px;">
                                                <span class="price-selling" style="color:var(--orange-dark);"><%= Server.HtmlEncode(needRemaining) %> left &bull; Needs <%# Eval("Quantity") %> <%# Server.HtmlEncode(Eval("Unit").ToString().Trim()) %></span>
                                            </div>
                                        </div>
                                        <span class="badge-pill" data-status='<%= needUrgency.ToLower() == "urgent" ? "pending" : "active" %>'><%= Server.HtmlEncode(needUrgency) %></span>
                                    </div>

                                    <div class="details-specs-grid">
                                        <div class="spec-item">
                                            <div class="spec-item-label">Current Remaining</div>
                                            <div class="spec-item-value" style="color:var(--orange-dark);"><%= Server.HtmlEncode(needRemaining) %> <%# Server.HtmlEncode(Eval("Unit").ToString().Trim()) %></div>
                                        </div>
                                        <div class="spec-item">
                                            <div class="spec-item-label">Quantity Needed</div>
                                            <div class="spec-item-value"><%# Eval("Quantity") %> <%# Server.HtmlEncode(Eval("Unit").ToString().Trim()) %></div>
                                        </div>
                                        <div class="spec-item">
                                            <div class="spec-item-label">Category</div>
                                            <div class="spec-item-value"><%# Server.HtmlEncode(Eval("Category").ToString().Trim()) %></div>
                                        </div>
                                        <div class="spec-item">
                                            <div class="spec-item-label">Target Price</div>
                                            <div class="spec-item-value"><%# Convert.ToDecimal(Eval("SellingPrice")) > 0 ? ("&#8377;" + Eval("SellingPrice", "{0:N2}") + " / " + Server.HtmlEncode(Eval("Unit").ToString().Trim())) : "Open Quote" %></div>
                                        </div>
                                    </div>

                                    <div class="shop-card" style="box-shadow:none; margin-bottom:1.5rem;">
                                        <div class="shop-card-header">
                                            <h3 class="shop-card-title">Requesting Shopkeeper Note</h3>
                                        </div>
                                        <div class="shop-card-body">
                                            <p style="font-size:14px; line-height:1.6; color:var(--ink-soft); margin:0;"><%= Server.HtmlEncode(needNotes) %></p>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <asp:Panel ID="pnlSurplusView" runat="server" Visible='<%# !(Eval("Status").ToString().Trim().ToLower() == "need" || Eval("ProductCode").ToString().Trim().ToUpper().StartsWith("NEED-")) %>'>
                                    <!-- Pricing Showcase -->
                                    <div class="price-showcase-box">
                                        <div>
                                            <span style="font:600 11px var(--mono); color:var(--muted); text-transform:uppercase; display:block; margin-bottom:2px;">Exchange Price (Per Unit)</span>
                                            <div style="display:flex; align-items:baseline; gap:10px;">
                                                <span class="price-selling">&#8377;<%# Eval("SellingPrice", "{0:N2}") %></span>
                                                <span class="price-original"><%# (Convert.ToDecimal(Eval("OriginalPrice")) > Convert.ToDecimal(Eval("SellingPrice")) && Convert.ToDecimal(Eval("OriginalPrice")) > 0) ? ("&#8377;" + Eval("OriginalPrice", "{0:N2}") + " MRP") : ("Per " + Server.HtmlEncode(Eval("Unit").ToString().Trim())) %></span>
                                            </div>
                                        </div>
                                        <% if (hasDiscount) { %>
                                            <div class="price-discount-tag"><%= Server.HtmlEncode(savingsText) %></div>
                                        <% } %>
                                    </div>

                                    <!-- Key Specifications Grid -->
                                    <div class="details-specs-grid">
                                        <div class="spec-item">
                                            <div class="spec-item-label">Available Inventory</div>
                                            <div class="spec-item-value"><%# Eval("Quantity") %> <%# Server.HtmlEncode(Eval("Unit").ToString().Trim()) %></div>
                                        </div>
                                        <div class="spec-item">
                                            <div class="spec-item-label">Minimum Order Qty (MOQ)</div>
                                            <div class="spec-item-value"><%= Server.HtmlEncode(surplusMoq) %></div>
                                        </div>
                                        <div class="spec-item">
                                            <div class="spec-item-label">Product Category</div>
                                            <div class="spec-item-value" style="color:var(--orange);"><%# Server.HtmlEncode(Eval("Category").ToString().Trim()) %></div>
                                        </div>
                                        <div class="spec-item">
                                            <div class="spec-item-label">Brand</div>
                                            <div class="spec-item-value"><%# Server.HtmlEncode(Eval("Brand").ToString().Trim() != "" ? Eval("Brand").ToString().Trim() : "General") %></div>
                                        </div>
                                        <div class="spec-item">
                                            <div class="spec-item-label">Listing Status</div>
                                            <div class="spec-item-value"><%# Server.HtmlEncode(Eval("Status").ToString().Trim()) %></div>
                                        </div>
                                        <div class="spec-item">
                                            <div class="spec-item-label">Date Listed</div>
                                            <div class="spec-item-value"><%# Eval("DateListed", "{0:dd MMM yyyy}") %></div>
                                        </div>
                                    </div>

                                    <!-- Description Card -->
                                    <div class="shop-card" style="box-shadow:none; margin-bottom:1.5rem;">
                                        <div class="shop-card-header">
                                            <h3 class="shop-card-title">&#128196; Product Description</h3>
                                        </div>
                                        <div class="shop-card-body">
                                            <p style="font-size:14px; line-height:1.6; color:var(--ink-soft); margin:0;"><%= Server.HtmlEncode(surplusCleanDesc) %></p>
                                        </div>
                                    </div>

                                    <!-- Pickup Location Card -->
                                    <div class="shop-card" style="box-shadow:none;">
                                        <div class="shop-card-header">
                                            <h3 class="shop-card-title">&#127978; Handover &amp; Pickup Location</h3>
                                        </div>
                                        <div class="shop-card-body">
                                            <div style="display:flex; justify-content:space-between; align-items:flex-start; margin-bottom:12px; gap:12px;">
                                                <div>
                                                    <strong style="font-size:14px; color:var(--ink);"><%# Server.HtmlEncode(Eval("ShopName").ToString().Trim()) %></strong>
                                                    <p style="font-size:13px; color:var(--muted); margin:3px 0 0;"><%= Server.HtmlEncode(surplusPickup) %></p>
                                                </div>
                                                <span class="badge-pill status-active" style="font-size:11px;">Store Pickup</span>
                                            </div>

                                            <div style="display:grid; grid-template-columns:1fr 1fr; gap:12px; background:var(--cream); padding:10px 14px; border-radius:var(--radius-sm); font:12px var(--mono);">
                                                <div>
                                                    <span style="color:var(--muted);">City / Postal Code:</span>
                                                    <div style="font-weight:700; color:var(--ink); margin-top:2px;"><%# Server.HtmlEncode((Eval("City").ToString().Trim() != "" ? Eval("City").ToString().Trim() : "Local Area") + (Eval("PostalCode").ToString().Trim() != "" ? (" - " + Eval("PostalCode").ToString().Trim()) : "")) %></div>
                                                </div>
                                                <div>
                                                    <span style="color:var(--muted);">Handover Contact:</span>
                                                    <div style="font-weight:700; color:var(--ink); margin-top:2px;"><%# Server.HtmlEncode(Eval("Phone").ToString().Trim() != "" ? Eval("Phone").ToString().Trim() : "Not provided") %></div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>

                            </div>

                        </div>

                    </ItemTemplate>
                </asp:DataList>

                <div class="details-grid" style="margin-top:1.5rem;">
                    <div>
                        <!-- Active Inquiries on this Item (Owner Only) -->
                        <asp:Panel ID="pnlBuyerInterest" runat="server" style="background:#ffffff; border:1px solid var(--line); border-radius:var(--radius-sm); padding:1.25rem;">
                            <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:10px;">
                                <strong style="font-size:13px; color:var(--ink);">Buyer Interest on this Listing</strong>
                                <span class="badge-pill status-pending" style="font-size:10px;"><asp:Literal ID="litOfferCount" runat="server" /></span>
                            </div>

                            <asp:DataList ID="dlOffers" runat="server" RepeatLayout="Flow" RepeatDirection="Horizontal" CssClass="dl-contents">
                                <ItemTemplate>
                                    <div style="padding:10px 0; border-top:1px solid var(--line-subtle);">
                                        <p style="font-size:12px; color:var(--muted); margin:0 0 6px;">
                                            <strong><%# Server.HtmlEncode(Eval("ShopName").ToString()) %></strong> requested <%# Eval("RequestedQty") %> units @ &#8377;<%# Convert.ToDecimal(Eval("UnitRate")).ToString("N2") %>
                                            (<span style="font-weight:700;"><%# Server.HtmlEncode(Eval("Status").ToString()) %></span>)
                                        </p>
                                        <a href='<%# "RequestDetails.aspx?id=" + Eval("RequestCode") %>' class="btn-shop btn-shop-outline btn-shop-sm" style="width:100%; text-align:center; box-sizing:border-box;">View <%# Server.HtmlEncode(Eval("RequestCode").ToString()) %> &rarr;</a>
                                    </div>
                                </ItemTemplate>
                            </asp:DataList>

                            <asp:Panel ID="pnlNoOffers" runat="server" Visible="false">
                                <p style="font-size:12px; color:var(--muted); margin:0;">No trade requests received on this listing yet.</p>
                            </asp:Panel>
                        </asp:Panel>
                    </div>

                    <div>
                        <!-- Accept & Supply Action Panel (Shown only to other shops) -->
                        <asp:Panel ID="pnlAcceptSupply" runat="server" Visible="false" CssClass="shop-card" style="box-shadow:none; border:1px solid var(--orange); background:var(--paper);">
                            <div class="shop-card-header">
                                <h3 class="shop-card-title">Accept &amp; Supply Request</h3>
                                <span class="badge-pill status-active" style="font-size:10px;">Direct Fulfillment</span>
                            </div>
                            <div class="shop-card-body">
                                <div class="shop-form-grid-2">
                                    <div class="shop-form-group">
                                        <label class="shop-label" for="txtSupplyQty">Quantity You Can Supply</label>
                                        <asp:TextBox ID="txtSupplyQty" runat="server" ClientIDMode="Static" TextMode="Number" CssClass="shop-input" min="1"></asp:TextBox>
                                    </div>
                                    <div class="shop-form-group">
                                        <label class="shop-label" for="txtSupplyPrice">Your Unit Price (&#8377;)</label>
                                        <asp:TextBox ID="txtSupplyPrice" runat="server" ClientIDMode="Static" TextMode="Number" step="0.01" CssClass="shop-input" placeholder="e.g. 2.50"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="shop-form-group">
                                    <label class="shop-label" for="txtSupplyNote">Pickup / Delivery Note</label>
                                    <asp:TextBox ID="txtSupplyNote" runat="server" ClientIDMode="Static" TextMode="MultiLine" CssClass="shop-textarea" style="min-height:70px;" placeholder="e.g. We have stock in surplus. Ready for pickup today."></asp:TextBox>
                                </div>
                                <div style="display:flex; justify-content:space-between; align-items:center; gap:12px; margin-top:1rem;">
                                    <a href="Dashboard.aspx" class="btn-shop btn-shop-outline">&larr; Back</a>
                                    <asp:Button ID="btnAcceptSupply" runat="server" ClientIDMode="Static" CssClass="btn-shop btn-shop-primary" Text="Accept &amp; Supply Request &rarr;" OnClick="btnAcceptSupply_Click" />
                                </div>
                            </div>
                        </asp:Panel>

                        <!-- Request Surplus Action Panel (Shown only to other shops) -->
                        <asp:Panel ID="pnlRequestStock" runat="server" Visible="false" CssClass="shop-card" style="box-shadow:none; border:1px solid var(--orange); background:var(--paper);">
                            <div class="shop-card-header">
                                <h3 class="shop-card-title">Request This Surplus Stock</h3>
                                <span class="badge-pill status-active" style="font-size:10px;">Purchase Proposal</span>
                            </div>
                            <div class="shop-card-body">
                                <div class="shop-form-grid-2">
                                    <div class="shop-form-group">
                                        <label class="shop-label" for="txtReqQty">Quantity Needed</label>
                                        <asp:TextBox ID="txtReqQty" runat="server" ClientIDMode="Static" TextMode="Number" CssClass="shop-input" min="1"></asp:TextBox>
                                    </div>
                                    <div class="shop-form-group">
                                        <label class="shop-label" for="txtReqPrice">Proposed Unit Price (&#8377;)</label>
                                        <asp:TextBox ID="txtReqPrice" runat="server" ClientIDMode="Static" TextMode="Number" step="0.01" CssClass="shop-input"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="shop-form-group">
                                    <label class="shop-label" for="txtReqNote">Message to Seller</label>
                                    <asp:TextBox ID="txtReqNote" runat="server" ClientIDMode="Static" TextMode="MultiLine" CssClass="shop-textarea" style="min-height:70px;" placeholder="e.g. Can pick up tomorrow morning from your store."></asp:TextBox>
                                </div>
                                <div style="display:flex; justify-content:space-between; align-items:center; gap:12px; margin-top:1rem;">
                                    <a href="<%= ResolveUrl("~/Pages/BrowseStock.aspx") %>" class="btn-shop btn-shop-outline">&larr; Browse More</a>
                                    <asp:Button ID="btnRequestStock" runat="server" ClientIDMode="Static" CssClass="btn-shop btn-shop-primary" Text="Send Stock Request &rarr;" OnClick="btnRequestStock_Click" />
                                </div>
                            </div>
                        </asp:Panel>

                        <!-- Bottom Nav Link -->
                        <div style="margin-top:1.5rem; display:flex; justify-content:space-between; align-items:center;">
                            <a href="MyStock.aspx" class="btn-shop btn-shop-outline">&larr; Back to Stock Table</a>
                            <a href="PostStock.aspx" class="btn-shop btn-shop-primary">+ Post Another Surplus Listing</a>
                        </div>
                    </div>
                </div>

            </asp:Panel>

        </div>

    </div>

    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
</asp:Content>
