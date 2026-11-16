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
                        <span class="eyebrow-line"></span>SMARTER SUPPLY. BETTER CHOICES.
                    </p>
                    <h1 id="hero-title">Built for Better<br />
                        <em>Supply Decisions.</em></h1>
                    <p class="hero-intro">
                        Discover quality products and reliable suppliers through a simple, professional supply platform trusted by businesses worldwide.
                    </p>
                    <div class="hero-actions">
                        <a class="button button-primary" href="Pages/BrowseStock.aspx">Explore Products <span aria-hidden="true">→</span></a>
                        <a class="text-link" href="#explore">Discover ShopSupply <span aria-hidden="true">→</span></a>
                    </div>
                    <div class="hero-note">
                        <span class="check-mark" aria-hidden="true">✓</span> Built for businesses that value quality and reliability.
                    </div>
                </div>

                <div class="hero-visual" aria-label="Professional supply platform visualization">
                    <div class="visual-label label-top">
                        FEATURED PRODUCTS <span>+</span>
                    </div>
                    <div class="visual-card visual-card-main">
                        <div class="card-topline">
                            <span class="status-pill"><i></i>Active Listings</span><span class="mono">2,480 Products</span>
                        </div>
                        <div class="route route-one">
                            <div class="shop-avatar avatar-orange">E</div>
                            <div class="route-copy">
                                <strong>Electronics & Tech</strong><span>Premium sourcing available</span>
                            </div>
                            <span class="route-arrow">→</span>
                        </div>
                        <div class="route-line">
                            <span></span><span></span><span></span>
                        </div>
                        <div class="route route-two">
                            <div class="shop-avatar avatar-cream">B</div>
                            <div class="route-copy">
                                <strong>Business Solutions</strong><span>Trusted suppliers ready</span>
                            </div>
                            <span class="route-check">✓</span>
                        </div>
                        <div class="match-footer">
                            <span>500+ Verified Suppliers</span><span class="match-time">Ready to connect</span>
                        </div>
                    </div>
                    <div class="visual-card visual-card-float">
                        <span class="float-icon">★</span><span><strong>Quality products,<br />
                            trusted sources.</strong></span>
                    </div>
                    <div class="visual-orbit orbit-one"></div>
                    <div class="visual-orbit orbit-two"></div>
                    <div class="visual-corner corner-one"></div>
                    <div class="visual-corner corner-two"></div>
                </div>
            </div>
            <div class="hero-bottomline">
                <span>Quality Assured</span><span class="bottom-line"></span><span>Professional Service</span><span class="bottom-line"></span><span>Reliable Supply</span>
            </div>
        </section>

        <!-- TRUST & VALUE STRIP -->
        <section class="network-strip" id="benefits">
            <div class="network-inner">
                <p>
                    One Platform.<br />
                    <strong>Many ways to source better.</strong>
                </p>
                <div class="network-stats">
                    <div><strong>2,480+</strong><span>Products Available</span></div>
                    <div><strong>500+</strong><span>Verified Suppliers</span></div>
                    <div><strong>98%</strong><span>Customer Satisfaction</span></div>
                </div>
            </div>
        </section>

        <!-- EXPLORE SHOPSUPPLY -->
        <section class="how-section" id="explore">
            <div class="section-heading">
                <p class="eyebrow">
                    <span class="eyebrow-line"></span>Explore ShopSupply
                </p>
                <h2>Quality Products,<br />
                    <em>Reliable Sources.</em></h2>
            </div>
            <div class="steps">
                <article>
                    <span class="step-number">01</span>
                    <h3>Browse Categories</h3>
                    <p>
                        Explore products across electronics, business supplies, industrial equipment, and more. Filter by category, price, and supplier rating.
                    </p>
                </article>
                <article>
                    <span class="step-number">02</span>
                    <h3>Compare Suppliers</h3>
                    <p>
                        View detailed supplier profiles, ratings, and certifications. Make informed decisions based on verified reviews and performance metrics.
                    </p>
                </article>
                <article>
                    <span class="step-number">03</span>
                    <h3>Source with Confidence</h3>
                    <p>
                        Connect directly with trusted suppliers, request quotes, and streamline your procurement process on one professional platform.
                    </p>
                </article>
            </div>
        </section>

        <!-- FEATURED PRODUCTS -->
        <section class="marketplace-section" id="marketplace" aria-labelledby="marketplace-title">
            <div class="marketplace-heading">
                <div>
                    <p class="eyebrow">
                        <span class="eyebrow-line"></span>Featured Products
                    </p>
                    <h2 id="marketplace-title">Premium Quality<br />
                        <em>Product Selection.</em>
                    </h2>
                </div>
                <a class="text-link" href="Pages/BrowseStock.aspx">View All Products <span aria-hidden="true">→</span></a>
            </div>
            <div class="marketplace-toolbar" aria-label="Product categories">
                <button class="filter-chip is-active" type="button">All Products</button>
                <button class="filter-chip" type="button">Electronics</button>
                <button class="filter-chip" type="button">Office & Business</button>
                <button class="filter-chip" type="button">Industrial</button>
                <span class="toolbar-location">Sourced from <strong>verified suppliers</strong>
                    <span aria-hidden="true">↓</span></span>
            </div>
            <div class="stock-grid">
                <article class="stock-card stock-card-featured">
                    <div class="stock-card-top">
                        <span class="stock-category">Electronics</span><span class="stock-distance">Premium</span>
                    </div>
                    <div class="stock-illustration illustration-milk" aria-hidden="true">
                        <span>TECH<br />
                            SOLUTIONS</span><i></i>
                    </div>
                    <div class="stock-info">
                        <div>
                            <h3>Industrial Sensors</h3>
                            <p>Featured Supplier</p>
                        </div>
                        <strong>$249/Unit</strong>
                    </div>
                    <div class="stock-footer">
                        <span>In Stock</span><a href="Pages/BrowseStock.aspx" aria-label="View industrial sensors">View <span aria-hidden="true">→</span></a>
                    </div>
                </article>
                <article class="stock-card">
                    <div class="stock-card-top">
                        <span class="stock-category">Office & Business</span><span class="stock-distance">Popular</span>
                    </div>
                    <div class="stock-illustration illustration-pasta" aria-hidden="true">
                        <span>OFFICE<br />
                            SUPPLIES</span><i></i>
                    </div>
                    <div class="stock-info">
                        <div>
                            <h3>Bulk Stationery Kit</h3>
                            <p>Professional Grade</p>
                        </div>
                        <strong>$89/Box</strong>
                    </div>
                    <div class="stock-footer">
                        <span>Available</span><a href="Pages/BrowseStock.aspx" aria-label="View stationery kit">View <span aria-hidden="true">→</span></a>
                    </div>
                </article>
                <article class="stock-card">
                    <div class="stock-card-top">
                        <span class="stock-category">Industrial</span><span class="stock-distance">Certified</span>
                    </div>
                    <div class="stock-illustration illustration-soap" aria-hidden="true">
                        <span>SAFETY<br />
                            EQUIPMENT</span><i></i>
                    </div>
                    <div class="stock-info">
                        <div>
                            <h3>Protective Gear Set</h3>
                            <p>ISO Certified</p>
                        </div>
                        <strong>$156/Set</strong>
                    </div>
                    <div class="stock-footer">
                        <span>In Stock</span><a href="Pages/BrowseStock.aspx" aria-label="View safety equipment">View <span aria-hidden="true">→</span></a>
                    </div>
                </article>
            </div>
        </section>

        <!-- WHY SHOPSUPPLY -->
        <section class="shop-sides" id="for-shops" aria-labelledby="shop-sides-title">
            <div class="shop-sides-heading">
                <p class="eyebrow">
                    <span class="eyebrow-line"></span>Why ShopSupply
                </p>
                <h2 id="shop-sides-title">Your Complete<br />
                    <em>Sourcing Solution.</em>
                </h2>
            </div>
            <div class="shop-sides-grid">
                <article class="side-panel side-panel-need">
                    <span class="panel-number">01 / FIND PRODUCTS</span>
                    <div class="panel-icon panel-icon-search" aria-hidden="true">
                        🔍
                    </div>
                    <h3>Discover Quality<br />
                        <em>Products.</em></h3>
                    <p>
                        Browse through 2,480+ verified products from trusted suppliers. Advanced filtering and comparison tools help you find exactly what you need.
                    </p>
                    <a class="panel-link" href="Pages/BrowseStock.aspx">Start Browsing <span aria-hidden="true">→</span></a>
                </article>
                <article class="side-panel side-panel-share">
                    <span class="panel-number">02 / CONNECT & SOURCE</span>
                    <div class="panel-icon panel-icon-share" aria-hidden="true">
                        ↔
                    </div>
                    <h3>Connect Directly<br />
                        <em>with Suppliers.</em></h3>
                    <p>
                        Reach out to verified suppliers, request quotes, negotiate terms, and streamline your procurement. Professional communication tools built in.
                    </p>
                    <a class="panel-link" href="Pages/BrowseStock.aspx">Explore Suppliers <span aria-hidden="true">→</span></a>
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
                        <div class="stat-number">2,480+</div>
                        <div class="stat-label">Products</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-number">500+</div>
                        <div class="stat-label">Suppliers</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-number">50+</div>
                        <div class="stat-label">Categories</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-number">24/7</div>
                        <div class="stat-label">Support</div>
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


