<%@ Page Title="Stock Details - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="StockDetails.aspx.cs" Inherits="ShopSupply.Shop.StockDetails" %>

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
                    <a href="MyStock.aspx" class="btn-shop btn-shop-outline btn-shop-sm" style="color:#ffffff; border-color:rgba(255,255,255,0.2);">&larr; Back to My Stock</a>
                </div>
            </div>
            
            <!-- Secondary Navigation Menu -->
            <div class="shop-container">
                <nav class="shop-subnav" aria-label="Shop Navigation">
                    <a href="Dashboard.aspx">Dashboard</a>
                    <a href="PostStock.aspx">Post Stock</a>
                    <a href="MyStock.aspx" class="is-active">My Stock</a>
                    <a href="Requests.aspx">Requests <span class="shop-subnav-badge">4</span></a>
                    <a href="Notifications.aspx">Notifications <span class="shop-subnav-badge">3</span></a>
                    <a href="Profile.aspx">My Profile</a>
                    <a href="ShopSettings.aspx">Shop Settings</a>
                </nav>
            </div>
        </div>

        <div class="shop-container">
            
            <!-- Breadcrumbs & Header -->
            <header class="shop-page-header">
                <div class="shop-page-title-group">
                    <nav class="shop-breadcrumbs" aria-label="Breadcrumb">
                        <a href="Dashboard.aspx">Dashboard</a>
                        <span class="sep">/</span>
                        <a href="MyStock.aspx">My Stock</a>
                        <span class="sep">/</span>
                        <span>Fortune Sunlite Sunflower Oil 1L</span>
                    </nav>
                    <div style="display:flex; align-items:center; gap:12px; margin-bottom:6px;">
                        <% if (IsNeedRequest) { %>
                            <span class="badge-pill status-pending"><span class="badge-dot"></span> NEEDED</span>
                        <% } else { %>
                            <span class="badge-pill status-active"><span class="badge-dot"></span> Active Listing</span>
                        <% } %>
                        <span style="font:600 11px var(--mono); color:var(--muted);"><%= ItemCode %> &bull; <%= ItemCategory %></span>
                    </div>
                    <h1 class="shop-page-title"><%= ItemTitle %></h1>
                </div>
                <div class="shop-header-actions">
                    <a href="PostStock.aspx?edit=1" class="btn-shop btn-shop-primary btn-shop-sm">&#9998; Edit Listing</a>
                    <button type="button" class="btn-shop btn-shop-outline btn-shop-sm" onclick="ShopSupply.showToast('Listing paused. Hidden from public buyers.');">&#9208; Pause</button>
                    <button type="button" class="btn-shop btn-shop-danger btn-shop-sm" onclick="if(confirm('Delete this stock listing?')) { ShopSupply.showToast('Listing removed'); setTimeout(function(){ window.location.href='MyStock.aspx'; }, 800); }">&#128465; Delete</button>
                </div>
            </header>

            <!-- Details Grid: Gallery & Specs -->
            <div class="details-grid">
                
                <!-- Left Column: Showcase Media & Verification -->
                <div class="details-gallery">
                    <div class="details-main-img">
                        <span style="font:800 64px var(--display); letter-spacing:-0.08em; color:var(--orange);">OIL</span>
                        <div style="position:absolute; bottom:12px; left:12px; background:rgba(16,38,34,0.85); color:#ffffff; padding:4px 10px; border-radius:var(--radius-sm); font:600 11px var(--mono);">
                            100% Sealed Manufacturer Cartons
                        </div>
                    </div>
                    
                    <div style="display:grid; grid-template-columns:repeat(3, 1fr); gap:10px; margin-top:12px;">
                        <div style="height:70px; background:var(--cream); border:1px solid var(--line); border-radius:var(--radius-sm); display:flex; align-items:center; justify-content:center; font:700 11px var(--mono); color:var(--muted);">
                            FRONT POUCH
                        </div>
                        <div style="height:70px; background:var(--cream); border:1px solid var(--line); border-radius:var(--radius-sm); display:flex; align-items:center; justify-content:center; font:700 11px var(--mono); color:var(--muted);">
                            BATCH &amp; EXP
                        </div>
                        <div style="height:70px; background:var(--cream); border:1px solid var(--line); border-radius:var(--radius-sm); display:flex; align-items:center; justify-content:center; font:700 11px var(--mono); color:var(--muted);">
                            SEALED CASE
                        </div>
                    </div>

                    <!-- Quality & Storage Seal Card -->
                    <div style="margin-top:1.5rem; background:var(--cream); border:1px solid var(--line-subtle); border-radius:var(--radius-sm); padding:1.25rem;">
                        <h4 style="font:700 13px var(--display); margin:0 0 6px; color:var(--ink);">&#128737; Storage &amp; Quality Guarantee</h4>
                        <p style="font-size:12px; color:var(--muted); margin:0 0 8px; line-height:1.45;">
                            Stock kept in temperature-controlled dry storage away from direct sunlight. Original Adani Wilmar barcode and FSSAI mark fully intact.
                        </p>
                        <span style="font:600 10.5px var(--mono); color:var(--status-active-text);">&#10003; Inspected by Green Valley Quality Staff</span>
                    </div>

                    <!-- Active Inquiries on this Item -->
                    <div style="margin-top:1.25rem; background:#ffffff; border:1px solid var(--line); border-radius:var(--radius-sm); padding:1.25rem;">
                        <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:8px;">
                            <strong style="font-size:13px; color:var(--ink);">Buyer Interest on this Listing</strong>
                            <span class="badge-pill status-pending" style="font-size:10px;">1 Active Offer</span>
                        </div>
                        <p style="font-size:12px; color:var(--muted); margin:0 0 10px;">
                            <strong>Kaveri Supermarket</strong> has an open trade request for 30 packets @ &#8377;115/pkt.
                        </p>
                        <a href="RequestDetails.aspx?id=REQ-1042" class="btn-shop btn-shop-outline btn-shop-sm" style="width:100%;">View Open Request &rarr;</a>
                    </div>
                </div>

                <!-- Right Column: Product Breakdown & Trade Terms -->
                <div class="details-content">

                    <asp:Panel ID="pnlNeedView" runat="server" Visible="false">
                        <div class="price-showcase-box" style="border-left:4px solid var(--orange);">
                            <div>
                                <span style="font:600 11px var(--mono); color:var(--muted); text-transform:uppercase; display:block; margin-bottom:2px;">Low-Stock Need Request</span>
                                <div style="display:flex; align-items:baseline; gap:10px;">
                                    <span class="price-selling" style="color:var(--orange-dark);"><%= RemainingQty %> left &bull; Needs <%= NeededQty %> <%= ItemUnit %></span>
                                </div>
                            </div>
                            <span class="badge-pill status-pending"><span class="badge-dot"></span> <%= UrgencyLevel %></span>
                        </div>

                        <div class="details-specs-grid">
                            <div class="spec-item">
                                <div class="spec-item-label">Current Remaining</div>
                                <div class="spec-item-value" style="color:var(--orange-dark);"><%= RemainingQty %> <%= ItemUnit %></div>
                            </div>
                            <div class="spec-item">
                                <div class="spec-item-label">Quantity Needed</div>
                                <div class="spec-item-value"><%= NeededQty %> <%= ItemUnit %></div>
                            </div>
                            <div class="spec-item">
                                <div class="spec-item-label">Category</div>
                                <div class="spec-item-value"><%= ItemCategory %></div>
                            </div>
                            <div class="spec-item">
                                <div class="spec-item-label">Target Price</div>
                                <div class="spec-item-value"><%= TargetPriceText %></div>
                            </div>
                        </div>

                        <div class="shop-card" style="box-shadow:none; margin-bottom:1.5rem;">
                            <div class="shop-card-header">
                                <h3 class="shop-card-title">Requesting Shopkeeper Note</h3>
                            </div>
                            <div class="shop-card-body">
                                <p style="font-size:14px; line-height:1.6; color:var(--ink-soft); margin:0;"><%= NeedNotesText %></p>
                            </div>
                        </div>

                        <!-- Accept & Supply Action Panel -->
                        <div class="shop-card" style="box-shadow:none; border:1px solid var(--orange); background:var(--paper);">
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
                                        <label class="shop-label" for="txtSupplyPrice">Your Unit Price (&#8377;) <span class="shop-label-hint">(Optional)</span></label>
                                        <asp:TextBox ID="txtSupplyPrice" runat="server" ClientIDMode="Static" TextMode="Number" step="0.01" CssClass="shop-input" placeholder="e.g. 2.50"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="shop-form-group">
                                    <label class="shop-label" for="txtSupplyNote">Pickup / Delivery Note</label>
                                    <asp:TextBox ID="txtSupplyNote" runat="server" ClientIDMode="Static" TextMode="MultiLine" CssClass="shop-textarea" style="min-height:70px;" placeholder="e.g. We have 40 caps in surplus. Ready for pickup today."></asp:TextBox>
                                </div>
                                <div style="display:flex; justify-content:space-between; align-items:center; gap:12px; margin-top:1rem;">
                                    <a href="MyStock.aspx" class="btn-shop btn-shop-outline">&larr; Back</a>
                                    <asp:Button ID="btnAcceptSupply" runat="server" ClientIDMode="Static" CssClass="btn-shop btn-shop-primary" Text="Accept &amp; Supply Request &rarr;" OnClick="btnAcceptSupply_Click" />
                                </div>
                            </div>
                        </div>
                    </asp:Panel>

                    <asp:Panel ID="pnlSurplusView" runat="server">
                    
                    <!-- Pricing Showcase -->
                    <div class="price-showcase-box">
                        <div>
                            <span style="font:600 11px var(--mono); color:var(--muted); text-transform:uppercase; display:block; margin-bottom:2px;">Exchange Price (Per Unit)</span>
                            <div style="display:flex; align-items:baseline;">
                                <span class="price-selling">&#8377;118.00</span>
                                <span class="price-original">&#8377;135.00 MRP</span>
                            </div>
                        </div>
                        <div class="price-discount-tag">
                            Save &#8377;17 / pkt (12.6% OFF)
                        </div>
                    </div>

                    <!-- Key Specifications Grid -->
                    <div class="details-specs-grid">
                        <div class="spec-item">
                            <div class="spec-item-label">Available Inventory</div>
                            <div class="spec-item-value">120 Packets (12 Cartons)</div>
                        </div>
                        <div class="spec-item">
                            <div class="spec-item-label">Minimum Order Qty (MOQ)</div>
                            <div class="spec-item-value">10 Packets (1 Carton)</div>
                        </div>
                        <div class="spec-item">
                            <div class="spec-item-label">Product Category</div>
                            <div class="spec-item-value" style="color:var(--orange);">Grocery &amp; Staples</div>
                        </div>
                        <div class="spec-item">
                            <div class="spec-item-label">Brand &amp; Manufacturer</div>
                            <div class="spec-item-value">Fortune / Adani Wilmar</div>
                        </div>
                        <div class="spec-item">
                            <div class="spec-item-label">Best Before / Expiry</div>
                            <div class="spec-item-value">18 September 2027</div>
                        </div>
                        <div class="spec-item">
                            <div class="spec-item-label">Batch &amp; Lot ID</div>
                            <div class="spec-item-value">BATCH-SO-2026-88</div>
                        </div>
                    </div>

                    <!-- Description Card -->
                    <div class="shop-card" style="box-shadow:none; margin-bottom:1.5rem;">
                        <div class="shop-card-header">
                            <h3 class="shop-card-title">&#128196; Product Description</h3>
                        </div>
                        <div class="shop-card-body">
                            <p style="font-size:14px; line-height:1.6; color:var(--ink-soft); margin:0 0 1rem;">
                                Fortune Sunlite Refined Sunflower Oil is rich in Vitamin E and heart-friendly polyunsaturated fatty acids. This inventory is fresh surplus from a corporate bulk catering event cancellation.
                            </p>
                            <ul style="margin:0; padding-left:1.25rem; font-size:13.5px; color:var(--ink-soft); line-height:1.7;">
                                <li>100% genuine sealed manufacturer pouch cartons.</li>
                                <li>10 packets per master carton box (12 master boxes available).</li>
                                <li>Ideal for neighborhood kiranas, retail grocery stores, and fast-casual eateries.</li>
                                <li>Immediate pickup available directly from our Indiranagar store loading area.</li>
                            </ul>
                        </div>
                    </div>

                    <!-- Pickup Location Card -->
                    <div class="shop-card" style="box-shadow:none;">
                        <div class="shop-card-header">
                            <h3 class="shop-card-title">&#127978; Handover &amp; Pickup Location</h3>
                        </div>
                        <div class="shop-card-body">
                            <div style="display:flex; justify-content:space-between; align-items:flex-start; margin-bottom:12px;">
                                <div>
                                    <strong style="font-size:14px; color:var(--ink);">Green Valley Provisions (Main Store)</strong>
                                    <p style="font-size:13px; color:var(--muted); margin:3px 0 0;">
                                        #42, 100ft Road, 4th Block, Indiranagar, Bengaluru, Karnataka &ndash; 560038
                                    </p>
                                    <p style="font-size:12px; color:var(--ink-soft); margin:4px 0 0;">
                                        <strong>Landmark:</strong> Opposite Indiranagar Metro Station (Exit Gate 2, Pillar 128)
                                    </p>
                                </div>
                                <span class="badge-pill status-active" style="font-size:11px;">Rear Dock Access</span>
                            </div>

                            <div style="display:grid; grid-template-columns:1fr 1fr; gap:12px; background:var(--cream); padding:10px 14px; border-radius:var(--radius-sm); font:12px var(--mono);">
                                <div>
                                    <span style="color:var(--muted);">Pickup Hours:</span>
                                    <div style="font-weight:700; color:var(--ink); margin-top:2px;">Mon &ndash; Sun: 8:30 AM &ndash; 8:30 PM</div>
                                </div>
                                <div>
                                    <span style="color:var(--muted);">Handover Contact:</span>
                                    <div style="font-weight:700; color:var(--ink); margin-top:2px;">+91 98450 12345 (Store Desk)</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Bottom Nav Link -->
                    <div style="margin-top:1.5rem; display:flex; justify-content:space-between; align-items:center;">
                        <a href="MyStock.aspx" class="btn-shop btn-shop-outline">&larr; Back to Stock Table</a>
                        <a href="PostStock.aspx" class="btn-shop btn-shop-primary">+ Post Another Surplus Listing</a>
                    </div>
                    </asp:Panel>

                </div>

            </div>

        </div>

    </div>

    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
</asp:Content>
