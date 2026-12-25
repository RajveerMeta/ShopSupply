<%@ Page Title="ShopSupply - Professional Supply Platform" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="ShopSupply.Template.Home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="ContentPlaceHolder2">
    <main id="top">
        <!-- HERO SECTION -->
        <section class="hero" aria-labelledby="hero-title">
            <div class="hero-grid">
                <div class="hero-copy">
                    <p class="eyebrow">
                        <span class="eyebrow-line"></span>LOCAL SHOP-TO-SHOP SUPPLY
                    </p>
                    <h1 id="hero-title">Keep Every<br />
                        <em>Shelf Stocked.</em></h1>
                    <p class="hero-intro">
                        Running low with only 5 caps left? Post a Need Request for 15, and let a nearby shopkeeper with surplus stock accept and fulfill it in minutes.
                    </p>
                    <div class="hero-actions">
                        <a class="button button-primary" href="<%= ResolveUrl("~/Shop/PostStock.aspx?mode=need") %>">Post Need Request <span aria-hidden="true">&#8594;</span></a>
                        <a class="text-link" href="<%= ResolveUrl("~/Pages/BrowseStock.aspx") %>">Browse Need &amp; Surplus <span aria-hidden="true">&#8594;</span></a>
                    </div>
                    <div class="hero-note">
                        <span class="check-mark" aria-hidden="true">&#10003;</span> Built for local shopkeepers who can&rsquo;t wait on wholesale delays.
                    </div>
                </div>

                <div class="hero-visual" aria-label="Live shop-to-shop stock match example">
                    <div class="visual-label label-top">
                        LIVE NEED MATCH <span>+</span>
                    </div>
                    <div class="visual-card visual-card-main">
                        <div class="card-topline">
                            <span class="status-pill"><i></i><asp:Literal ID="litHeroTag" runat="server" Mode="Encode" /></span><span class="mono"><asp:Literal ID="litHeroQtyCat" runat="server" Mode="Encode" /></span>
                        </div>
                        <div class="route route-one">
                            <div class="shop-avatar avatar-orange"><asp:Literal ID="litHeroReqAvatar" runat="server" Mode="Encode" /></div>
                            <div class="route-copy">
                                <strong><asp:Literal ID="litHeroReqShop" runat="server" Mode="Encode" /></strong><span><asp:Literal ID="litHeroReqMeta" runat="server" Mode="Encode" /></span>
                            </div>
                            <span class="route-arrow">&#8594;</span>
                        </div>
                        <div class="route-line">
                            <span></span><span></span><span></span>
                        </div>
                        <div class="route route-two">
                            <div class="shop-avatar avatar-cream"><asp:Literal ID="litHeroSupAvatar" runat="server" Mode="Encode" /></div>
                            <div class="route-copy">
                                <strong><asp:Literal ID="litHeroSupShop" runat="server" Mode="Encode" /></strong><span><asp:Literal ID="litHeroSupMeta" runat="server" Mode="Encode" /></span>
                            </div>
                            <span class="route-check">&#10003;</span>
                        </div>
                        <div class="match-footer">
                            <span><asp:Literal ID="litHeroFooterLeft" runat="server" Mode="Encode" /></span><span class="match-time"><asp:Literal ID="litHeroFooterRight" runat="server" Mode="Encode" /></span>
                        </div>
                    </div>
                    <div class="visual-card visual-card-float">
                        <span class="float-icon">&#9733;</span><span><strong><asp:Literal ID="litHeroFloatTitle" runat="server" Mode="Encode" /><br />
                            <asp:Literal ID="litHeroFloatSub" runat="server" Mode="Encode" /></strong></span>
                    </div>
                    <div class="visual-orbit orbit-one"></div>
                    <div class="visual-orbit orbit-two"></div>
                    <div class="visual-corner corner-one"></div>
                    <div class="visual-corner corner-two"></div>
                </div>
            </div>
            <div class="hero-bottomline">
                <span>Post Urgent Needs</span><span class="bottom-line"></span><span>Move Surplus Stock</span><span class="bottom-line"></span><span>Same-Day Fulfillment</span>
            </div>
        </section>

        <!-- TRUST & VALUE STRIP -->
        <section class="network-strip" id="benefits">
            <div class="network-inner">
                <p>
                    One Local Network.<br />
                    <strong>Zero wasted stock, zero missed sales.</strong>
                </p>
                <div class="network-stats">
                    <div><strong><asp:Literal ID="litTopListings" runat="server" /></strong><span>Active Listings</span></div>
                    <div><strong><asp:Literal ID="litTopShops" runat="server" /></strong><span>Local Shops</span></div>
                    <div><strong><asp:Literal ID="litTopFulfilled" runat="server" /></strong><span>Needs Fulfilled</span></div>
                </div>
            </div>
        </section>

        <!-- HOW IT WORKS -->
        <section class="how-section" id="explore">
            <div class="section-heading">
                <p class="eyebrow">
                    <span class="eyebrow-line"></span>How It Works
                </p>
                <h2>From Low Shelf<br />
                    <em>to Fulfilled.</em></h2>
            </div>
            <div class="steps">
                <article>
                    <span class="step-number">01</span>
                    <h3>01 Connect</h3>
                    <p>
                        Join verified nearby shopkeepers on ShopSupply. See real-time urgent Need Requests and available surplus inventory in your local area.
                    </p>
                </article>
                <article>
                    <span class="step-number">02</span>
                    <h3>02 Post Need or Surplus</h3>
                    <p>
                        Down to 5 caps? Post a Need Request for 15 caps in seconds. Holding extra cartons or packaging? List your surplus for neighboring shops.
                    </p>
                </article>
                <article>
                    <span class="step-number">03</span>
                    <h3>03 Accept &amp; Fulfill</h3>
                    <p>
                        A shopkeeper with surplus accepts your Need Request directly, coordinates quick pickup or drop-off, and keeps both businesses moving.
                    </p>
                </article>
            </div>
        </section>

        <!-- FEATURED PRODUCTS -->
        <section class="marketplace-section" id="marketplace" aria-labelledby="marketplace-title">
            <div class="marketplace-heading">
                <div>
                    <p class="eyebrow">
                        <span class="eyebrow-line"></span>Live Exchange
                    </p>
                    <h2 id="marketplace-title">Needs &amp; Surplus<br />
                        <em>Across Local Shops.</em>
                    </h2>
                </div>
                <a class="text-link" href="<%= ResolveUrl("~/Pages/BrowseStock.aspx") %>">Browse All Stock <span aria-hidden="true">&#8594;</span></a>
            </div>
            <div class="marketplace-toolbar" aria-label="Product categories">
                <a class="filter-chip is-active" href="<%= ResolveUrl("~/Pages/BrowseStock.aspx") %>">All</a>
                <a class="filter-chip" href="<%= ResolveUrl("~/Pages/BrowseStock.aspx?type=need") %>">Urgent Needs</a>
                <a class="filter-chip" href="<%= ResolveUrl("~/Pages/BrowseStock.aspx?type=surplus") %>">Surplus Available</a>
                <asp:DataList ID="dlCategories" runat="server" RepeatLayout="Flow" RepeatDirection="Horizontal" CssClass="dl-contents">
                    <ItemTemplate>
                        <a class="filter-chip" href='<%# ResolveUrl("~/Pages/BrowseStock.aspx?category=" + Server.UrlEncode(Eval("Category").ToString().ToLower())) %>'><%# Eval("Category") %></a>
                    </ItemTemplate>
                </asp:DataList>
                <span class="toolbar-location">Matched across <strong>nearby shops</strong>
                    <span aria-hidden="true">&#8595;</span></span>
            </div>
            <div class="stock-grid">
                <asp:DataList ID="dlFeatured" runat="server" RepeatLayout="Flow" RepeatDirection="Horizontal" CssClass="dl-contents">
                    <ItemTemplate>
                        <article class='<%# Container.ItemIndex == 0 ? "stock-card stock-card-featured" : "stock-card" %>'>
                            <div class="stock-card-top">
                                <span class="stock-category"><%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? "Urgent Need" : "Surplus" %> &bull; <%# Eval("Category") %></span>
                                <span class="stock-distance"><%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? "Low Stock" : "Ready now" %></span>
                            </div>
                            <div class="stock-illustration" data-type='<%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? "need" : "surplus" %>' data-category='<%# Eval("Category").ToString().ToLower() %>' aria-hidden="true">
                                <span><%# Eval("ProductName").ToString().ToUpper() %></span><i></i>
                            </div>
                            <div class="stock-info">
                                <div>
                                    <h3><%# Eval("ProductName") %></h3>
                                    <p><%# Eval("ShopName") %> &bull; <%# Eval("City") %></p>
                                </div>
                                <strong><%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? ("Needs " + Eval("Quantity") + " " + Eval("Unit")) : (Eval("Quantity") + " " + Eval("Unit")) %></strong>
                            </div>
                            <div class="stock-footer">
                                <span><%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? "NEEDED" : "SURPLUS" %></span>
                                <a href='<%# ResolveUrl("~/Shop/StockDetails.aspx?id=" + Eval("Id")) %>'>
                                    <%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? "Accept &amp; Supply" : "Request Stock" %> <span aria-hidden="true">&#8594;</span>
                                </a>
                            </div>
                        </article>
                    </ItemTemplate>
                </asp:DataList>
            </div>
        </section>

        <!-- TWO-SIDED FLOW -->
        <section class="shop-sides" id="for-shops" aria-labelledby="shop-sides-title">
            <div class="shop-sides-heading">
                <p class="eyebrow">
                    <span class="eyebrow-line"></span>Two-Sided Exchange
                </p>
                <h2 id="shop-sides-title">Built for Both Sides<br />
                    <em>of the Counter.</em>
                </h2>
            </div>
            <div class="shop-sides-grid">
                <article class="side-panel side-panel-need">
                    <span class="panel-number">01 / RUNNING LOW?</span>
                    <div class="panel-icon panel-icon-search" aria-hidden="true">
                        &#8981;
                    </div>
                    <h3>Running low<br />
                        <em>on stock?</em></h3>
                    <p>
                        Down to your last 5 caps or out of a fast-moving item? Post a Need Request with the exact quantity you need and get matched with a nearby shop.
                    </p>
                    <a class="panel-link" href="<%= ResolveUrl("~/Shop/PostStock.aspx?mode=need") %>">Post Need Request <span aria-hidden="true">&#8594;</span></a>
                </article>
                <article class="side-panel side-panel-share">
                    <span class="panel-number">02 / HAVE SURPLUS?</span>
                    <div class="panel-icon panel-icon-share" aria-hidden="true">
                        &#8594;
                    </div>
                    <h3>Have surplus<br />
                        <em>stock?</em></h3>
                    <p>
                        Holding extra caps, cartons, or seasonal goods? Browse open Need Requests from local shopkeepers, accept an order, and fulfill it directly.
                    </p>
                    <a class="panel-link" href="<%= ResolveUrl("~/Pages/BrowseStock.aspx?type=need") %>">Accept &amp; Fulfill Needs <span aria-hidden="true">&#8594;</span></a>
                </article>
            </div>
        </section>

        <!-- LARGE CTA SECTION -->
        <section class="closing-cta" id="get-started" aria-labelledby="closing-title">
            <div class="closing-cta-copy">
                <p class="eyebrow">
                    <span class="eyebrow-line"></span>Professional Sourcing
                </p>
                <h2 id="closing-title">Start Sourcing<br />
                    <em>Today.</em>
                </h2>
            </div>
            <div class="closing-cta-action">
                <p>
                    Join hundreds of businesses already using ShopSupply to source quality products from reliable suppliers.
                </p>
                <a class="button button-light" href="Pages/BrowseStock.aspx">Explore Products <span aria-hidden="true">→</span></a>
                <span class="cta-note">Free to browse · Professional platform</span>
            </div>
        </section>

        <!-- PLATFORM STATISTICS -->
        <section class="statistics-section" aria-labelledby="stats-title">
            <div class="stats-container">
                <h2 id="stats-title">By The Numbers</h2>
                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-number"><asp:Literal ID="litStatProducts" runat="server" /></div>
                        <div class="stat-label">Active Listings</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-number"><asp:Literal ID="litStatSuppliers" runat="server" /></div>
                        <div class="stat-label">Registered Shops</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-number"><asp:Literal ID="litStatCategories" runat="server" /></div>
                        <div class="stat-label">Categories</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-number"><asp:Literal ID="litStatExchanges" runat="server" /></div>
                        <div class="stat-label">Trade Requests</div>
                    </div>
                </div>
            </div>
        </section>

        <!-- FINAL CTA -->
        <section class="final-cta">
            <div class="final-cta-container">
                <h2>Ready to Source Better?</h2>
                <p>Discover quality products and find reliable suppliers on ShopSupply.</p>
                <a class="button button-primary" href="Pages/BrowseStock.aspx">Browse Products <span aria-hidden="true">→</span></a>
            </div>
        </section>
    </main>
</asp:Content>
<asp:Content ID="Content3" runat="server" contentplaceholderid="ContentPlaceHolder1">
</asp:Content>


