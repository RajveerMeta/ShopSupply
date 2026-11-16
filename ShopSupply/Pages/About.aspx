<%@ Page Title="About ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="ShopSupply.Pages.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Scoped Refined CSS for About page */
        .about-page {
            background-color: var(--paper, #ffffff);
            color: var(--ink, #102622);
            font-family: var(--body, 'DM Sans', sans-serif);
        }

        .about-page .about-container {
            max-width: 1280px;
            margin: 0 auto;
            width: 100%;
            padding: 0 2rem;
            box-sizing: border-box;
        }

        /* 1. About Hero */
        .about-page .about-hero {
            padding: 5.5rem 0 4.5rem;
            text-align: center;
            max-width: 860px;
            margin: 0 auto;
        }

        .about-page .about-eyebrow {
            font: 600 11px var(--mono, 'DM Mono', monospace);
            text-transform: uppercase;
            letter-spacing: .12em;
            color: var(--orange, #ff5b2b);
            margin-bottom: 1rem;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .about-page .about-eyebrow::before {
            content: '';
            width: 18px;
            height: 1px;
            background: var(--orange, #ff5b2b);
        }

        .about-page .about-hero-title {
            font: 800 52px/1.15 var(--display, Manrope, sans-serif);
            letter-spacing: -.04em;
            color: var(--ink, #102622);
            margin: 0 0 1.25rem;
        }

        .about-page .about-hero-subtitle {
            font-size: 17px;
            color: var(--muted, #71807a);
            line-height: 1.65;
            margin-bottom: 2.5rem;
            max-width: 680px;
            margin-left: auto;
            margin-right: auto;
        }

        .about-page .about-hero-actions {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 1.5rem;
        }

        .about-page .btn-primary-action {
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

        .about-page .btn-primary-action:hover {
            background-color: var(--orange, #ff5b2b);
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(255, 91, 43, 0.25);
            color: #ffffff;
        }

        .about-page .btn-secondary-action {
            font: 700 13px var(--display, Manrope, sans-serif);
            letter-spacing: .05em;
            text-transform: uppercase;
            color: var(--ink, #102622);
            text-decoration: none;
            border-bottom: 1px solid var(--ink, #102622);
            padding-bottom: 2px;
            transition: all 0.2s ease;
        }

        .about-page .btn-secondary-action:hover {
            color: var(--orange, #ff5b2b);
            border-color: var(--orange, #ff5b2b);
        }

        /* 2. Our Purpose */
        .about-page .about-purpose {
            padding: 5rem 0;
            border-top: 1px solid var(--line, #d6ded7);
            background: var(--cream, #f6f3ec);
        }

        .about-page .purpose-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 4.5rem;
            align-items: center;
        }

        .about-page .purpose-heading {
            font: 800 38px/1.15 var(--display, Manrope, sans-serif);
            letter-spacing: -.03em;
            color: var(--ink, #102622);
            margin: 0;
        }

        .about-page .purpose-text p {
            font-size: 16.5px;
            line-height: 1.65;
            color: var(--ink-soft, #31504a);
            margin: 0 0 1.25rem;
        }

        .about-page .purpose-text p:last-child {
            margin-bottom: 0;
        }

        /* 3. What ShopSupply Does */
        .about-page .about-does {
            padding: 5.5rem 0;
            background-color: #ffffff;
            border-top: 1px solid var(--line, #d6ded7);
            border-bottom: 1px solid var(--line, #d6ded7);
        }

        .about-page .does-list {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 2rem;
        }

        .about-page .does-item {
            display: flex;
            flex-direction: column;
            background: var(--cream, #f6f3ec);
            border: 1px solid var(--line, #d6ded7);
            border-radius: 12px;
            padding: 2.5rem 2rem;
            box-shadow: 0 4px 16px rgba(16, 38, 34, 0.03);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .about-page .does-item:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 28px rgba(16, 38, 34, 0.08);
            border-color: var(--line-dark, #b8c4ba);
        }

        .about-page .does-number {
            font: 700 12px var(--mono, 'DM Mono', monospace);
            color: var(--orange, #ff5b2b);
            background: rgba(255, 91, 43, 0.1);
            padding: 4px 10px;
            border-radius: 4px;
            width: max-content;
            margin-bottom: 1.25rem;
            display: block;
        }

        .about-page .does-title {
            font: 800 21px/1.25 var(--display, Manrope, sans-serif);
            color: var(--ink, #102622);
            margin: 0 0 0.75rem;
            letter-spacing: -.02em;
        }

        .about-page .does-desc {
            font-size: 14.5px;
            line-height: 1.6;
            color: var(--muted, #71807a);
            margin: 0;
        }

        /* 4. Who ShopSupply Is For */
        .about-page .about-audiences {
            padding: 5.5rem 0;
            background-color: var(--paper, #fffdf9);
        }
        
        .about-page .audiences-heading {
            font: 800 36px/1.2 var(--display, Manrope, sans-serif);
            letter-spacing: -.03em;
            color: var(--ink, #102622);
            margin: 0 0 3rem;
            text-align: center;
        }

        .about-page .audiences-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 1.75rem;
        }

        .about-page .audience-item {
            padding: 2.5rem 2rem;
            border: 1px solid var(--line, #d6ded7);
            border-radius: 12px;
            background: #ffffff;
            box-shadow: 0 4px 16px rgba(16, 38, 34, 0.04);
            text-align: left;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .about-page .audience-item:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 24px rgba(16, 38, 34, 0.07);
        }

        .about-page .audience-title {
            font: 800 20px var(--display, Manrope, sans-serif);
            color: var(--ink, #102622);
            margin: 0 0 0.75rem;
            letter-spacing: -.02em;
        }

        .about-page .audience-desc {
            font-size: 14.5px;
            line-height: 1.6;
            color: var(--muted, #71807a);
            margin: 0;
        }

        /* 5. Platform Principles */
        .about-page .about-principles {
            padding: 5.5rem 0;
            border-top: 1px solid var(--line, #d6ded7);
            background: #ffffff;
        }

        .about-page .principles-header {
            max-width: 640px;
            margin-bottom: 3.5rem;
        }
        
        .about-page .principles-heading {
            font: 800 38px/1.2 var(--display, Manrope, sans-serif);
            letter-spacing: -.03em;
            color: var(--ink, #102622);
            margin: 0.5rem 0 0;
        }

        .about-page .principles-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 2rem;
        }

        .about-page .principle-item {
            padding-top: 1.5rem;
            border-top: 2px solid var(--ink, #102622);
        }

        .about-page .principle-title {
            font: 700 17px var(--display, Manrope, sans-serif);
            color: var(--ink, #102622);
            margin: 0 0 0.75rem;
            letter-spacing: -0.01em;
        }

        .about-page .principle-desc {
            font-size: 14px;
            line-height: 1.6;
            color: var(--muted, #71807a);
            margin: 0;
        }

        /* 6. Simple Supply Ecosystem */
        .about-page .about-ecosystem {
            padding: 5.5rem 0;
            background-color: var(--ink, #102622);
            color: #ffffff;
            text-align: center;
        }
        
        .about-page .ecosystem-wrapper {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 1.5rem;
            margin-top: 2.5rem;
            max-width: 880px;
            margin-left: auto;
            margin-right: auto;
        }
        
        .about-page .eco-box {
            border: 1px solid rgba(255, 255, 255, 0.15);
            border-radius: 8px;
            padding: 2rem 1.5rem;
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            font: 700 14px var(--display, Manrope, sans-serif);
            letter-spacing: .06em;
            text-transform: uppercase;
            background-color: rgba(255, 255, 255, 0.04);
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
        }
        
        .about-page .eco-center {
            border: 2px solid var(--orange, #ff5b2b);
            background-color: rgba(255, 91, 43, 0.12);
            color: #ffffff;
            box-shadow: 0 8px 30px rgba(255, 91, 43, 0.25);
        }
        
        .about-page .eco-arrow {
            font-size: 26px;
            color: var(--orange, #ff5b2b);
            flex-shrink: 0;
        }

        /* 7. Final CTA */
        .about-page .about-cta {
            padding: 5.5rem 0 6rem;
            text-align: center;
            background: var(--cream, #f6f3ec);
        }

        .about-page .about-cta-title {
            font: 800 42px/1.2 var(--display, Manrope, sans-serif);
            letter-spacing: -.03em;
            color: var(--ink, #102622);
            margin: 0 0 1rem;
        }

        .about-page .about-cta-text {
            font-size: 16.5px;
            color: var(--muted, #71807a);
            margin: 0 0 2.5rem;
            max-width: 580px;
            margin-left: auto;
            margin-right: auto;
        }

        .about-page .about-cta-actions {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 1.5rem;
        }

        /* Responsive adjustments */
        @media (max-width: 1024px) {
            .about-page .about-hero-title {
                font-size: 44px;
            }
            .about-page .principles-grid {
                grid-template-columns: repeat(2, 1fr);
                gap: 2.5rem;
            }
        }

        @media (max-width: 768px) {
            .about-page .about-hero-title {
                font-size: 36px;
            }
            .about-page .purpose-grid {
                grid-template-columns: 1fr;
                gap: 2rem;
            }
            .about-page .does-list,
            .about-page .audiences-grid {
                grid-template-columns: 1fr;
                gap: 1.5rem;
            }
            .about-page .ecosystem-wrapper {
                flex-direction: column;
                gap: 1rem;
            }
            .about-page .eco-arrow {
                transform: rotate(90deg);
            }
            .about-page .about-cta-title {
                font-size: 32px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <main id="top" class="about-page">
        
        <!-- 1. About Hero -->
        <section class="about-hero">
            <div class="about-container">
                <span class="about-eyebrow">ABOUT SHOPSUPPLY</span>
                <h1 class="about-hero-title">A simpler way to keep local supply moving.</h1>
                <p class="about-hero-subtitle">ShopSupply helps shops and suppliers make available stock easier to discover, while helping businesses find the products they need without wholesale friction.</p>
                <div class="about-hero-actions">
                    <a href="<%= ResolveUrl("~/Pages/BrowseStock.aspx") %>" class="btn-primary-action">Browse Stock &rarr;</a>
                    <a href="<%= ResolveUrl("~/Pages/Register.aspx") %>" class="btn-secondary-action">Get started &rarr;</a>
                </div>
            </div>
        </section>

        <!-- 2. Our Purpose -->
        <section class="about-purpose">
            <div class="about-container">
                <div class="purpose-grid">
                    <div>
                        <span class="about-eyebrow">OUR PURPOSE</span>
                        <h2 class="purpose-heading">Making available stock easier to find.</h2>
                    </div>
                    <div class="purpose-text">
                        <p>Businesses can often have difficulty discovering available stock outside their usual suppliers or networks. When supply is hidden, opportunities to move goods are missed.</p>
                        <p>ShopSupply provides a platform where available stock can be presented clearly so that businesses can discover supply opportunities more efficiently.</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- 3. What ShopSupply Does -->
        <section class="about-does">
            <div class="about-container">
                <div class="does-list">
                    
                    <article class="does-item">
                        <span class="does-number">01</span>
                        <h3 class="does-title">Make Stock<br/>Visible</h3>
                        <p class="does-desc">Shops and suppliers can present available stock so that businesses looking for products can discover it.</p>
                    </article>

                    <article class="does-item">
                        <span class="does-number">02</span>
                        <h3 class="does-title">Make Discovery<br/>Simple</h3>
                        <p class="does-desc">Businesses can browse available products and review useful stock information in one place.</p>
                    </article>

                    <article class="does-item">
                        <span class="does-number">03</span>
                        <h3 class="does-title">Connect Supply<br/>Needs</h3>
                        <p class="does-desc">ShopSupply creates a clearer path between available stock and businesses that need it.</p>
                    </article>

                </div>
            </div>
        </section>

        <!-- 4. Who ShopSupply Is For -->
        <section class="about-audiences">
            <div class="about-container">
                <h2 class="audiences-heading">Built for the people moving supply forward.</h2>
                <div class="audiences-grid">
                    
                    <article class="audience-item">
                        <h3 class="audience-title">Shops</h3>
                        <p class="audience-desc">For local shops with products or available stock that other businesses may need.</p>
                    </article>

                    <article class="audience-item">
                        <h3 class="audience-title">Suppliers</h3>
                        <p class="audience-desc">For suppliers looking to make available products easier for businesses to discover.</p>
                    </article>

                    <article class="audience-item">
                        <h3 class="audience-title">Stock Seekers</h3>
                        <p class="audience-desc">For businesses looking for available products, quantities, and supply opportunities.</p>
                    </article>

                </div>
            </div>
        </section>

        <!-- 5. Platform Principles -->
        <section class="about-principles">
            <div class="about-container">
                <header class="principles-header">
                    <span class="about-eyebrow">WHAT MATTERS TO US</span>
                    <h2 class="principles-heading">Simple principles. Practical supply.</h2>
                </header>
                <div class="principles-grid">
                    
                    <article class="principle-item">
                        <h3 class="principle-title">Clear information</h3>
                        <p class="principle-desc">Make stock information easier to understand and act on.</p>
                    </article>

                    <article class="principle-item">
                        <h3 class="principle-title">Better connections</h3>
                        <p class="principle-desc">Bring shops, suppliers, and stock seekers closer together.</p>
                    </article>

                    <article class="principle-item">
                        <h3 class="principle-title">Built for real needs</h3>
                        <p class="principle-desc">Focus the platform on useful supply discovery rather than unnecessary complexity.</p>
                    </article>

                    <article class="principle-item">
                        <h3 class="principle-title">A reliable experience</h3>
                        <p class="principle-desc">Create a professional environment where users can discover and communicate around stock.</p>
                    </article>

                </div>
            </div>
        </section>

        <!-- 6. Simple Supply Ecosystem -->
        <section class="about-ecosystem">
            <div class="about-container">
                <div class="ecosystem-wrapper">
                    <div class="eco-box">
                        Shops
                    </div>
                    <div class="eco-arrow" aria-hidden="true">&rarr;</div>
                    <div class="eco-box eco-center">
                        ShopSupply
                    </div>
                    <div class="eco-arrow" aria-hidden="true">&rarr;</div>
                    <div class="eco-box">
                        Stock Seekers
                    </div>
                </div>
            </div>
        </section>

        <!-- 7. Final CTA -->
        <section class="about-cta">
            <div class="about-container">
                <h2 class="about-cta-title">Explore what is available.</h2>
                <p class="about-cta-text">Browse ShopSupply and discover stock from shops and suppliers.</p>
                <div class="about-cta-actions">
                    <a href="<%= ResolveUrl("~/Pages/BrowseStock.aspx") %>" class="btn-primary-action">Browse Stock &rarr;</a>
                    <a href="<%= ResolveUrl("~/Pages/Register.aspx") %>" class="btn-secondary-action">Create an account &rarr;</a>
                </div>
            </div>
        </section>

    </main>
</asp:Content>
<asp:Content ID="Content3" runat="server" contentplaceholderid="ContentPlaceHolder1">
</asp:Content>
