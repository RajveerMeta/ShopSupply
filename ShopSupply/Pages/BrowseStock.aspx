<%@ Page Title="Browse Stock - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="BrowseStock.aspx.cs" Inherits="ShopSupply.Pages.BrowseStock" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Scoped Refined CSS for Browse Stock page */
        .browse-stock-page {
            background-color: var(--cream, #f6f3ec);
            color: var(--ink, #102622);
            padding: 3.5rem 2rem 5.5rem;
            min-height: calc(100vh - 140px);
            box-sizing: border-box;
        }

        .browse-stock-page .browse-container {
            max-width: 1280px;
            margin: 0 auto;
            width: 100%;
        }

        .browse-stock-page .browse-header {
            margin-bottom: 2.25rem;
        }

        .browse-stock-page .browse-eyebrow {
            font: 600 11px var(--mono, 'DM Mono', monospace);
            text-transform: uppercase;
            letter-spacing: .12em;
            color: var(--orange, #ff5b2b);
            margin-bottom: 0.75rem;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .browse-stock-page .browse-eyebrow::before {
            content: '';
            width: 18px;
            height: 1px;
            background: var(--orange, #ff5b2b);
        }

        .browse-stock-page .browse-title {
            font: 800 42px/1.15 var(--display, Manrope, sans-serif);
            letter-spacing: -.04em;
            color: var(--ink, #102622);
            margin: 0 0 0.75rem;
        }

        .browse-stock-page .browse-subtitle {
            font-size: 15.5px;
            color: var(--muted, #71807a);
            line-height: 1.6;
            max-width: 640px;
            margin: 0;
        }

        .browse-stock-page .browse-search-area {
            display: flex;
            gap: 12px;
            margin-bottom: 2.5rem;
            max-width: 760px;
        }

        .browse-stock-page .browse-search-input {
            flex: 1;
            height: 50px;
            padding: 0 1.25rem;
            font-size: 14.5px;
            border: 1px solid var(--line, #d6ded7);
            border-radius: 6px;
            background-color: #ffffff;
            color: var(--ink, #102622);
            transition: all 0.2s ease;
            box-shadow: 0 2px 8px rgba(16, 38, 34, 0.03);
            font-family: inherit;
        }

        .browse-stock-page .browse-search-input:focus {
            outline: none;
            border-color: var(--orange, #ff5b2b);
            box-shadow: 0 0 0 3px rgba(255, 91, 43, 0.15);
        }

        .browse-stock-page .browse-search-btn {
            height: 50px;
            padding: 0 1.75rem;
            font: 700 13px var(--display, Manrope, sans-serif);
            letter-spacing: .05em;
            text-transform: uppercase;
            background-color: var(--ink, #102622);
            color: #ffffff;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .browse-stock-page .browse-search-btn:hover {
            background-color: var(--orange, #ff5b2b);
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(255, 91, 43, 0.25);
        }

        .browse-stock-page .browse-search-btn:focus {
            outline: none;
            box-shadow: 0 0 0 3px rgba(16, 38, 34, 0.3);
        }

        .browse-stock-page .browse-layout {
            display: flex;
            gap: 2.5rem;
            align-items: flex-start;
        }

        .browse-stock-page .browse-sidebar {
            width: 270px;
            flex-shrink: 0;
            background: #ffffff;
            border: 1px solid var(--line, #d6ded7);
            border-radius: 10px;
            padding: 1.75rem 1.5rem;
            box-shadow: 0 4px 16px rgba(16, 38, 34, 0.04);
            display: flex;
            flex-direction: column;
            gap: 1.5rem;
        }

        .browse-stock-page .filter-heading {
            font: 700 16px var(--display, Manrope, sans-serif);
            color: var(--ink, #102622);
            margin: 0;
            padding-bottom: 0.75rem;
            border-bottom: 1px solid var(--line, #d6ded7);
            letter-spacing: -0.02em;
        }

        .browse-stock-page .filter-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .browse-stock-page .filter-label {
            font: 700 12.5px var(--display, Manrope, sans-serif);
            color: var(--ink, #102622);
        }

        .browse-stock-page .filter-select {
            height: 44px;
            padding: 0 2rem 0 12px;
            font-size: 13.5px;
            border: 1px solid var(--line, #d6ded7);
            border-radius: 6px;
            background-color: #ffffff;
            color: var(--ink, #102622);
            width: 100%;
            cursor: pointer;
            appearance: none;
            background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23102622' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 12px center;
            background-size: 14px;
            transition: all 0.2s;
            font-family: inherit;
        }

        .browse-stock-page .filter-select:focus {
            outline: none;
            border-color: var(--orange, #ff5b2b);
            box-shadow: 0 0 0 3px rgba(255, 91, 43, 0.15);
        }

        .browse-stock-page .filter-clear {
            font: 600 12px var(--mono, monospace);
            color: var(--muted, #71807a);
            text-decoration: underline;
            cursor: pointer;
            background: none;
            border: none;
            padding: 0;
            text-align: left;
            margin-top: 0.5rem;
            transition: color 0.15s ease;
        }
        
        .browse-stock-page .filter-clear:hover {
            color: var(--orange, #ff5b2b);
        }

        .browse-stock-page .browse-main {
            flex: 1;
            min-width: 0;
        }

        .browse-stock-page .results-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 1.75rem;
            padding-bottom: 1rem;
            border-bottom: 1px solid var(--line, #d6ded7);
            flex-wrap: wrap;
            gap: 1rem;
        }

        .browse-stock-page .results-title-area {
            display: flex;
            align-items: baseline;
            gap: 12px;
        }

        .browse-stock-page .results-title {
            font: 800 22px var(--display, Manrope, sans-serif);
            letter-spacing: -0.03em;
            color: var(--ink, #102622);
            margin: 0;
        }

        .browse-stock-page .results-count {
            font: 12px var(--mono, monospace);
            color: var(--muted, #71807a);
        }

        .browse-stock-page .sort-area {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .browse-stock-page .sort-label {
            font: 600 12px var(--mono, monospace);
            color: var(--muted, #71807a);
            text-transform: uppercase;
        }

        .browse-stock-page .sort-select {
            height: 38px;
            padding: 0 2rem 0 12px;
            font-size: 13px;
            border: 1px solid var(--line, #d6ded7);
            border-radius: 6px;
            background-color: #ffffff;
            color: var(--ink, #102622);
            cursor: pointer;
            appearance: none;
            background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23102622' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 10px center;
            background-size: 13px;
            font-family: inherit;
        }

        .browse-stock-page .sort-select:focus {
            outline: none;
            border-color: var(--orange, #ff5b2b);
        }

        .browse-stock-page .product-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 1.5rem;
            margin-bottom: 2.5rem;
        }

        .browse-stock-page .product-item {
            display: flex;
            flex-direction: column;
            border: 1px solid var(--line, #d6ded7);
            border-radius: 10px;
            background: #ffffff;
            overflow: hidden;
            box-shadow: 0 4px 16px rgba(16, 38, 34, 0.04);
            transition: transform 0.2s ease, box-shadow 0.2s ease, border-color 0.2s ease;
        }

        .browse-stock-page .product-item:hover {
            transform: translateY(-3px);
            border-color: var(--line-dark, #b8c4ba);
            box-shadow: 0 10px 28px rgba(16, 38, 34, 0.1);
        }

        .browse-stock-page .product-image-area {
            width: 100%;
            height: 150px;
            background: var(--cream, #f6f3ec);
            display: flex;
            align-items: center;
            justify-content: center;
            border-bottom: 1px solid var(--line, #d6ded7);
        }

        .browse-stock-page .product-image-placeholder {
            font: 800 24px var(--display, Manrope, sans-serif);
            letter-spacing: -.04em;
            color: var(--ink-soft, #31504a);
            opacity: 0.7;
        }

        .browse-stock-page .product-content {
            padding: 1.5rem;
            display: flex;
            flex-direction: column;
            flex: 1;
            box-sizing: border-box;
        }

        .browse-stock-page .product-category {
            font: 600 10.5px var(--mono, monospace);
            text-transform: uppercase;
            letter-spacing: .08em;
            color: var(--orange, #ff5b2b);
            margin-bottom: 0.35rem;
        }

        .browse-stock-page .product-name {
            font: 700 16px/1.35 var(--display, Manrope, sans-serif);
            color: var(--ink, #102622);
            margin: 0 0 1rem;
        }

        .browse-stock-page .product-meta {
            font-size: 13px;
            color: var(--muted, #71807a);
            margin-bottom: 1.25rem;
            display: flex;
            flex-direction: column;
            gap: 0.4rem;
        }
        
        .browse-stock-page .product-meta strong {
            color: var(--ink, #102622);
            font-weight: 600;
        }

        .browse-stock-page .product-footer {
            margin-top: auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding-top: 1.15rem;
            border-top: 1px solid var(--line, #e5ece6);
        }

        .browse-stock-page .product-status {
            font: 600 11px var(--mono, monospace);
            padding: 4px 10px;
            border-radius: 99px;
            background: #e6f7ed;
            color: #137333;
            letter-spacing: .02em;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .browse-stock-page .product-status::before {
            content: '';
            width: 5px;
            height: 5px;
            border-radius: 50%;
            background: currentColor;
        }

        .browse-stock-page .product-status.limited {
            background: #fff8e1;
            color: #b06000;
        }

        .browse-stock-page .product-action {
            font: 700 12.5px var(--display, Manrope, sans-serif);
            color: var(--ink, #102622);
            text-decoration: none;
            transition: color 0.2s ease;
        }

        .browse-stock-page .product-action:hover {
            color: var(--orange, #ff5b2b);
        }
        
        .browse-stock-page .browse-pagination {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            padding-top: 1.75rem;
            border-top: 1px solid var(--line, #d6ded7);
        }
        
        .browse-stock-page .pagination-link {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 38px;
            height: 38px;
            padding: 0 0.75rem;
            font: 600 12.5px var(--mono, monospace);
            color: var(--ink, #102622);
            text-decoration: none;
            border: 1px solid var(--line, #d6ded7);
            border-radius: 6px;
            background: #ffffff;
            transition: all 0.15s ease;
        }
        
        .browse-stock-page .pagination-link:hover {
            border-color: var(--ink, #102622);
            color: var(--orange, #ff5b2b);
        }
        
        .browse-stock-page .pagination-link.active {
            background-color: var(--ink, #102622);
            border-color: var(--ink, #102622);
            color: #ffffff;
        }

        /* Responsive adjustments */
        @media (max-width: 1100px) {
            .browse-stock-page .product-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 820px) {
            .browse-stock-page {
                padding: 2.5rem 1.25rem 4rem;
            }
            .browse-stock-page .browse-title {
                font-size: 32px;
            }
            .browse-stock-page .browse-layout {
                flex-direction: column;
                gap: 2rem;
            }
            .browse-stock-page .browse-sidebar {
                width: 100%;
                box-sizing: border-box;
            }
        }

        @media (max-width: 580px) {
            .browse-stock-page .browse-search-area {
                flex-direction: column;
            }
            .browse-stock-page .browse-search-btn {
                width: 100%;
            }
            .browse-stock-page .product-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <main id="top" class="browse-stock-page">
        <div class="browse-container">
            
            <header class="browse-header">
                <span class="browse-eyebrow">Browse Stock</span>
                <h1 class="browse-title">Find the stock you need.</h1>
                <p class="browse-subtitle">Browse available surplus inventory from nearby verified retailers and suppliers without traditional wholesale delay.</p>
            </header>

            <div class="browse-search-area">
                <asp:TextBox ID="txtSearch" runat="server" CssClass="browse-search-input" placeholder="Search products, categories or suppliers..."></asp:TextBox>
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="browse-search-btn" OnClientClick="return false;" />
            </div>

            <div class="browse-layout">
                
                <aside class="browse-sidebar">
                    <h2 class="filter-heading">Filter Stock</h2>
                    
                    <div class="filter-group">
                        <label class="filter-label" for="category-filter">Category</label>
                        <select id="category-filter" class="filter-select">
                            <option value="">All categories</option>
                            <option value="grocery">Grocery &amp; Staples</option>
                            <option value="beverages">Beverages</option>
                            <option value="personal-care">Personal Care</option>
                            <option value="household">Household &amp; Cleaning</option>
                            <option value="stationery">Stationery</option>
                            <option value="electronics">Electronics</option>
                            <option value="other">Other</option>
                        </select>
                    </div>

                    <div class="filter-group">
                        <label class="filter-label" for="location-filter">Location</label>
                        <select id="location-filter" class="filter-select">
                            <option value="">All locations</option>
                            <option value="bengaluru">Bengaluru</option>
                            <option value="rajkot">Rajkot</option>
                            <option value="ahmedabad">Ahmedabad</option>
                            <option value="surat">Surat</option>
                            <option value="vadodara">Vadodara</option>
                        </select>
                    </div>

                    <div class="filter-group">
                        <label class="filter-label" for="availability-filter">Availability</label>
                        <select id="availability-filter" class="filter-select">
                            <option value="">All stock</option>
                            <option value="available">Available now</option>
                            <option value="limited">Limited stock</option>
                        </select>
                    </div>

                    <button type="button" class="filter-clear">Clear filters</button>
                </aside>

                <div class="browse-main">
                    
                    <div class="results-header">
                        <div class="results-title-area">
                            <h2 class="results-title">Available Stock</h2>
                            <span class="results-count">248 items available in network</span>
                        </div>
                        <div class="sort-area">
                            <label class="sort-label" for="sort-filter">Sort by</label>
                            <select id="sort-filter" class="sort-select">
                                <option value="newest">Newest Listed</option>
                                <option value="available">Most available</option>
                                <option value="name">Name A&ndash;Z</option>
                            </select>
                        </div>
                    </div>

                    <div class="product-grid">
                        
                        <!-- Product 1 -->
                        <article class="product-item">
                            <div class="product-image-area" aria-hidden="true">
                                <span class="product-image-placeholder">RICE</span>
                            </div>
                            <div class="product-content">
                                <span class="product-category">Grocery &amp; Staples</span>
                                <h3 class="product-name">Premium Basmati Rice</h3>
                                <div class="product-meta">
                                    <span><strong>Available:</strong> 120 units</span>
                                    <span><strong>Supplier:</strong> Shree Traders</span>
                                    <span><strong>Location:</strong> Indiranagar, Bengaluru</span>
                                </div>
                                <div class="product-footer">
                                    <span class="product-status">Available</span>
                                    <a href="#" class="product-action">View details &rarr;</a>
                                </div>
                            </div>
                        </article>

                        <!-- Product 2 -->
                        <article class="product-item">
                            <div class="product-image-area" aria-hidden="true">
                                <span class="product-image-placeholder">WATER</span>
                            </div>
                            <div class="product-content">
                                <span class="product-category">Beverages</span>
                                <h3 class="product-name">Packaged Drinking Water</h3>
                                <div class="product-meta">
                                    <span><strong>Available:</strong> 80 cases</span>
                                    <span><strong>Supplier:</strong> FreshMart Supplies</span>
                                    <span><strong>Location:</strong> Koramangala, Bengaluru</span>
                                </div>
                                <div class="product-footer">
                                    <span class="product-status">Available</span>
                                    <a href="#" class="product-action">View details &rarr;</a>
                                </div>
                            </div>
                        </article>

                        <!-- Product 3 -->
                        <article class="product-item">
                            <div class="product-image-area" aria-hidden="true">
                                <span class="product-image-placeholder">CLEANER</span>
                            </div>
                            <div class="product-content">
                                <span class="product-category">Household</span>
                                <h3 class="product-name">Household Cleaning Pack</h3>
                                <div class="product-meta">
                                    <span><strong>Available:</strong> 35 units</span>
                                    <span><strong>Supplier:</strong> City Wholesale</span>
                                    <span><strong>Location:</strong> Whitefield, Bengaluru</span>
                                </div>
                                <div class="product-footer">
                                    <span class="product-status limited">Limited stock</span>
                                    <a href="#" class="product-action">View details &rarr;</a>
                                </div>
                            </div>
                        </article>

                        <!-- Product 4 -->
                        <article class="product-item">
                            <div class="product-image-area" aria-hidden="true">
                                <span class="product-image-placeholder">STATIONERY</span>
                            </div>
                            <div class="product-content">
                                <span class="product-category">Stationery</span>
                                <h3 class="product-name">Office Stationery Set</h3>
                                <div class="product-meta">
                                    <span><strong>Available:</strong> 65 sets</span>
                                    <span><strong>Supplier:</strong> Patel Supplies</span>
                                    <span><strong>Location:</strong> Jayanagar, Bengaluru</span>
                                </div>
                                <div class="product-footer">
                                    <span class="product-status">Available</span>
                                    <a href="#" class="product-action">View details &rarr;</a>
                                </div>
                            </div>
                        </article>

                        <!-- Product 5 -->
                        <article class="product-item">
                            <div class="product-image-area" aria-hidden="true">
                                <span class="product-image-placeholder">ELECTRONICS</span>
                            </div>
                            <div class="product-content">
                                <span class="product-category">Electronics</span>
                                <h3 class="product-name">LED Smart Bulbs</h3>
                                <div class="product-meta">
                                    <span><strong>Available:</strong> 25 units</span>
                                    <span><strong>Supplier:</strong> ElectroHub</span>
                                    <span><strong>Location:</strong> HSR Layout, Bengaluru</span>
                                </div>
                                <div class="product-footer">
                                    <span class="product-status limited">Limited stock</span>
                                    <a href="#" class="product-action">View details &rarr;</a>
                                </div>
                            </div>
                        </article>

                        <!-- Product 6 -->
                        <article class="product-item">
                            <div class="product-image-area" aria-hidden="true">
                                <span class="product-image-placeholder">SOAP</span>
                            </div>
                            <div class="product-content">
                                <span class="product-category">Personal Care</span>
                                <h3 class="product-name">Organic Bath Soap Box</h3>
                                <div class="product-meta">
                                    <span><strong>Available:</strong> 150 units</span>
                                    <span><strong>Supplier:</strong> Nature Essence</span>
                                    <span><strong>Location:</strong> Malleshwaram, Bengaluru</span>
                                </div>
                                <div class="product-footer">
                                    <span class="product-status">Available</span>
                                    <a href="#" class="product-action">View details &rarr;</a>
                                </div>
                            </div>
                        </article>
                        
                        <!-- Product 7 -->
                        <article class="product-item">
                            <div class="product-image-area" aria-hidden="true">
                                <span class="product-image-placeholder">SPICES</span>
                            </div>
                            <div class="product-content">
                                <span class="product-category">Grocery &amp; Staples</span>
                                <h3 class="product-name">Mixed Spices Carton</h3>
                                <div class="product-meta">
                                    <span><strong>Available:</strong> 40 cartons</span>
                                    <span><strong>Supplier:</strong> Quality Foods Inc</span>
                                    <span><strong>Location:</strong> Yeshwanthpur, Bengaluru</span>
                                </div>
                                <div class="product-footer">
                                    <span class="product-status">Available</span>
                                    <a href="#" class="product-action">View details &rarr;</a>
                                </div>
                            </div>
                        </article>
                        
                        <!-- Product 8 -->
                        <article class="product-item">
                            <div class="product-image-area" aria-hidden="true">
                                <span class="product-image-placeholder">COFFEE</span>
                            </div>
                            <div class="product-content">
                                <span class="product-category">Beverages</span>
                                <h3 class="product-name">Roasted Coffee Beans</h3>
                                <div class="product-meta">
                                    <span><strong>Available:</strong> 15 kg</span>
                                    <span><strong>Supplier:</strong> Cafe Wholesale</span>
                                    <span><strong>Location:</strong> Indiranagar, Bengaluru</span>
                                </div>
                                <div class="product-footer">
                                    <span class="product-status limited">Limited stock</span>
                                    <a href="#" class="product-action">View details &rarr;</a>
                                </div>
                            </div>
                        </article>

                    </div>
                    
                    <div class="browse-pagination">
                        <a href="#" class="pagination-link">&larr; Previous</a>
                        <a href="#" class="pagination-link active">1</a>
                        <a href="#" class="pagination-link">2</a>
                        <a href="#" class="pagination-link">3</a>
                        <a href="#" class="pagination-link">4</a>
                        <a href="#" class="pagination-link">Next &rarr;</a>
                    </div>
                    
                </div>

            </div>
        </div>
    </main>
</asp:Content>
<asp:Content ID="Content3" runat="server" contentplaceholderid="ContentPlaceHolder1">
</asp:Content>
