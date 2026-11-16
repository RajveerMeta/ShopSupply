<%@ Page Title="How It Works - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="HowItWorks.aspx.cs" Inherits="ShopSupply.Pages.HowItWorks" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Scoped Refined CSS for How It Works page */
        .how-it-works-page {
            background-color: var(--paper, #ffffff);
            color: var(--ink, #102622);
            font-family: var(--body, 'DM Sans', sans-serif);
        }

        .how-it-works-page .how-container {
            max-width: 1280px;
            margin: 0 auto;
            width: 100%;
            padding: 0 2rem;
            box-sizing: border-box;
        }

        /* 1. Hero Section */
        .how-it-works-page .how-hero {
            padding: 5.5rem 0 4.5rem;
            text-align: center;
            max-width: 820px;
            margin: 0 auto;
        }

        .how-it-works-page .how-eyebrow {
            font: 600 11px var(--mono, 'DM Mono', monospace);
            text-transform: uppercase;
            letter-spacing: .12em;
            color: var(--orange, #ff5b2b);
            margin-bottom: 1rem;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .how-it-works-page .how-eyebrow::before {
            content: '';
            width: 18px;
            height: 1px;
            background: var(--orange, #ff5b2b);
        }

        .how-it-works-page .how-hero-title {
            font: 800 52px/1.15 var(--display, Manrope, sans-serif);
            letter-spacing: -.04em;
            color: var(--ink, #102622);
            margin: 0 0 1.25rem;
        }

        .how-it-works-page .how-hero-subtitle {
            font-size: 17px;
            color: var(--muted, #71807a);
            line-height: 1.65;
            margin-bottom: 2.5rem;
            max-width: 660px;
            margin-left: auto;
            margin-right: auto;
        }

        .how-it-works-page .how-hero-actions {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 1.5rem;
        }

        .how-it-works-page .btn-primary-action {
            height: 48px;
            padding: 0 1.75rem;
            font: 700 12.5px var(--display, Manrope, sans-serif);
            letter-spacing: .06em;
            text-transform: uppercase;
            background-color: var(--ink, #102622);
            color: #ffffff;
            border: none;
            border-radius: 6px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            transition: all 0.2s ease;
        }

        .how-it-works-page .btn-primary-action:hover {
            background-color: var(--orange, #ff5b2b);
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(255, 91, 43, 0.25);
            color: #ffffff;
        }

        .how-it-works-page .btn-secondary-action {
            font: 700 13px var(--display, Manrope, sans-serif);
            letter-spacing: .05em;
            text-transform: uppercase;
            color: var(--ink, #102622);
            text-decoration: none;
            border-bottom: 1px solid var(--ink, #102622);
            padding-bottom: 2px;
            transition: all 0.2s ease;
        }

        .how-it-works-page .btn-secondary-action:hover {
            color: var(--orange, #ff5b2b);
            border-color: var(--orange, #ff5b2b);
        }

        /* 2. Intro Section */
        .how-it-works-page .how-intro {
            padding: 4.5rem 0;
            border-top: 1px solid var(--line, #d6ded7);
            background: var(--cream, #f6f3ec);
            text-align: center;
        }

        .how-it-works-page .how-intro-inner {
            max-width: 720px;
            margin: 0 auto;
        }

        .how-it-works-page .how-intro-title {
            font: 800 32px var(--display, Manrope, sans-serif);
            color: var(--ink, #102622);
            margin: 0 0 1rem;
            letter-spacing: -.03em;
        }

        .how-it-works-page .how-intro-text {
            font-size: 16px;
            line-height: 1.65;
            color: var(--ink-soft, #31504a);
            margin: 0;
        }

        /* 3. Steps Section */
        .how-it-works-page .how-steps {
            padding: 5.5rem 0 6rem;
            background-color: #ffffff;
        }

        .how-it-works-page .step-list {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 1.75rem;
        }

        .how-it-works-page .step-item {
            background: var(--cream, #f6f3ec);
            border: 1px solid var(--line, #d6ded7);
            border-radius: 12px;
            padding: 2.25rem 1.75rem;
            box-shadow: 0 4px 16px rgba(16, 38, 34, 0.03);
            display: flex;
            flex-direction: column;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .how-it-works-page .step-item:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 28px rgba(16, 38, 34, 0.08);
            border-color: var(--line-dark, #b8c4ba);
        }

        .how-it-works-page .step-number {
            font: 700 12px var(--mono, 'DM Mono', monospace);
            color: var(--orange, #ff5b2b);
            background: rgba(255, 91, 43, 0.1);
            padding: 4px 10px;
            border-radius: 4px;
            width: max-content;
            margin-bottom: 1.25rem;
            display: block;
        }

        .how-it-works-page .step-title {
            font: 800 20px/1.3 var(--display, Manrope, sans-serif);
            color: var(--ink, #102622);
            margin: 0 0 0.75rem;
            letter-spacing: -.02em;
        }

        .how-it-works-page .step-desc {
            font-size: 14px;
            line-height: 1.6;
            color: var(--muted, #71807a);
            margin: 0;
        }

        /* 4 & 5. Audience Sections */
        .how-it-works-page .audience-section {
            padding: 5.5rem 0;
            border-top: 1px solid var(--line, #d6ded7);
        }
        
        .how-it-works-page .audience-section.alt-bg {
            background-color: var(--paper, #fffdf9);
        }

        .how-it-works-page .audience-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 4.5rem;
            align-items: center;
        }

        .how-it-works-page .audience-copy-heading {
            font: 800 38px/1.2 var(--display, Manrope, sans-serif);
            letter-spacing: -.03em;
            color: var(--ink, #102622);
            margin: 0 0 1.25rem;
        }

        .how-it-works-page .audience-copy-text {
            font-size: 16px;
            line-height: 1.65;
            color: var(--muted, #71807a);
            margin: 0;
        }

        .how-it-works-page .audience-benefits {
            list-style: none;
            padding: 0;
            margin: 0;
            display: flex;
            flex-direction: column;
            gap: 1.25rem;
        }

        .how-it-works-page .benefit-item {
            font-size: 16.5px;
            font-weight: 600;
            color: var(--ink, #102622);
            display: flex;
            align-items: center;
            background: #ffffff;
            border: 1px solid var(--line, #d6ded7);
            border-radius: 8px;
            padding: 1.15rem 1.5rem;
            box-shadow: 0 2px 8px rgba(16, 38, 34, 0.03);
        }

        .how-it-works-page .benefit-item span {
            font: 700 13px var(--mono, 'DM Mono', monospace);
            color: var(--orange, #ff5b2b);
            margin-right: 1.25rem;
        }

        /* 6. Value Section */
        .how-it-works-page .how-values {
            padding: 5.5rem 0;
            border-top: 1px solid var(--line, #d6ded7);
            background: var(--cream, #f6f3ec);
        }

        .how-it-works-page .values-heading {
            text-align: center;
            font: 800 36px/1.2 var(--display, Manrope, sans-serif);
            letter-spacing: -.03em;
            color: var(--ink, #102622);
            margin: 0 0 3.5rem;
        }

        .how-it-works-page .values-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 2rem;
        }

        .how-it-works-page .value-item {
            text-align: left;
            background: #ffffff;
            border: 1px solid var(--line, #d6ded7);
            border-radius: 12px;
            padding: 2.25rem 2rem;
            box-shadow: 0 4px 16px rgba(16, 38, 34, 0.04);
        }

        .how-it-works-page .value-title {
            font: 800 20px var(--display, Manrope, sans-serif);
            color: var(--ink, #102622);
            margin: 0 0 0.75rem;
            letter-spacing: -0.02em;
        }

        .how-it-works-page .value-desc {
            font-size: 14.5px;
            line-height: 1.6;
            color: var(--muted, #71807a);
            margin: 0;
        }

        /* 7. Final CTA */
        .how-it-works-page .how-cta {
            padding: 5.5rem 0 6rem;
            text-align: center;
            border-top: 1px solid var(--line, #d6ded7);
            background-color: var(--ink, #102622);
            color: #ffffff;
        }

        .how-it-works-page .how-cta-title {
            font: 800 42px/1.2 var(--display, Manrope, sans-serif);
            letter-spacing: -.03em;
            color: #ffffff;
            margin: 0 0 1rem;
        }

        .how-it-works-page .how-cta-text {
            font-size: 16.5px;
            color: #b0c2bb;
            margin: 0 0 2.5rem;
            max-width: 580px;
            margin-left: auto;
            margin-right: auto;
        }

        .how-it-works-page .how-cta-actions {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 1.5rem;
        }

        .how-it-works-page .btn-cta-primary {
            height: 48px;
            padding: 0 1.75rem;
            font: 700 12.5px var(--display, Manrope, sans-serif);
            letter-spacing: .06em;
            text-transform: uppercase;
            background-color: var(--orange, #ff5b2b);
            color: #ffffff;
            border: none;
            border-radius: 6px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            transition: all 0.2s ease;
        }

        .how-it-works-page .btn-cta-primary:hover {
            background-color: var(--orange-dark, #df4520);
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(255, 91, 43, 0.35);
        }

        .how-it-works-page .btn-cta-secondary {
            font: 700 13px var(--display, Manrope, sans-serif);
            letter-spacing: .05em;
            text-transform: uppercase;
            color: #ffffff;
            text-decoration: none;
            border-bottom: 1px solid rgba(255, 255, 255, 0.5);
            padding-bottom: 2px;
            transition: all 0.2s ease;
        }

        .how-it-works-page .btn-cta-secondary:hover {
            color: var(--orange, #ff5b2b);
            border-color: var(--orange, #ff5b2b);
        }

        /* Responsive adjustments */
        @media (max-width: 1024px) {
            .how-it-works-page .how-hero-title {
                font-size: 44px;
            }
            .how-it-works-page .step-list {
                grid-template-columns: repeat(2, 1fr);
                gap: 1.5rem;
            }
        }

        @media (max-width: 768px) {
            .how-it-works-page .how-hero-title {
                font-size: 36px;
            }
            .how-it-works-page .audience-grid {
                grid-template-columns: 1fr;
                gap: 2.5rem;
            }
            .how-it-works-page .values-grid {
                grid-template-columns: 1fr;
                gap: 1.5rem;
            }
            .how-it-works-page .how-cta-title {
                font-size: 32px;
            }
        }

        @media (max-width: 576px) {
            .how-it-works-page .step-list {
                grid-template-columns: 1fr;
            }
            .how-it-works-page .how-hero-actions,
            .how-it-works-page .how-cta-actions {
                flex-direction: column;
                gap: 1.25rem;
            }
            .how-it-works-page .btn-primary-action,
            .how-it-works-page .btn-cta-primary {
                width: 100%;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <main id="top" class="how-it-works-page">
        
        <!-- 1. Hero / Introduction -->
        <section class="how-hero">
            <div class="how-container">
                <span class="how-eyebrow">HOW IT WORKS</span>
                <h1 class="how-hero-title">Moving the right stock to the right place.</h1>
                <p class="how-hero-subtitle">ShopSupply makes it easier for shops and suppliers to share available stock with businesses that need it, keeping inventory moving.</p>
                <div class="how-hero-actions">
                    <a href="<%= ResolveUrl("~/Pages/BrowseStock.aspx") %>" class="btn-primary-action">Browse Stock &rarr;</a>
                    <a href="<%= ResolveUrl("~/Pages/Register.aspx") %>" class="btn-secondary-action">Get started &rarr;</a>
                </div>
            </div>
        </section>

        <!-- 2. How ShopSupply Works -->
        <section class="how-intro">
            <div class="how-container how-intro-inner">
                <h2 class="how-intro-title">A simpler way to manage available stock.</h2>
                <p class="how-intro-text">ShopSupply helps shops share available stock, suppliers make stock visible, and businesses discover what they need. Connect directly around local supply requirements.</p>
            </div>
        </section>

        <!-- 3. Step-by-step process -->
        <section class="how-steps">
            <div class="how-container">
                <div class="step-list">
                    
                    <article class="step-item">
                        <span class="step-number">01</span>
                        <h3 class="step-title">Discover<br/>available stock</h3>
                        <p class="step-desc">Browse products and available stock from shops and suppliers through the ShopSupply platform.</p>
                    </article>

                    <article class="step-item">
                        <span class="step-number">02</span>
                        <h3 class="step-title">Review<br/>the details</h3>
                        <p class="step-desc">Check the product, available quantity, supplier information, location, and other relevant stock details.</p>
                    </article>

                    <article class="step-item">
                        <span class="step-number">03</span>
                        <h3 class="step-title">Request<br/>what you need</h3>
                        <p class="step-desc">Send a request for stock that matches your business requirements.</p>
                    </article>

                    <article class="step-item">
                        <span class="step-number">04</span>
                        <h3 class="step-title">Connect<br/>and complete</h3>
                        <p class="step-desc">Coordinate with the supplier or shop to arrange the next steps for the stock.</p>
                    </article>

                </div>
            </div>
        </section>

        <!-- 4. For Shops & Suppliers -->
        <section class="audience-section alt-bg">
            <div class="how-container">
                <div class="audience-grid">
                    <div class="audience-copy">
                        <span class="how-eyebrow">FOR SHOPS &amp; SUPPLIERS</span>
                        <h2 class="audience-copy-heading">Make your available stock easier to discover.</h2>
                        <p class="audience-copy-text">Make your available stock immediately visible to local businesses looking for products, ensuring nothing stays hidden in the stockroom.</p>
                    </div>
                    <div class="audience-list">
                        <ul class="audience-benefits">
                            <li class="benefit-item"><span>01 &mdash;</span> Share available stock</li>
                            <li class="benefit-item"><span>02 &mdash;</span> Reach businesses looking for supply</li>
                            <li class="benefit-item"><span>03 &mdash;</span> Manage your listed stock</li>
                        </ul>
                    </div>
                </div>
            </div>
        </section>

        <!-- 5. For Stock Seekers -->
        <section class="audience-section">
            <div class="how-container">
                <div class="audience-grid">
                    <div class="audience-list">
                        <ul class="audience-benefits">
                            <li class="benefit-item"><span>01 &mdash;</span> Search available products</li>
                            <li class="benefit-item"><span>02 &mdash;</span> Compare stock information</li>
                            <li class="benefit-item"><span>03 &mdash;</span> Request what you need</li>
                        </ul>
                    </div>
                    <div class="audience-copy">
                        <span class="how-eyebrow">FOR STOCK SEEKERS</span>
                        <h2 class="audience-copy-heading">Find the products your business needs.</h2>
                        <p class="audience-copy-text">Browse available products across the local network, review complete stock information, and request products directly from participating shops and suppliers.</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- 6. Simple trust/value section -->
        <section class="how-values">
            <div class="how-container">
                <h2 class="values-heading">Built around clearer supply discovery.</h2>
                <div class="values-grid">
                    
                    <div class="value-item">
                        <h3 class="value-title">Clear</h3>
                        <p class="value-desc">See useful stock information before making a request.</p>
                    </div>

                    <div class="value-item">
                        <h3 class="value-title">Practical</h3>
                        <p class="value-desc">Built for the real daily needs of shops and suppliers.</p>
                    </div>

                    <div class="value-item">
                        <h3 class="value-title">Direct</h3>
                        <p class="value-desc">Connect directly around specific supply requirements.</p>
                    </div>

                </div>
            </div>
        </section>

        <!-- 7. Final CTA -->
        <section class="how-cta">
            <div class="how-container">
                <h2 class="how-cta-title">Ready to source better?</h2>
                <p class="how-cta-text">Join ShopSupply and explore products and supply opportunities from local businesses.</p>
                <div class="how-cta-actions">
                    <a href="<%= ResolveUrl("~/Pages/Register.aspx") %>" class="btn-cta-primary">Create an account &rarr;</a>
                    <a href="<%= ResolveUrl("~/Pages/BrowseStock.aspx") %>" class="btn-cta-secondary">Browse available stock &rarr;</a>
                </div>
            </div>
        </section>

    </main>
</asp:Content>
<asp:Content ID="Content3" runat="server" contentplaceholderid="ContentPlaceHolder1">
</asp:Content>
