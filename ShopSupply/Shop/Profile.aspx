<%@ Page Title="My Profile - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="ShopSupply.Shop.Profile" %>
<%@ Register Src="~/Shop/ShopTopbar.ascx" TagPrefix="uc" TagName="ShopTopbar" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="<%= ResolveUrl("~/Content/shop.css") %>" />
</asp:Content>

<asp:Content ID="ContentEmpty" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <div class="shop-portal">
        
        <uc:ShopTopbar ID="ShopTopbar1" runat="server" ActiveTab="Profile" ActionText="&#9881; Shop Settings" ActionUrl="ShopSettings.aspx" IsActionPrimary="false" />

        <div class="shop-container">
            
            <!-- Profile Header Card -->
            <header class="shop-page-header">
                <div class="shop-page-title-group">
                    <nav class="shop-breadcrumbs" aria-label="Breadcrumb">
                        <a href="Dashboard.aspx">Dashboard</a>
                        <span class="sep">/</span>
                        <span>Shop Profile</span>
                    </nav>
                    <div style="display:flex; align-items:center; gap:12px; margin-bottom:6px; flex-wrap:wrap;">
                        <span class="badge-pill status-active">&#10003; Verified Shop Partner</span>
                        <span style="font:600 11px var(--mono); color:var(--muted);">Shop ID: #<asp:Literal ID="litShopId" runat="server" /> &bull; <asp:Literal ID="litTradeStatusHeader" runat="server" /></span>
                    </div>
                    <h1 class="shop-page-title">Shop &amp; Owner Profile</h1>
                </div>

                <div class="shop-header-actions" style="display:flex; gap:10px; align-items:center;">
                    <button type="button" id="btnToggleEdit" class="btn-shop btn-shop-primary btn-shop-sm" onclick="toggleEditProfile();">&#9998; Edit Profile Details</button>
                    <button type="button" id="btnCancelEdit" class="btn-shop btn-shop-outline btn-shop-sm" style="display:none;" onclick="cancelEditProfile();">Cancel</button>
                    <asp:Button ID="btnSaveProfile" runat="server" Text="Save Changes" CssClass="btn-shop btn-shop-success btn-shop-sm" style="display:none;" OnClick="btnSaveProfile_Click" />
                </div>
            </header>

            <asp:Panel ID="pnlMessage" runat="server" Visible="false" style="margin-bottom:1.5rem; padding:14px 18px; border-radius:var(--radius-sm); font:600 13.5px var(--body, sans-serif);">
                <asp:Literal ID="litMessage" runat="server" />
            </asp:Panel>

            <!-- Profile Overview Banner -->
            <div class="shop-card" style="margin-bottom:2rem;">
                <div class="shop-card-body" style="display:flex; align-items:center; justify-content:space-between; gap:2rem; flex-wrap:wrap;">
                    <div style="display:flex; align-items:center; gap:1.5rem;">
                        <div class="shop-avatar-badge" style="width:72px; height:72px; font-size:26px; border-radius:var(--radius-md);">
                            <asp:Literal ID="litBannerAvatar" runat="server" Mode="Encode" />
                        </div>
                        <div>
                            <h2 style="font:800 24px var(--display); color:var(--ink); margin:0 0 4px;"><asp:Literal ID="litBannerShopName" runat="server" Mode="Encode" /></h2>
                            <p style="font-size:14px; color:var(--muted); margin:0 0 6px;">
                                <strong><asp:Literal ID="litBannerOwnerName" runat="server" Mode="Encode" /></strong> (<asp:Literal ID="litBannerDesignation" runat="server" Mode="Encode" /> &bull; Primary Contact)
                            </p>
                            <div style="display:flex; gap:10px; font:11.5px var(--mono); flex-wrap:wrap;">
                                <span style="color:var(--orange-dark); font-weight:700;">&#11088; <asp:Literal ID="litBannerRating" runat="server" /> Rating (<asp:Literal ID="litBannerTrades" runat="server" />)</span>
                                <span style="color:var(--line);">&bull;</span>
                                <span style="color:var(--muted);"><asp:Literal ID="litBannerLocation" runat="server" Mode="Encode" /></span>
                            </div>
                        </div>
                    </div>

                    <div style="display:flex; gap:20px;">
                        <div style="text-align:right;">
                            <span style="font:600 10.5px var(--mono); color:var(--muted); text-transform:uppercase;">Stock Moved</span>
                            <div style="font:800 20px var(--display); color:var(--ink);"><asp:Literal ID="litStockMoved" runat="server" /></div>
                        </div>
                        <div style="text-align:right;">
                            <span style="font:600 10.5px var(--mono); color:var(--muted); text-transform:uppercase;">Reliability Score</span>
                            <div style="font:800 20px var(--display); color:var(--status-active-text);"><asp:Literal ID="litReliabilityScore" runat="server" /></div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- B2B Network Stats -->
            <div style="display:grid; grid-template-columns:repeat(4, minmax(0, 1fr)); gap:16px; margin-bottom:2rem;">
                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.15rem 1.25rem;">
                        <span style="font:600 10.5px var(--mono); color:var(--muted); text-transform:uppercase; letter-spacing:.06em;">Partner Shops</span>
                        <div style="font:800 28px var(--display); color:var(--ink); margin-top:4px;"><asp:Literal ID="litStatPartners" runat="server" /></div>
                    </div>
                </div>
                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.15rem 1.25rem;">
                        <span style="font:600 10.5px var(--mono); color:var(--muted); text-transform:uppercase; letter-spacing:.06em;">Total Requests</span>
                        <div style="font:800 28px var(--display); color:var(--orange); margin-top:4px;"><asp:Literal ID="litStatRequests" runat="server" /></div>
                    </div>
                </div>
                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.15rem 1.25rem;">
                        <span style="font:600 10.5px var(--mono); color:var(--muted); text-transform:uppercase; letter-spacing:.06em;">Stock Listings</span>
                        <div style="font:800 28px var(--display); color:var(--ink); margin-top:4px;"><asp:Literal ID="litStatListings" runat="server" /></div>
                    </div>
                </div>
                <div class="shop-card" style="box-shadow:none;">
                    <div class="shop-card-body" style="padding:1.15rem 1.25rem;">
                        <span style="font:600 10.5px var(--mono); color:var(--muted); text-transform:uppercase; letter-spacing:.06em;">Fulfillment Rate</span>
                        <div style="font:800 28px var(--display); color:var(--status-active-text); margin-top:4px;"><asp:Literal ID="litStatFulfillment" runat="server" /></div>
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
                                <label class="shop-label" for="<%= txtOwnerName.ClientID %>">Full Name</label>
                                <asp:TextBox ID="txtOwnerName" runat="server" CssClass="shop-input editable-field" MaxLength="150" />
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="<%= txtOwnerPhone.ClientID %>">Phone Number</label>
                                <asp:TextBox ID="txtOwnerPhone" runat="server" CssClass="shop-input editable-field" MaxLength="30" />
                            </div>
                        </div>

                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="<%= txtOwnerEmail.ClientID %>">Email Address (Login ID)</label>
                                <asp:TextBox ID="txtOwnerEmail" runat="server" CssClass="shop-input" TextMode="Email" MaxLength="150" ReadOnly="true" />
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="<%= txtDesignation.ClientID %>">Designation / Role</label>
                                <asp:TextBox ID="txtDesignation" runat="server" CssClass="shop-input editable-field" MaxLength="100" />
                            </div>
                        </div>
                    </div>

                    <!-- Section 2: Store & Business Details -->
                    <div class="shop-form-card">
                        <h2 class="shop-form-section-title">2. Business &amp; Entity Information</h2>
                        <p class="shop-form-section-desc">Details shown on official ShopSupply gate passes, trade invoices, and buyer search results.</p>

                        <div class="shop-form-group">
                            <label class="shop-label" for="<%= txtBusinessName.ClientID %>">Business / Store Name</label>
                            <asp:TextBox ID="txtBusinessName" runat="server" CssClass="shop-input editable-field" MaxLength="150" />
                        </div>

                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="<%= txtBusinessType.ClientID %>">Business Category</label>
                                <asp:TextBox ID="txtBusinessType" runat="server" CssClass="shop-input editable-field" MaxLength="150" />
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="<%= txtGSTIN.ClientID %>">GSTIN Number</label>
                                <asp:TextBox ID="txtGSTIN" runat="server" CssClass="shop-input editable-field" MaxLength="30" />
                            </div>
                        </div>

                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="<%= txtTradeLicense.ClientID %>">Trade License No.</label>
                                <asp:TextBox ID="txtTradeLicense" runat="server" CssClass="shop-input editable-field" MaxLength="100" />
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="<%= txtTradeStatus.ClientID %>">Exchange Status</label>
                                <asp:TextBox ID="txtTradeStatus" runat="server" CssClass="shop-input" ReadOnly="true" />
                            </div>
                        </div>
                    </div>

                    <!-- Section 3: Physical Address & Location -->
                    <div class="shop-form-card">
                        <h2 class="shop-form-section-title">3. Physical Store Address</h2>
                        <p class="shop-form-section-desc">Ensure precise postal details so nearby tempo and logistics operators arrive at the right entrance.</p>

                        <div class="shop-form-group">
                            <label class="shop-label" for="<%= txtAddress.ClientID %>">Street Address &amp; Shop Number</label>
                            <asp:TextBox ID="txtAddress" runat="server" CssClass="shop-input editable-field" MaxLength="300" />
                        </div>

                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="<%= txtCity.ClientID %>">City</label>
                                <asp:TextBox ID="txtCity" runat="server" CssClass="shop-input editable-field" MaxLength="100" />
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="<%= txtPinCode.ClientID %>">PIN Code</label>
                                <asp:TextBox ID="txtPinCode" runat="server" CssClass="shop-input editable-field" MaxLength="20" />
                            </div>
                        </div>
                    </div>

                    <!-- Section 4: Connected Partner Shops -->
                    <div class="shop-card" style="box-shadow:none; margin-top:1.5rem;">
                        <div class="shop-card-header">
                            <h3 class="shop-card-title">Connected Partner Shops</h3>
                            <span class="badge-pill status-active" style="font-size:10.5px;"><asp:Literal ID="litPartnersBadge" runat="server" /></span>
                        </div>
                        <div class="shop-card-body" style="display:flex; flex-direction:column; gap:12px;">
                            <asp:DataList ID="dlPartners" runat="server" RepeatLayout="Flow" RepeatDirection="Horizontal" CssClass="dl-contents">
                                <ItemTemplate>
                                    <div style="display:flex; align-items:center; justify-content:space-between; flex-wrap:wrap; gap:12px; padding:12px; background:var(--cream); border:1px solid var(--line); border-radius:var(--radius-sm);">
                                        <div>
                                            <strong style="font-size:14px; color:var(--ink);"><%# Server.HtmlEncode(Eval("ShopName").ToString()) %></strong>
                                            <div style="font:11.5px var(--mono); color:var(--muted);">
                                                <%# Server.HtmlEncode(Eval("City").ToString()) %> &bull; <%# Server.HtmlEncode(Eval("BusinessType").ToString()) %> &bull; &#11088; <%# Eval("Rating", "{0:0.0}") %>
                                            </div>
                                        </div>
                                        <div style="display:flex; align-items:center; gap:8px;">
                                            <span class="badge-pill status-active" style="font-size:10px;">Active Partner</span>
                                            <a href="<%= ResolveUrl("~/Pages/BrowseStock.aspx?type=need") %>" class="btn-shop btn-shop-outline btn-shop-sm">View Needs</a>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:DataList>

                            <asp:Panel ID="pnlNoPartners" runat="server" Visible="false" style="padding:18px; text-align:center; background:var(--cream); border:1px dashed var(--line); border-radius:var(--radius-sm);">
                                <span style="font:600 13px var(--mono); color:var(--muted);">No other partner shops found in the network yet.</span>
                            </asp:Panel>
                        </div>
                    </div>

                </div>

                <!-- Right Sidebar: Verification Documents & Trade Policy -->
                <div class="shop-preview-column">
                    
                    <!-- Document Verification Status -->
                    <div class="shop-form-card">
                        <h3 class="shop-card-title" style="margin-bottom:14px;">&#128220; Verified Credentials</h3>
                        
                        <div style="display:flex; flex-direction:column; gap:12px;">
                            <div style="background:var(--cream); padding:10px 12px; border-radius:var(--radius-sm); display:flex; align-items:center; justify-content:space-between; gap:8px;">
                                <div>
                                    <strong style="font-size:13px; color:var(--ink); display:block;">GST Certificate</strong>
                                    <span style="font:11px var(--mono); color:var(--muted);"><asp:Literal ID="litCredGstin" runat="server" Mode="Encode" /></span>
                                </div>
                                <asp:Label ID="lblCredGstinStatus" runat="server" CssClass="badge-pill status-pending" style="font-size:10px;" />
                            </div>

                            <div style="background:var(--cream); padding:10px 12px; border-radius:var(--radius-sm); display:flex; align-items:center; justify-content:space-between; gap:8px;">
                                <div>
                                    <strong style="font-size:13px; color:var(--ink); display:block;">Shop Trade License</strong>
                                    <span style="font:11px var(--mono); color:var(--muted);"><asp:Literal ID="litCredLicense" runat="server" Mode="Encode" /></span>
                                </div>
                                <asp:Label ID="lblCredLicenseStatus" runat="server" CssClass="badge-pill status-pending" style="font-size:10px;" />
                            </div>

                            <div style="background:var(--cream); padding:10px 12px; border-radius:var(--radius-sm); display:flex; align-items:center; justify-content:space-between; gap:8px;">
                                <div>
                                    <strong style="font-size:13px; color:var(--ink); display:block;">Exchange Availability</strong>
                                    <span style="font:11px var(--mono); color:var(--muted);"><asp:Literal ID="litCredTrade" runat="server" /></span>
                                </div>
                                <asp:Label ID="lblCredTradeStatus" runat="server" CssClass="badge-pill status-active" style="font-size:10px;" />
                            </div>
                        </div>

                        <p style="font-size:11.5px; color:var(--muted); margin:14px 0 0; line-height:1.45;">
                            Keep your GSTIN and Trade License details updated so local partner shops can verify your store before exchange.
                        </p>
                    </div>

                    <!-- Trade Rules & Quick Settings Link -->
                    <div class="shop-form-card" style="background:var(--ink); color:#ffffff;">
                        <h3 class="shop-card-title" style="color:#ffffff; margin-bottom:8px;">&#129309; Trade Policy &amp; Concierge</h3>
                        <p style="font-size:12.5px; color:#b0c2bb; line-height:1.5; margin:0 0 14px;">
                            Active exchange thresholds configured for your store account:
                        </p>
                        <div style="font:12px var(--mono); color:#d8e5df; margin-bottom:6px;">
                            Min. Exchange: <asp:Literal ID="litMinExchange" runat="server" />
                        </div>
                        <div style="font:12px var(--mono); color:#d8e5df; margin-bottom:14px;">
                            Auto-Accept Limit: <asp:Literal ID="litAutoAccept" runat="server" />
                        </div>
                        <a href="ShopSettings.aspx" class="btn-shop btn-shop-outline btn-shop-sm" style="color:#ffffff; border-color:rgba(255,255,255,0.3); width:100%; text-align:center; box-sizing:border-box;">
                            Manage Trade Settings &rarr;
                        </a>
                    </div>

                </div>

            </div>

        </div>

    </div>

    <script>
        document.querySelectorAll('.editable-field').forEach(function (inp) {
            inp.setAttribute('readonly', 'readonly');
        });

        function toggleEditProfile() {
            var inputs = document.querySelectorAll('.editable-field');
            inputs.forEach(function (inp) {
                inp.dataset.orig = inp.value;
                inp.removeAttribute('readonly');
                inp.style.borderColor = 'var(--orange)';
            });
            document.getElementById('btnToggleEdit').style.display = 'none';
            document.getElementById('btnCancelEdit').style.display = 'inline-flex';
            document.getElementById('<%= btnSaveProfile.ClientID %>').style.display = 'inline-flex';
            if (window.ShopSupply && ShopSupply.showToast) {
                ShopSupply.showToast('Edit mode enabled. Update details and click Save Changes.');
            }
        }

        function cancelEditProfile() {
            var inputs = document.querySelectorAll('.editable-field');
            inputs.forEach(function (inp) {
                if (typeof inp.dataset.orig !== 'undefined') {
                    inp.value = inp.dataset.orig;
                }
                inp.setAttribute('readonly', 'readonly');
                inp.style.borderColor = 'var(--line)';
            });
            document.getElementById('btnToggleEdit').style.display = 'inline-flex';
            document.getElementById('btnCancelEdit').style.display = 'none';
            document.getElementById('<%= btnSaveProfile.ClientID %>').style.display = 'none';
        }
    </script>
    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
</asp:Content>
