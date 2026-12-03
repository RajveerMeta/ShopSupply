<%@ Page Title="Request Details - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="RequestDetails.aspx.cs" Inherits="ShopSupply.Shop.RequestDetails" %>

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
                    <a href="Requests.aspx" class="btn-shop btn-shop-outline btn-shop-sm" style="color:#ffffff; border-color:rgba(255,255,255,0.2);">&larr; Back to Requests</a>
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
            
            <!-- Request Details Header -->
            <header class="shop-page-header">
                <div class="shop-page-title-group">
                    <nav class="shop-breadcrumbs" aria-label="Breadcrumb">
                        <a href="Dashboard.aspx">Dashboard</a>
                        <span class="sep">/</span>
                        <a href="Requests.aspx">Requests</a>
                        <span class="sep">/</span>
                        <span>Trade Proposal #REQ-1042</span>
                    </nav>
                    <div style="display:flex; align-items:center; gap:12px; margin-bottom:6px;">
                        <span id="reqStatusBadge" class="badge-pill status-pending"><span class="badge-dot"></span> Pending Seller Action</span>
                        <span style="font:600 11px var(--mono); color:var(--muted);">Initiated Today, 2:15 PM &bull; Valid for 24 Hours</span>
                    </div>
                    <h1 class="shop-page-title">Exchange Proposal: REQ-1042</h1>
                </div>

                <div class="shop-header-actions" id="actionButtonGroup">
                    <button type="button" class="btn-shop btn-shop-danger btn-shop-sm" onclick="if(confirm('Decline this request?')) { setStatusStep('declined'); }">&#10006; Decline</button>
                    <button type="button" class="btn-shop btn-shop-outline btn-shop-sm" onclick="ShopSupply.openModal('counterModal');">&#8646; Counter Offer</button>
                    <button type="button" class="btn-shop btn-shop-primary btn-shop-sm" onclick="setStatusStep('accepted');">&#10004; Accept</button>
                    <button type="button" class="btn-shop btn-shop-outline btn-shop-sm" onclick="setStatusStep('dispatched');">Mark Dispatched</button>
                    <button type="button" class="btn-shop btn-shop-outline btn-shop-sm" onclick="setStatusStep('completed');">Mark Completed</button>
                </div>
            </header>

            <!-- Two-Shop Route Connection Card & Status Timeline -->
            <div class="shop-card" style="margin-bottom:1.75rem;">
                <div class="shop-card-header">
                    <h3 class="shop-card-title">Shop-to-Shop Connection</h3>
                    <span class="badge-pill status-pending" style="font-size:10.5px;">Direct Exchange Route</span>
                </div>
                <div class="shop-card-body">
                    <div style="display:grid; grid-template-columns:1fr 1fr; gap:24px; align-items:center;">
                        <div>
                            <div class="route" style="padding:8px 0;">
                                <div class="shop-avatar avatar-orange">KS</div>
                                <div class="route-copy">
                                    <strong>Requesting Shop: Kaveri Supermarket</strong>
                                    <span>Jayanagar 4th Block &bull; 5.4 km away</span>
                                </div>
                                <span class="route-arrow">&#8594;</span>
                            </div>
                            <div class="route-line" style="height:18px; margin-left:19px;">
                                <span></span><span></span>
                            </div>
                            <div class="route route-two" style="padding:8px 0;">
                                <div class="shop-avatar avatar-cream">GV</div>
                                <div class="route-copy">
                                    <strong>Supplying Shop: Green Valley Provisions</strong>
                                    <span>Indiranagar &bull; Verified Supplier</span>
                                </div>
                                <span class="route-check">&#10003;</span>
                            </div>
                        </div>

                        <!-- 4-Step Status Timeline -->
                        <div style="background:var(--cream); border:1px solid var(--line); border-radius:var(--radius-sm); padding:1rem 1.25rem;">
                            <div style="font:600 10.5px var(--mono); text-transform:uppercase; letter-spacing:.08em; color:var(--muted); margin-bottom:12px;">
                                Fulfillment Status Timeline
                            </div>
                            <div id="statusTimeline" style="display:grid; grid-template-columns:repeat(4, 1fr); gap:8px; text-align:center;">
                                <div class="timeline-step is-done" data-step="requested" style="padding:8px 6px; border-radius:6px; background:var(--status-active-bg); border:1px solid var(--status-active-border); color:var(--status-active-text); font:700 11px var(--mono);">
                                    1. Requested
                                </div>
                                <div class="timeline-step" data-step="accepted" style="padding:8px 6px; border-radius:6px; background:var(--paper); border:1px solid var(--line); color:var(--muted); font:600 11px var(--mono);">
                                    2. Accepted
                                </div>
                                <div class="timeline-step" data-step="dispatched" style="padding:8px 6px; border-radius:6px; background:var(--paper); border:1px solid var(--line); color:var(--muted); font:600 11px var(--mono);">
                                    3. Dispatched
                                </div>
                                <div class="timeline-step" data-step="completed" style="padding:8px 6px; border-radius:6px; background:var(--paper); border:1px solid var(--line); color:var(--muted); font:600 11px var(--mono);">
                                    4. Completed
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Main Layout: Product & Buyer Details -->
            <div class="details-grid">
                
                <!-- Left: Trade Item & Financial Breakdown -->
                <div class="details-left">
                    
                    <!-- Product Info Card -->
                    <div class="shop-card">
                        <div class="shop-card-header">
                            <h3 class="shop-card-title">&#128230; Product Requested</h3>
                            <a href="StockDetails.aspx?id=1" style="font:600 12px var(--mono); color:var(--orange);">Inspect Stock Card &rarr;</a>
                        </div>
                        <div class="shop-card-body">
                            <div class="product-item-cell" style="margin-bottom:1.25rem;">
                                <div class="product-thumb" style="width:56px; height:56px; font-size:16px;">OIL</div>
                                <div class="product-meta-cell">
                                    <strong style="font-size:16px;">Fortune Sunlite Sunflower Oil 1L Pouch</strong>
                                    <span>SKU-GVP-0421 &bull; Category: Grocery &amp; Staples</span>
                                    <div style="font:11.5px var(--mono); color:var(--muted); margin-top:2px;">
                                        Total Surplus Available in Your Store: 120 Packets (12 Cartons)
                                    </div>
                                </div>
                            </div>

                            <!-- Commercial Terms Table -->
                            <table class="shop-table" style="border:1px solid var(--line); border-radius:var(--radius-sm); overflow:hidden;">
                                <tbody>
                                    <tr>
                                        <td style="color:var(--muted); width:45%;">Your Listed Asking Price</td>
                                        <td style="font:700 13.5px var(--mono);">&#8377;118.00 / packet</td>
                                    </tr>
                                    <tr>
                                        <td style="color:var(--muted);">Buyer Proposed Price</td>
                                        <td style="font:700 14px var(--mono); color:var(--orange-dark);">&#8377;115.00 / packet (2.5% negotiation)</td>
                                    </tr>
                                    <tr>
                                        <td style="color:var(--muted);">Requested Quantity</td>
                                        <td style="font:700 14px var(--mono);">30 Packets (3 Cartons)</td>
                                    </tr>
                                    <tr>
                                        <td style="color:var(--muted);">Proposed Handover Date</td>
                                        <td style="font:600 13px var(--mono); color:var(--ink);">Tomorrow, 2 Nov 2026 @ 11:00 AM</td>
                                    </tr>
                                    <tr>
                                        <td style="color:var(--muted);">Handover / Delivery Method</td>
                                        <td style="font:600 13px var(--mono); color:var(--ink);">Self-Pickup by Buyer Tempo</td>
                                    </tr>
                                    <tr style="background:var(--cream);">
                                        <td style="font:700 14px var(--display); color:var(--ink);">Total Transaction Value</td>
                                        <td style="font:800 20px var(--mono); color:var(--ink);">&#8377;3,450.00</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>

                    <!-- Buyer Message & Notes -->
                    <div class="shop-card">
                        <div class="shop-card-header">
                            <h3 class="shop-card-title">&#128172; Buyer Note &amp; Instructions</h3>
                        </div>
                        <div class="shop-card-body">
                            <div style="background:var(--cream); padding:1rem 1.25rem; border-radius:var(--radius-sm); border-left:4px solid var(--orange); margin-bottom:1rem;">
                                <p style="font-size:14px; line-height:1.6; color:var(--ink); margin:0;">
                                    &ldquo;Namaste Rajesh bhai, We are assembling 50 Diwali grocery packs for a nearby bank and ran short on 1L sunflower pouches. Can send our pickup boy with an auto at 11 AM tomorrow. Payment will be transferred via GooglePay/UPI at your counter before loading.&rdquo;
                                </p>
                            </div>
                            <span style="font:11px var(--mono); color:var(--muted); display:block;">
                                Note sent by Suresh Ramanathan &bull; Verified Store Proprietor
                            </span>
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
                                    <span style="font:600 11px var(--mono); color:var(--muted); width:85px;">2:15 PM</span>
                                    <span>Proposal initiated by Kaveri Supermarket (#REQ-1042).</span>
                                </div>
                                <div style="display:flex; gap:12px;">
                                    <span style="font:600 11px var(--mono); color:var(--muted); width:85px;">2:16 PM</span>
                                    <span>SMS and Push Notification sent to Green Valley Provisions.</span>
                                </div>
                                <div style="display:flex; gap:12px;">
                                    <span style="font:600 11px var(--mono); color:var(--orange); width:85px;">Pending</span>
                                    <span style="color:var(--orange);">Awaiting your decision to Accept, Counter, or Decline.</span>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>

                <!-- Right: Requester Profile & Verification -->
                <div class="details-right">
                    
                    <!-- Requester Profile Card -->
                    <div class="shop-card">
                        <div class="shop-card-header">
                            <h3 class="shop-card-title">&#127978; Requester Business Profile</h3>
                        </div>
                        <div class="shop-card-body">
                            <div style="display:flex; align-items:center; gap:14px; margin-bottom:1.25rem;">
                                <div class="shop-avatar-badge" style="background:var(--ink); width:50px; height:50px;">KS</div>
                                <div>
                                    <h4 style="font:800 17px var(--display); color:var(--ink); margin:0 0 2px;">Kaveri Supermarket</h4>
                                    <div style="font:11.5px var(--mono); color:var(--muted);">Proprietor: Suresh Ramanathan</div>
                                </div>
                            </div>

                            <div style="display:flex; flex-direction:column; gap:10px; font-size:13px; margin-bottom:1.5rem;">
                                <div style="display:flex; justify-content:space-between; border-bottom:1px solid var(--line-subtle); padding-bottom:8px;">
                                    <span style="color:var(--muted);">Store Location</span>
                                    <span style="font-weight:600; text-align:right;">#89, 9th Main, Jayanagar 4th Block</span>
                                </div>
                                <div style="display:flex; justify-content:space-between; border-bottom:1px solid var(--line-subtle); padding-bottom:8px;">
                                    <span style="color:var(--muted);">Distance from Your Shop</span>
                                    <span style="font-weight:600; color:var(--orange);">5.4 km (18 mins drive)</span>
                                </div>
                                <div style="display:flex; justify-content:space-between; border-bottom:1px solid var(--line-subtle); padding-bottom:8px;">
                                    <span style="color:var(--muted);">Trade Reliability Rating</span>
                                    <span style="font-weight:700; color:var(--ink);">&#11088; 4.8 / 5.0 (38 completed)</span>
                                </div>
                                <div style="display:flex; justify-content:space-between; border-bottom:1px solid var(--line-subtle); padding-bottom:8px;">
                                    <span style="color:var(--muted);">GSTIN Number</span>
                                    <span style="font:11.5px var(--mono); font-weight:600;">29BBBBB1111B1Z2</span>
                                </div>
                                <div style="display:flex; justify-content:space-between; border-bottom:1px solid var(--line-subtle); padding-bottom:8px;">
                                    <span style="color:var(--muted);">Direct Contact</span>
                                    <span style="font:11.5px var(--mono);">+91 98452 77890</span>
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
                                For your security, always inspect the buyer OTP / Gate Pass before handing over goods from your rear bay. Do not release inventory before receiving payment confirmation.
                            </p>
                            <button type="button" class="btn-shop btn-shop-outline btn-shop-sm" style="width:100%;" onclick="ShopSupply.showToast('Standard handover guidelines copied');">
                                View Handover Checklist
                            </button>
                        </div>
                    </div>

                </div>

            </div>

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
                <p>Adjust price or quantity proposal for Kaveri Supermarket:</p>
                <div class="shop-form-group">
                    <label class="shop-label" for="txtCounterPrice">Counter Price (&#8377; per unit)</label>
                    <input type="number" id="txtCounterPrice" class="shop-input" value="117" />
                </div>
                <div class="shop-form-group">
                    <label class="shop-label" for="txtCounterNotes">Note to Buyer</label>
                    <textarea class="shop-textarea" style="min-height:70px;" placeholder="e.g. Best price we can offer is ₹117 given packaging quality."></textarea>
                </div>
            </div>
            <div class="shop-modal-footer">
                <button type="button" class="btn-shop btn-shop-outline" onclick="ShopSupply.closeModal('counterModal')">Cancel</button>
                <button type="button" class="btn-shop btn-shop-primary" onclick="ShopSupply.closeModal('counterModal'); ShopSupply.showToast('Counter offer sent to buyer');">Submit Counter Offer</button>
            </div>
        </div>
    </div>

    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
    <script>
        function setStatusStep(step) {
            var badge = document.getElementById('reqStatusBadge');
            var order = ['requested', 'accepted', 'dispatched', 'completed'];
            var steps = document.querySelectorAll('#statusTimeline .timeline-step');

            if (step === 'declined') {
                if (badge) {
                    badge.className = 'badge-pill status-rejected';
                    badge.innerHTML = '<span class="badge-dot"></span> Declined';
                }
                if (window.ShopSupply) ShopSupply.showToast('Proposal declined.');
                return;
            }

            var targetIdx = order.indexOf(step);
            steps.forEach(function (el) {
                var idx = order.indexOf(el.getAttribute('data-step'));
                if (idx <= targetIdx) {
                    el.style.background = 'var(--status-active-bg)';
                    el.style.borderColor = 'var(--status-active-border)';
                    el.style.color = 'var(--status-active-text)';
                    el.style.fontWeight = '700';
                } else {
                    el.style.background = 'var(--paper)';
                    el.style.borderColor = 'var(--line)';
                    el.style.color = 'var(--muted)';
                    el.style.fontWeight = '600';
                }
            });

            if (badge) {
                badge.className = 'badge-pill ' + (step === 'dispatched' ? 'status-reserved' : 'status-active');
                var label = step.charAt(0).toUpperCase() + step.slice(1);
                badge.innerHTML = '<span class="badge-dot"></span> ' + label;
            }
            if (window.ShopSupply) {
                ShopSupply.showToast('Status updated to ' + step.charAt(0).toUpperCase() + step.slice(1) + '.');
            }
        }
    </script>
</asp:Content>
