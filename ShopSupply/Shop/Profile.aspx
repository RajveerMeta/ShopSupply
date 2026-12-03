<%@ Page Title="My Profile - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="ShopSupply.Shop.Profile" %>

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
                    <a href="ShopSettings.aspx" class="btn-shop btn-shop-outline btn-shop-sm" style="color:#ffffff; border-color:rgba(255,255,255,0.2);">&#9881; Shop Settings</a>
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
                    <a href="Profile.aspx" class="is-active">My Profile</a>
                    <a href="ShopSettings.aspx">Shop Settings</a>
                </nav>
            </div>
        </div>

        <div class="shop-container">
            
            <!-- Profile Header Card -->
            <header class="shop-page-header">
                <div class="shop-page-title-group">
                    <nav class="shop-breadcrumbs" aria-label="Breadcrumb">
                        <a href="Dashboard.aspx">Dashboard</a>
                        <span class="sep">/</span>
                        <span>Shop Profile</span>
                    </nav>
                    <div style="display:flex; align-items:center; gap:12px; margin-bottom:6px;">
                        <span class="badge-pill status-active">&#10003; Verified Tier 2 Merchant</span>
                        <span style="font:600 11px var(--mono); color:var(--muted);">Member Since August 2024</span>
                    </div>
                    <h1 class="shop-page-title">Shop &amp; Owner Profile</h1>
                </div>

                <div class="shop-header-actions">
                    <button type="button" id="btnToggleEdit" class="btn-shop btn-shop-primary btn-shop-sm" onclick="toggleEditProfile();">&#9998; Edit Profile Details</button>
                    <button type="button" id="btnSaveProfile" class="btn-shop btn-shop-success btn-shop-sm" style="display:none;" onclick="saveProfileChanges();">&#10004; Save Changes</button>
                </div>
            </header>

            <!-- Profile Overview Banner -->
            <div class="shop-card" style="margin-bottom:2rem;">
                <div class="shop-card-body" style="display:flex; align-items:center; justify-content:space-between; gap:2rem; flex-wrap:wrap;">
                    <div style="display:flex; align-items:center; gap:1.5rem;">
                        <div class="shop-avatar-badge" style="width:72px; height:72px; font-size:26px; border-radius:var(--radius-md);">
                            GV
                        </div>
                        <div>
                            <h2 style="font:800 24px var(--display); color:var(--ink); margin:0 0 4px;">Green Valley Provisions</h2>
                            <p style="font-size:14px; color:var(--muted); margin:0 0 6px;">
                                <strong>Rajesh Mehta</strong> (Proprietor &bull; Primary Contact)
                            </p>
                            <div style="display:flex; gap:10px; font:11.5px var(--mono);">
                                <span style="color:var(--orange-dark); font-weight:700;">&#11088; 4.9 Rating (42 Trades)</span>
                                <span style="color:var(--line);">&bull;</span>
                                <span style="color:var(--muted);">Indiranagar, Bengaluru</span>
                            </div>
                        </div>
                    </div>

                    <div style="display:flex; gap:20px;">
                        <div style="text-align:right;">
                            <span style="font:600 10.5px var(--mono); color:var(--muted); text-transform:uppercase;">Stock Moved</span>
                            <div style="font:800 20px var(--display); color:var(--ink);">&#8377;1,48,500</div>
                        </div>
                        <div style="text-align:right;">
                            <span style="font:600 10.5px var(--mono); color:var(--muted); text-transform:uppercase;">Reliability Score</span>
                            <div style="font:800 20px var(--display); color:var(--status-active-text);">98.6%</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- B2B Network Stats -->
            <div style="display:grid; grid-template-columns:repeat(4, minmax(0, 1fr)); gap:16px; margin-bottom:2rem;">
                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.15rem 1.25rem;">
                        <span style="font:600 10.5px var(--mono); color:var(--muted); text-transform:uppercase; letter-spacing:.06em;">Connected Partner Shops</span>
                        <div style="font:800 28px var(--display); color:var(--ink); margin-top:4px;">19</div>
                    </div>
                </div>
                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.15rem 1.25rem;">
                        <span style="font:600 10.5px var(--mono); color:var(--muted); text-transform:uppercase; letter-spacing:.06em;">Needs Fulfilled</span>
                        <div style="font:800 28px var(--display); color:var(--orange); margin-top:4px;">28</div>
                    </div>
                </div>
                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.15rem 1.25rem;">
                        <span style="font:600 10.5px var(--mono); color:var(--muted); text-transform:uppercase; letter-spacing:.06em;">Surplus Shared</span>
                        <div style="font:800 28px var(--display); color:var(--ink); margin-top:4px;">42</div>
                    </div>
                </div>
                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.15rem 1.25rem;">
                        <span style="font:600 10.5px var(--mono); color:var(--muted); text-transform:uppercase; letter-spacing:.06em;">Fulfillment Rate</span>
                        <div style="font:800 28px var(--display); color:var(--status-active-text); margin-top:4px;">98.6%</div>
                    </div>
                </div>
            </div>

            <!-- Profile Information Form Layout -->
            <div class="shop-form-layout">
                
                <!-- Left Form Column -->
                <div class="shop-form-column">
                    
                    <!-- Section 1: Personal Contact Info -->
                    <div class="shop-form-card">
                        <h2 class="shop-form-section-title">1. Personal &amp; Account Information</h2>
                        <p class="shop-form-section-desc">Owner contact used by platform administrators and trade partners during urgent pickups.</p>

                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="txtOwnerName">Full Name</label>
                                <input type="text" id="txtOwnerName" class="shop-input" value="Rajesh Mehta" readonly />
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="txtOwnerPhone">Phone Number</label>
                                <input type="text" id="txtOwnerPhone" class="shop-input" value="+91 98450 12345" readonly />
                            </div>
                        </div>

                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="txtOwnerEmail">Email Address</label>
                                <input type="email" id="txtOwnerEmail" class="shop-input" value="rajesh.mehta@greenvalleyprovisions.in" readonly />
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="txtDesignation">Designation / Role</label>
                                <input type="text" id="txtDesignation" class="shop-input" value="Managing Proprietor" readonly />
                            </div>
                        </div>
                    </div>

                    <!-- Section 2: Store & Business Details -->
                    <div class="shop-form-card">
                        <h2 class="shop-form-section-title">2. Business &amp; Entity Information</h2>
                        <p class="shop-form-section-desc">Details shown on official ShopSupply gate passes, trade invoices, and buyer search results.</p>

                        <div class="shop-form-group">
                            <label class="shop-label" for="txtBusinessName">Business / Store Name</label>
                            <input type="text" id="txtBusinessName" class="shop-input" value="Green Valley Provisions" readonly />
                        </div>

                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="txtBusinessType">Business Category</label>
                                <input type="text" id="txtBusinessType" class="shop-input" value="Independent Supermarket & Daily Essentials" readonly />
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="txtGSTIN">GSTIN Number</label>
                                <input type="text" id="txtGSTIN" class="shop-input" value="29AAAAA0000A1Z5" readonly />
                            </div>
                        </div>

                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="txtFSSAI">FSSAI License No.</label>
                                <input type="text" id="txtFSSAI" class="shop-input" value="11221334000128" readonly />
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="txtOperatingHours">Operating Hours</label>
                                <input type="text" id="txtOperatingHours" class="shop-input" value="Mon - Sun: 8:00 AM - 9:30 PM" readonly />
                            </div>
                        </div>
                    </div>

                    <!-- Section 3: Physical Address & Location -->
                    <div class="shop-form-card">
                        <h2 class="shop-form-section-title">3. Physical Store Address</h2>
                        <p class="shop-form-section-desc">Ensure precise postal details so nearby tempo and logistics operators arrive at the right entrance.</p>

                        <div class="shop-form-group">
                            <label class="shop-label" for="txtAddress">Street Address &amp; Shop Number</label>
                            <input type="text" id="txtAddress" class="shop-input" value="#42, 100ft Road, 4th Block, Indiranagar" readonly />
                        </div>

                        <div class="shop-form-grid-3">
                            <div class="shop-form-group">
                                <label class="shop-label" for="txtCity">City</label>
                                <input type="text" id="txtCity" class="shop-input" value="Bengaluru" readonly />
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="txtState">State</label>
                                <input type="text" id="txtState" class="shop-input" value="Karnataka" readonly />
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="txtPinCode">PIN Code</label>
                                <input type="text" id="txtPinCode" class="shop-input" value="560038" readonly />
                            </div>
                        </div>

                        <div class="shop-form-group">
                            <label class="shop-label" for="txtLandmark">Landmark &amp; Loading Access</label>
                            <input type="text" id="txtLandmark" class="shop-input" value="Opposite Indiranagar Metro Station (Pillar 128) &bull; Rear service lane entrance" readonly />
                        </div>
                    </div>

                    <!-- Section 4: Connected Partner Shops -->
                    <div class="shop-card" style="box-shadow:none; margin-top:1.5rem;">
                        <div class="shop-card-header">
                            <h3 class="shop-card-title">Connected Partner Shops</h3>
                            <span class="badge-pill status-active" style="font-size:10.5px;">19 Active Partners</span>
                        </div>
                        <div class="shop-card-body" style="display:flex; flex-direction:column; gap:12px;">
                            <div style="display:flex; align-items:center; justify-content:space-between; flex-wrap:wrap; gap:12px; padding:12px; background:var(--cream); border:1px solid var(--line); border-radius:var(--radius-sm);">
                                <div>
                                    <strong style="font-size:14px; color:var(--ink);">Kaveri Supermarket</strong>
                                    <div style="font:11.5px var(--mono); color:var(--muted);">Jayanagar &bull; 5.4 km &bull; Packaging &amp; Grocery</div>
                                </div>
                                <div style="display:flex; align-items:center; gap:8px;">
                                    <span class="badge-pill status-active" style="font-size:10px;">Connected</span>
                                    <a href="<%= ResolveUrl("~/Pages/BrowseStock.aspx?type=need") %>" class="btn-shop btn-shop-outline btn-shop-sm">View Needs</a>
                                    <button type="button" class="btn-shop btn-shop-outline btn-shop-sm" onclick="ShopSupply.showToast('Message sent to Kaveri Supermarket');">Message</button>
                                </div>
                            </div>

                            <div style="display:flex; align-items:center; justify-content:space-between; flex-wrap:wrap; gap:12px; padding:12px; background:var(--cream); border:1px solid var(--line); border-radius:var(--radius-sm);">
                                <div>
                                    <strong style="font-size:14px; color:var(--ink);">Shop B Packaging</strong>
                                    <div style="font:11.5px var(--mono); color:var(--muted);">Koramangala &bull; 1.2 km &bull; Caps &amp; Containers</div>
                                </div>
                                <div style="display:flex; align-items:center; gap:8px;">
                                    <span class="badge-pill status-active" style="font-size:10px;">Connected</span>
                                    <a href="<%= ResolveUrl("~/Pages/BrowseStock.aspx?type=need") %>" class="btn-shop btn-shop-outline btn-shop-sm">View Needs</a>
                                    <button type="button" class="btn-shop btn-shop-outline btn-shop-sm" onclick="ShopSupply.showToast('Message sent to Shop B Packaging');">Message</button>
                                </div>
                            </div>

                            <div style="display:flex; align-items:center; justify-content:space-between; flex-wrap:wrap; gap:12px; padding:12px; background:var(--cream); border:1px solid var(--line); border-radius:var(--radius-sm);">
                                <div>
                                    <strong style="font-size:14px; color:var(--ink);">Daily Brew Shop</strong>
                                    <div style="font:11.5px var(--mono); color:var(--muted);">Indiranagar &bull; 0.9 km &bull; Beverages &amp; Cafe</div>
                                </div>
                                <div style="display:flex; align-items:center; gap:8px;">
                                    <span class="badge-pill status-active" style="font-size:10px;">Connected</span>
                                    <a href="<%= ResolveUrl("~/Pages/BrowseStock.aspx?type=need") %>" class="btn-shop btn-shop-outline btn-shop-sm">View Needs</a>
                                    <button type="button" class="btn-shop btn-shop-outline btn-shop-sm" onclick="ShopSupply.showToast('Message sent to Daily Brew Shop');">Message</button>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>

                <!-- Right Sidebar: Verification Documents & Security -->
                <div class="shop-preview-column">
                    
                    <!-- Document Verification Status -->
                    <div class="shop-form-card">
                        <h3 class="shop-card-title" style="margin-bottom:14px;">&#128220; Verified Credentials</h3>
                        
                        <div style="display:flex; flex-direction:column; gap:12px;">
                            <div style="background:var(--cream); padding:10px 12px; border-radius:var(--radius-sm); display:flex; align-items:center; justify-content:space-between;">
                                <div>
                                    <strong style="font-size:13px; color:var(--ink); display:block;">GST Certificate</strong>
                                    <span style="font:11px var(--mono); color:var(--muted);">29AAAAA0000A1Z5</span>
                                </div>
                                <span class="badge-pill status-active" style="font-size:10px;">Verified</span>
                            </div>

                            <div style="background:var(--cream); padding:10px 12px; border-radius:var(--radius-sm); display:flex; align-items:center; justify-content:space-between;">
                                <div>
                                    <strong style="font-size:13px; color:var(--ink); display:block;">FSSAI Registration</strong>
                                    <span style="font:11px var(--mono); color:var(--muted);">Valid till Oct 2028</span>
                                </div>
                                <span class="badge-pill status-active" style="font-size:10px;">Verified</span>
                            </div>

                            <div style="background:var(--cream); padding:10px 12px; border-radius:var(--radius-sm); display:flex; align-items:center; justify-content:space-between;">
                                <div>
                                    <strong style="font-size:13px; color:var(--ink); display:block;">Shop Trade License</strong>
                                    <span style="font:11px var(--mono); color:var(--muted);">BBMP East Zone</span>
                                </div>
                                <span class="badge-pill status-active" style="font-size:10px;">Verified</span>
                            </div>
                        </div>

                        <p style="font-size:11.5px; color:var(--muted); margin:14px 0 0; line-height:1.45;">
                            All trade documents verified by ShopSupply Merchant Operations Bengaluru.
                        </p>
                    </div>

                    <!-- Quick Support Contact -->
                    <div class="shop-form-card" style="background:var(--ink); color:#ffffff;">
                        <h3 class="shop-card-title" style="color:#ffffff; margin-bottom:8px;">&#129309; Retailer Concierge</h3>
                        <p style="font-size:12.5px; color:#b0c2bb; line-height:1.5; margin:0 0 14px;">
                            Need assistance with bulk liquidation or dispute resolution? Your dedicated account manager is available.
                        </p>
                        <div style="font:12px var(--mono); color:#d8e5df; margin-bottom:12px;">
                            Rep: Ananya S. &bull; +91 80 4455 6677
                        </div>
                        <button type="button" class="btn-shop btn-shop-outline btn-shop-sm" style="color:#ffffff; border-color:rgba(255,255,255,0.3); width:100%;" onclick="ShopSupply.showToast('Connecting to Merchant Concierge...');">
                            Contact Support Desk
                        </button>
                    </div>

                </div>

            </div>

        </div>

    </div>

    <script>
        function toggleEditProfile() {
            var inputs = document.querySelectorAll('.shop-form-column input');
            inputs.forEach(function (inp) {
                inp.removeAttribute('readonly');
                inp.style.borderColor = 'var(--orange)';
            });
            document.getElementById('btnToggleEdit').style.display = 'none';
            document.getElementById('btnSaveProfile').style.display = 'inline-flex';
            ShopSupply.showToast('Edit mode enabled. Update any details and click Save.');
        }

        function saveProfileChanges() {
            var inputs = document.querySelectorAll('.shop-form-column input');
            inputs.forEach(function (inp) {
                inp.setAttribute('readonly', 'readonly');
                inp.style.borderColor = 'var(--line)';
            });
            document.getElementById('btnToggleEdit').style.display = 'inline-flex';
            document.getElementById('btnSaveProfile').style.display = 'none';
            ShopSupply.showToast('✓ Shop profile updated successfully!');
        }
    </script>
    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
</asp:Content>
