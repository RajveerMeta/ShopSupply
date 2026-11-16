<%@ Page Title="Post Stock - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="PostStock.aspx.cs" Inherits="ShopSupply.Shop.PostStock" %>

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
                    <div class="shop-avatar-badge" aria-hidden="true"><%= GetShopAvatar() %></div>
                    <div class="shop-identity-info">
                        <h2><%= GetShopName() %> <span class="badge-pill status-active" style="font-size:10px; padding:2px 8px;">Verified Supplier</span></h2>
                        <p><%= GetShopDetails() %></p>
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
                    <a href="PostStock.aspx" class="is-active">Post Stock</a>
                    <a href="MyStock.aspx">My Stock</a>
                    <a href="Requests.aspx">Requests <span class="shop-subnav-badge">4</span></a>
                    <a href="Notifications.aspx">Notifications <span class="shop-subnav-badge">3</span></a>
                    <a href="Profile.aspx">My Profile</a>
                    <a href="ShopSettings.aspx">Shop Settings</a>
                </nav>
            </div>
        </div>

        <div class="shop-container">
            
            <!-- Post Stock Header -->
            <header class="shop-page-header">
                <div class="shop-page-title-group">
                    <nav class="shop-breadcrumbs" aria-label="Breadcrumb">
                        <a href="Dashboard.aspx">Dashboard</a>
                        <span class="sep">/</span>
                        <span>Post Stock</span>
                    </nav>
                    <h1 class="shop-page-title"><asp:Literal ID="litPageTitle" runat="server" Text="List Surplus Inventory"></asp:Literal></h1>
                    <p class="shop-page-subtitle"><asp:Literal ID="litPageSubtitle" runat="server" Text="Publish items your store wants to liquidate or exchange with nearby independent shops. Fast pickup, zero wholesale delays."></asp:Literal></p>
                </div>
                
                <!-- Quick Demo Sample Fillers -->
                <div>
                    <span style="font:600 11px var(--mono); color:var(--muted); display:block; margin-bottom:4px;">Quick Demo Auto-Fill:</span>
                    <div class="quick-fill-chips">
                        <button type="button" class="quick-chip" data-sample='{"name":"Aashirvaad Sharbati Atta 10kg","category":"Grocery & Staples","brand":"ITC / Aashirvaad","qty":"40","unit":"bags","origPrice":"480","sellPrice":"410","desc":"Fresh sealed 10kg consumer packs. Surplus from corporate Diwali booking cancellation. Safe dry storage."}'>+ Atta 10kg</button>
                        <button type="button" class="quick-chip" data-sample='{"name":"Fortune Sunlite Sunflower Oil 1L","category":"Grocery & Staples","brand":"Adani Wilmar","qty":"120","unit":"packets","origPrice":"135","sellPrice":"118","desc":"Standard manufacturer cartons containing 10 pouches each. Exp 2027. Immediate pickup available."}'>+ Sunflower Oil 1L</button>
                        <button type="button" class="quick-chip" data-sample='{"name":"Dettol Soap Pack of 4 (125g each)","category":"Personal Care","brand":"Reckitt","qty":"85","unit":"packs","origPrice":"165","sellPrice":"138","desc":"Bulk original shrink-wrapped packs of 4. Sealed carton boxes."}'>+ Dettol Soap</button>
                    </div>
                </div>
            </header>

            <!-- Validation Error Alert Message -->
            <asp:Label ID="lblError" runat="server" CssClass="alert-banner" style="display:block; color:#dc2626; background:#fee2e2; border:1px solid #fca5a5; padding:10px 14px; border-radius:8px; margin-bottom:1.5rem; font-weight:600; font-size:13.5px;" Visible="false"></asp:Label>

            <!-- Form & Live Preview Layout -->
            <div class="shop-form-layout">
                
                <!-- Left Form Column -->
                <div class="shop-form-column">
                    
                    <!-- Section 1: Product Basics -->
                    <div class="shop-form-card">
                        <h2 class="shop-form-section-title">1. Product Information</h2>
                        <p class="shop-form-section-desc">Provide accurate brand and product naming to ensure nearby shop owners recognize the listing.</p>
                        
                        <div class="shop-form-group">
                            <label class="shop-label" for="txtProductName">
                                Product Name <span class="req">*</span>
                                <span class="shop-label-hint">Include pack size if relevant</span>
                            </label>
                            <asp:TextBox ID="txtProductName" runat="server" ClientIDMode="Static" CssClass="shop-input" placeholder="e.g. Aashirvaad Superior MP Sharbati Atta 10kg"></asp:TextBox>
                        </div>

                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="ddlCategory">Category <span class="req">*</span></label>
                                <asp:DropDownList ID="ddlCategory" runat="server" ClientIDMode="Static" CssClass="shop-select" style="width:100%;">
                                    <asp:ListItem Value="Grocery & Staples" Text="Grocery &amp; Staples"></asp:ListItem>
                                    <asp:ListItem Value="Beverages" Text="Beverages &amp; Drinks"></asp:ListItem>
                                    <asp:ListItem Value="Household & Cleaning" Text="Household &amp; Cleaning"></asp:ListItem>
                                    <asp:ListItem Value="Personal Care" Text="Personal Care &amp; Hygiene"></asp:ListItem>
                                    <asp:ListItem Value="Packaged Foods" Text="Packaged Foods &amp; Snacks"></asp:ListItem>
                                    <asp:ListItem Value="Dairy & Bakery" Text="Dairy &amp; Bakery"></asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="txtBrand">Brand / Manufacturer <span class="req">*</span></label>
                                <asp:TextBox ID="txtBrand" runat="server" ClientIDMode="Static" CssClass="shop-input" placeholder="e.g. ITC, Tata, Adani, Nestle"></asp:TextBox>
                            </div>
                        </div>

                        <div class="shop-form-group">
                            <label class="shop-label" for="txtDescription">Product Description &amp; Condition</label>
                            <asp:TextBox ID="txtDescription" runat="server" ClientIDMode="Static" TextMode="MultiLine" CssClass="shop-textarea" placeholder="Describe packaging condition, batch details, reason for surplus, storage conditions..."></asp:TextBox>
                        </div>
                    </div>

                    <!-- Section 2: Quantity & Pricing Details -->
                    <div class="shop-form-card">
                        <h2 class="shop-form-section-title">2. Inventory Quantity &amp; Pricing</h2>
                        <p class="shop-form-section-desc">Competitive pricing helps move surplus stock within 3-5 days across Bengaluru stores.</p>

                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="txtQuantity">Available Quantity <span class="req">*</span></label>
                                <asp:TextBox ID="txtQuantity" runat="server" ClientIDMode="Static" TextMode="Number" CssClass="shop-input" min="1" placeholder="e.g. 50"></asp:TextBox>
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="ddlUnit">Unit of Measurement <span class="req">*</span></label>
                                <asp:DropDownList ID="ddlUnit" runat="server" ClientIDMode="Static" CssClass="shop-select" style="width:100%;">
                                    <asp:ListItem Value="kg" Text="Kilograms (kg)"></asp:ListItem>
                                    <asp:ListItem Value="pieces" Text="Pieces / Units"></asp:ListItem>
                                    <asp:ListItem Value="boxes" Text="Boxes"></asp:ListItem>
                                    <asp:ListItem Value="cartons" Text="Cartons / Cases"></asp:ListItem>
                                    <asp:ListItem Value="litres" Text="Litres (L)"></asp:ListItem>
                                    <asp:ListItem Value="packets" Text="Packets"></asp:ListItem>
                                    <asp:ListItem Value="bags" Text="Bags"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>

                        <div class="shop-form-grid-3">
                            <div class="shop-form-group">
                                <label class="shop-label" for="txtOriginalPrice">
                                    Original MRP (&#8377;)
                                    <span class="shop-label-hint">Per unit</span>
                                </label>
                                <asp:TextBox ID="txtOriginalPrice" runat="server" ClientIDMode="Static" TextMode="Number" step="0.01" CssClass="shop-input" min="0" placeholder="e.g. 480"></asp:TextBox>
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="txtSellingPrice">
                                    Selling Price (&#8377;) <span class="req">*</span>
                                    <span id="discountBadge" class="price-discount-tag" style="display:none; font-size:10px;">0% OFF</span>
                                </label>
                                <asp:TextBox ID="txtSellingPrice" runat="server" ClientIDMode="Static" TextMode="Number" step="0.01" CssClass="shop-input" min="0" placeholder="e.g. 410"></asp:TextBox>
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="txtMOQ">Min. Order (MOQ) <span class="req">*</span></label>
                                <asp:TextBox ID="txtMOQ" runat="server" ClientIDMode="Static" TextMode="Number" CssClass="shop-input" min="1" Text="5"></asp:TextBox>
                            </div>
                        </div>

                        <div class="shop-form-grid-2">
                            <div class="shop-form-group">
                                <label class="shop-label" for="txtExpiryDate">Expiry / Best Before Date <span class="shop-label-hint">(Optional)</span></label>
                                <asp:TextBox ID="txtExpiryDate" runat="server" ClientIDMode="Static" TextMode="Date" CssClass="shop-input"></asp:TextBox>
                            </div>

                            <div class="shop-form-group">
                                <label class="shop-label" for="txtBatchNumber">Batch / Lot Number</label>
                                <asp:TextBox ID="txtBatchNumber" runat="server" ClientIDMode="Static" CssClass="shop-input" placeholder="e.g. BATCH-2026-991"></asp:TextBox>
                            </div>
                        </div>
                    </div>

                    <!-- Section 3: Logistics & Pickup -->
                    <div class="shop-form-card">
                        <h2 class="shop-form-section-title">3. Logistics &amp; Handover Location</h2>
                        <p class="shop-form-section-desc">Specify where buyer stores can send their tempo or pickup staff to collect the goods.</p>

                        <div class="shop-form-group">
                            <label class="shop-label" for="txtPickupLocation">Pickup Address <span class="req">*</span></label>
                            <asp:TextBox ID="txtPickupLocation" runat="server" ClientIDMode="Static" CssClass="shop-input" placeholder="e.g. Store Loading Bay, Indiranagar, Bengaluru"></asp:TextBox>
                        </div>

                        <div class="shop-form-group">
                            <label class="shop-label" for="txtAdditionalNotes">Pickup Instructions &amp; Timings</label>
                            <asp:TextBox ID="txtAdditionalNotes" runat="server" ClientIDMode="Static" TextMode="MultiLine" CssClass="shop-textarea" style="min-height:75px;" placeholder="e.g. Rear loading dock access available. Ideal pickup time between 10 AM and 6 PM. Helper available for loading."></asp:TextBox>
                        </div>
                    </div>

                    <!-- Form Action Buttons -->
                    <div style="display:flex; align-items:center; justify-content:space-between; gap:12px; margin-top:1.5rem;">
                        <a href="PostStock.aspx" id="btnClearForm" class="btn-shop btn-shop-outline" onclick="return confirm('Clear all fields?');">Clear Form</a>
                        <div style="display:flex; gap:12px;">
                            <button type="button" id="btnPreviewModal" class="btn-shop btn-shop-outline" onclick="ShopSupply.openModal('previewModal')">&#128065; Preview Listing</button>
                            <asp:Button ID="btnSubmit" runat="server" ClientIDMode="Static" CssClass="btn-shop btn-shop-primary" Text="Publish Stock Listing &rarr;" OnClick="btnSubmit_Click" />
                        </div>
                    </div>

                </div>

                <!-- Right Sticky Preview Column -->
                <div class="shop-preview-column" style="position:sticky; top:20px;">
                    
                    <!-- Media Upload Box -->
                    <div class="shop-form-card">
                        <h3 class="shop-card-title" style="margin-bottom:12px;">Product Photo / Media</h3>
                        
                        <div class="shop-dropzone" onclick="document.getElementById('fileProductImage').click();">
                            <div class="shop-dropzone-icon">&#128247;</div>
                            <div class="shop-dropzone-text">
                                <strong>Click to upload product image</strong>
                                <span>PNG, JPG or WebP up to 5MB</span>
                            </div>
                            <asp:FileUpload ID="fileProductImage" runat="server" ClientIDMode="Static" accept="image/*" style="display:none;" />
                        </div>

                        <div id="imagePreviewBox" class="shop-preview-box">
                            <img id="imagePreviewTarget" src="" alt="Product preview" />
                            <button type="button" class="shop-preview-remove" onclick="document.getElementById('imagePreviewBox').style.display='none'; document.getElementById('fileProductImage').value='';">&times;</button>
                        </div>
                    </div>

                    <!-- Live Card Preview -->
                    <div class="shop-form-card">
                        <div style="display:flex; align-items:center; justify-content:space-between; margin-bottom:12px;">
                            <h3 class="shop-card-title">Live Marketplace Preview</h3>
                            <span class="badge-pill status-active" style="font-size:10px;">Buyer View</span>
                        </div>
                        
                        <div class="shop-stock-card" style="box-shadow:none; border:1px solid var(--line);">
                            <div class="shop-stock-card-media" style="height:140px;">
                                <img id="previewCardImg" src="<%= ResolveUrl("~/logo-clean.png") %>" alt="Stock item" style="max-height:80px; object-fit:contain; opacity:0.65;" />
                                <span class="shop-stock-card-tag">NEW LISTING</span>
                                <span class="badge-pill status-active shop-stock-card-status"><span class="badge-dot"></span> Available</span>
                            </div>
                            <div class="shop-stock-card-body">
                                <span id="previewCardCategory" class="shop-stock-card-category">Grocery &amp; Staples</span>
                                <h4 id="previewCardName" class="shop-stock-card-title">New Stock Product Name</h4>
                                <div class="shop-stock-card-meta">
                                    <span id="previewCardQty">Available Quantity</span>
                                    <span>Indiranagar</span>
                                </div>
                                <div class="shop-stock-card-footer">
                                    <div class="table-price">
                                        <strong id="previewCardPrice">&#8377;--</strong>
                                        <del id="previewCardOriginal" style="display:none;">&#8377;--</del>
                                    </div>
                                    <span class="btn-shop btn-shop-outline btn-shop-sm" style="pointer-events:none;">Request &rarr;</span>
                                </div>
                            </div>
                        </div>

                        <p style="font-size:11.5px; color:var(--muted); margin:12px 0 0; text-align:center;">
                            This preview card reflects how retailers searching nearby will see your inventory.
                        </p>
                    </div>

                </div>

            </div>

        </div>

    </div>

    <!-- Preview Modal -->
    <div id="previewModal" class="shop-modal-backdrop">
        <div class="shop-modal-card">
            <div class="shop-modal-header">
                <h3>Listing Preview Confirmation</h3>
                <button type="button" class="shop-modal-close" onclick="ShopSupply.closeModal('previewModal')">&times;</button>
            </div>
            <div class="shop-modal-body">
                <p>Verify your trade terms before publishing to the ShopSupply retailer exchange:</p>
                <div style="background:var(--cream); padding:1rem; border-radius:var(--radius-sm); margin-bottom:1rem;">
                    <div style="font:700 15px var(--display); color:var(--ink); margin-bottom:4px;" id="modalPreviewTitle">Aashirvaad Sharbati Atta 10kg</div>
                    <div style="font:12px var(--mono); color:var(--muted); margin-bottom:8px;">Offered by <%= GetShopName() %></div>
                    <div style="display:flex; justify-content:space-between; font:600 13px var(--mono); border-top:1px dashed var(--line); padding-top:8px;">
                        <span>Exchange Price: &#8377;<span id="modalPreviewPrice">--</span></span>
                        <span style="color:var(--status-active-text);">In Stock: <span id="modalPreviewQty">--</span></span>
                    </div>
                </div>
                <p style="font-size:12.5px; color:var(--muted);">Once published, nearby verified shops can send you trade proposals or request immediate pickup.</p>
            </div>
            <div class="shop-modal-footer">
                <button type="button" class="btn-shop btn-shop-outline" onclick="ShopSupply.closeModal('previewModal')">Back to Edit</button>
                <button type="button" class="btn-shop btn-shop-primary" onclick="ShopSupply.closeModal('previewModal'); document.getElementById('btnSubmit').click();">Confirm &amp; Publish</button>
            </div>
        </div>
    </div>

    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
</asp:Content>
