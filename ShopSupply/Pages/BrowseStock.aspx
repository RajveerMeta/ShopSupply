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
            margin-bottom: 1.5rem;
            max-width: 760px;
        }

        .browse-stock-page .browse-toolbar {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 9px;
            margin: 0 0 2rem;
            padding-bottom: 1.15rem;
            border-bottom: 1px solid var(--line, #d6ded7);
        }

        .browse-stock-page .toolbar-divider {
            width: 1px;
            height: 20px;
            background: var(--line, #d6ded7);
            margin: 0 4px;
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

        .browse-stock-page .stock-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 1.25rem;
            margin-bottom: 2.5rem;
        }

        .browse-stock-page .stock-card {
            display: flex;
            flex-direction: column;
            min-width: 0;
            padding: 1.15rem;
            background: var(--paper, #fffdf9);
            border: 1px solid var(--line, #d6ded7);
            border-radius: 10px;
            box-shadow: 0 4px 16px rgba(16, 38, 34, 0.04);
            transition: transform 0.2s ease, box-shadow 0.2s ease, border-color 0.2s ease;
        }

        .browse-stock-page .stock-card:hover {
            transform: translateY(-3px);
            border-color: var(--ink, #102622);
            box-shadow: 0 10px 28px rgba(16, 38, 34, 0.1);
        }

        .browse-stock-page .stock-card.is-need,
        .browse-stock-page .stock-card[data-type="need"] {
            border-top: 3px solid var(--orange, #ff5b2b);
        }

        .browse-stock-page .stock-card.is-surplus,
        .browse-stock-page .stock-card[data-type="surplus"] {
            border-top: 3px solid var(--ink, #102622);
        }

        .browse-stock-page .stock-card .stock-illustration {
            height: 132px;
            margin: 0.9rem 0 1rem;
            border-radius: 6px;
            background: var(--cream, #f6f3ec);
            border: 1px solid var(--line, #d6ded7);
        }

        .browse-stock-page .stock-card .stock-illustration span {
            font: 800 22px/0.95 var(--display, Manrope, sans-serif);
            letter-spacing: -0.05em;
        }

        .browse-stock-page .stock-meta {
            font-size: 12.5px;
            color: var(--muted, #71807a);
            margin: 0.75rem 0 1rem;
            display: flex;
            flex-direction: column;
            gap: 0.35rem;
        }

        .browse-stock-page .stock-meta strong {
            color: var(--ink, #102622);
            font-weight: 600;
        }

        .browse-stock-page .stock-qty-highlight {
            color: var(--ink, #102622);
            font: 700 12px var(--mono, 'DM Mono', monospace);
        }

        .browse-stock-page .stock-card.is-need .stock-qty-highlight,
        .browse-stock-page .stock-card[data-type="need"] .stock-qty-highlight {
            color: var(--orange-dark, #df4520);
        }

        .browse-stock-page .status-pill {
            font: 600 10.5px var(--mono, 'DM Mono', monospace);
            text-transform: uppercase;
            letter-spacing: .04em;
            padding: 4px 10px;
            border-radius: 99px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .browse-stock-page .status-pill::before {
            content: '';
            width: 6px;
            height: 6px;
            border-radius: 50%;
            background: currentColor;
        }

        .browse-stock-page .status-active,
        .browse-stock-page .status-pill[data-status="surplus"],
        .browse-stock-page .status-pill[data-status="active"] {
            background: #e6f7ed;
            color: #137333;
            border: 1px solid #a8dab5;
        }

        .browse-stock-page .status-pending,
        .browse-stock-page .status-pill[data-status="need"] {
            background: #fff8e1;
            color: #b06000;
            border: 1px solid #ffe082;
        }

        .browse-stock-page .stock-footer {
            margin-top: auto;
            padding-top: 0.9rem;
            border-top: 1px solid var(--line, #d6ded7);
        }

        .browse-stock-page .stock-cta {
            font: 700 12.5px var(--display, Manrope, sans-serif);
            color: var(--ink, #102622);
            display: inline-flex;
            align-items: center;
            gap: 4px;
            transition: color 0.2s ease;
        }

        .browse-stock-page .stock-card.is-need .stock-cta,
        .browse-stock-page .stock-card[data-type="need"] .stock-cta {
            color: var(--orange-dark, #df4520);
        }

        .browse-stock-page .stock-cta:hover {
            color: var(--orange, #ff5b2b);
        }

        .browse-stock-page .empty-filter-state {
            display: none;
            padding: 2.5rem;
            text-align: center;
            background: var(--paper, #fffdf9);
            border: 1px dashed var(--line, #d6ded7);
            border-radius: 10px;
            color: var(--muted, #71807a);
            margin-bottom: 2rem;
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
            .browse-stock-page .stock-grid {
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
            .browse-stock-page .stock-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <main id="top" class="browse-stock-page">
        <div class="browse-container">
            
            <header class="browse-header">
                <span class="browse-eyebrow">Local Shop Exchange</span>
                <h1 class="browse-title">Urgent Needs &amp; Surplus Stock.</h1>
                <p class="browse-subtitle">Fulfill urgent Need Requests from nearby shopkeepers running low, or request surplus inventory from local shops ready to supply.</p>
            </header>

            <div class="browse-search-area">
                <asp:TextBox ID="txtSearch" runat="server" CssClass="browse-search-input" placeholder="Search items (e.g. Bottle Caps, Rice, Water), shops or locations..."></asp:TextBox>
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="browse-search-btn" OnClientClick="return false;" />
            </div>

            <div class="browse-toolbar" role="group" aria-label="Filter by listing type and category">
                <button type="button" class="filter-chip is-active" data-filter-type="all">All</button>
                <button type="button" class="filter-chip" data-filter-type="need">Urgent Needs</button>
                <button type="button" class="filter-chip" data-filter-type="surplus">Surplus Available</button>
                <span class="toolbar-divider" aria-hidden="true"></span>
                <button type="button" class="filter-chip" data-filter-category="packaging">Packaging / Caps</button>
                <button type="button" class="filter-chip" data-filter-category="beverages">Beverages</button>
                <button type="button" class="filter-chip" data-filter-category="grocery">Groceries</button>
                <button type="button" class="filter-chip" data-filter-category="household">Household</button>
                <button type="button" class="filter-chip" data-filter-category="stationery">Stationery</button>
                <button type="button" class="filter-chip" data-filter-category="personal-care">Personal Care</button>
            </div>

            <div class="browse-layout">
                
                <aside class="browse-sidebar">
                    <h2 class="filter-heading">Filter Exchange</h2>
                    
                    <div class="filter-group">
                        <label class="filter-label" for="category-filter">Category</label>
                        <select id="category-filter" class="filter-select">
                            <option value="">All categories</option>
                            <option value="packaging">Packaging / Caps</option>
                            <option value="beverages">Beverages</option>
                            <option value="grocery">Groceries &amp; Staples</option>
                            <option value="personal-care">Personal Care</option>
                            <option value="household">Household &amp; Cleaning</option>
                            <option value="stationery">Stationery</option>
                        </select>
                    </div>

                    <div class="filter-group">
                        <label class="filter-label" for="<%= ddlLocationFilter.ClientID %>">Location</label>
                        <asp:DropDownList ID="ddlLocationFilter" runat="server" CssClass="filter-select" AppendDataBoundItems="true">
                            <asp:ListItem Value="" Text="All locations" />
                        </asp:DropDownList>
                    </div>

                    <div class="filter-group">
                        <label class="filter-label" for="availability-filter">Listing Type</label>
                        <select id="availability-filter" class="filter-select">
                            <option value="">All listings</option>
                            <option value="need">Urgent Needs</option>
                            <option value="surplus">Surplus Available</option>
                        </select>
                    </div>

                    <button type="button" class="filter-clear" id="btnClearFilters">Clear filters</button>
                </aside>

                <div class="browse-main">
                    
                    <div class="results-header">
                        <div class="results-title-area">
                            <h2 class="results-title">Exchange Board</h2>
                            <span class="results-count" id="resultsCount">0 listings in local network</span>
                        </div>
                        <div class="sort-area">
                            <label class="sort-label" for="sort-filter">Sort by</label>
                            <select id="sort-filter" class="sort-select">
                                <option value="newest">Urgent First</option>
                                <option value="available">Highest Quantity</option>
                                <option value="name">Name A&ndash;Z</option>
                            </select>
                        </div>
                    </div>

                    <div class="stock-grid" id="stockGrid">
                        <asp:DataList ID="dlStock" runat="server" RepeatLayout="Flow" RepeatDirection="Horizontal" CssClass="dl-contents">
                            <ItemTemplate>
                                <article class="stock-card"
                                         data-type='<%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? "need" : "surplus" %>'
                                         data-category='<%# Eval("Category").ToString().ToLower() %>'
                                         data-location='<%# Eval("City").ToString().Trim().ToLower() %>'
                                         data-qty='<%# Eval("Quantity") %>'
                                         data-name='<%# Eval("ProductName") %>'>
                                    <div class="stock-card-top">
                                        <span class="stock-category"><%# Eval("Category") %></span>
                                        <span class="stock-distance"><%# Eval("City") %></span>
                                    </div>
                                    <div class="stock-illustration" data-type='<%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? "need" : "surplus" %>' data-category='<%# Eval("Category").ToString().ToLower() %>' aria-hidden="true">
                                        <span><%# Eval("ProductName").ToString().ToUpper() %></span><i></i>
                                    </div>
                                    <div class="stock-info">
                                        <div>
                                            <h3><%# Eval("ProductName") %></h3>
                                            <p><%# Eval("ShopName") %> &bull; <%# Eval("City") %></p>
                                        </div>
                                        <strong class="stock-qty-highlight"><%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? ("Needs " + Eval("Quantity") + " " + Eval("Unit")) : (Eval("Quantity") + " " + Eval("Unit") + " available") %></strong>
                                    </div>
                                    <div class="stock-meta">
                                        <span><strong><%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? "Needed:" : "Available:" %></strong> <%# Eval("Quantity") %> <%# Eval("Unit") %></span>
                                        <span><strong><%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? "Details:" : "Rate:" %></strong> <%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? Server.HtmlEncode(Eval("Description").ToString()) : ("&#8377;" + string.Format("{0:0.00}", Eval("SellingPrice")) + " / " + Eval("Unit")) %></span>
                                    </div>
                                    <div class="stock-footer">
                                        <span class="status-pill" data-status='<%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? "need" : "surplus" %>'>
                                            <%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? "NEEDED" : "SURPLUS" %>
                                        </span>
                                        <a href='<%# ResolveUrl("~/Shop/StockDetails.aspx?id=" + Eval("Id")) %>' class="stock-cta">
                                            <%# (Eval("Status").ToString().ToLower() == "need" || Eval("ProductCode").ToString().ToUpper().StartsWith("NEED-")) ? "Accept &amp; Supply &rarr;" : "Request Stock &rarr;" %>
                                        </a>
                                    </div>
                                </article>
                            </ItemTemplate>
                        </asp:DataList>
                    </div>

                    <div class="empty-filter-state" id="emptyFilterState">
                        No Need Requests or Surplus listings match your current filters. Try clearing filters to view all local listings.
                    </div>
                    
                </div>

            </div>
        </div>
    </main>

    <script>
        (function () {
            var typeChips = document.querySelectorAll('[data-filter-type]');
            var categoryChips = document.querySelectorAll('[data-filter-category]');
            var cards = Array.prototype.slice.call(document.querySelectorAll('#stockGrid .stock-card'));
            var categorySelect = document.getElementById('category-filter');
            var locationSelect = document.getElementById('<%= ddlLocationFilter.ClientID %>');
            var typeSelect = document.getElementById('availability-filter');
            var sortSelect = document.getElementById('sort-filter');
            var searchInput = document.getElementById('<%= txtSearch.ClientID %>');
            var searchBtn = document.getElementById('<%= btnSearch.ClientID %>');
            var clearBtn = document.getElementById('btnClearFilters');
            var resultsCount = document.getElementById('resultsCount');
            var emptyState = document.getElementById('emptyFilterState');
            var grid = document.getElementById('stockGrid');

            var activeType = 'all';
            var activeCategory = '';

            function syncChips() {
                typeChips.forEach(function (chip) {
                    chip.classList.toggle('is-active', chip.getAttribute('data-filter-type') === activeType);
                });
                categoryChips.forEach(function (chip) {
                    chip.classList.toggle('is-active', chip.getAttribute('data-filter-category') === activeCategory);
                });
            }

            function applyFilters() {
                var query = (searchInput ? searchInput.value : '').trim().toLowerCase();
                var loc = locationSelect ? locationSelect.value : '';
                var visibleCount = 0;

                cards.forEach(function (card) {
                    var cardType = card.getAttribute('data-type');
                    var cardCat = card.getAttribute('data-category');
                    var cardLoc = card.getAttribute('data-location');
                    var text = card.textContent.toLowerCase();

                    var matchType = activeType === 'all' || cardType === activeType;
                    var catKey = activeCategory ? activeCategory.split('-')[0].replace(/y$/, '') : '';
                    var matchCat = !activeCategory || cardCat === activeCategory || (catKey && cardCat.indexOf(catKey) !== -1);
                    var matchLoc = !loc || cardLoc === loc;
                    var matchQuery = !query || text.indexOf(query) !== -1;

                    var show = matchType && matchCat && matchLoc && matchQuery;
                    card.style.display = show ? '' : 'none';
                    if (show) visibleCount++;
                });

                if (resultsCount) {
                    resultsCount.textContent = visibleCount + (visibleCount === 1 ? ' listing in local network' : ' listings in local network');
                }
                if (emptyState) {
                    emptyState.style.display = visibleCount === 0 ? 'block' : 'none';
                }
            }

            function applySort() {
                if (!grid || !sortSelect) return;
                var mode = sortSelect.value;
                var sorted = cards.slice().sort(function (a, b) {
                    if (mode === 'name') {
                        return a.getAttribute('data-name').localeCompare(b.getAttribute('data-name'));
                    }
                    if (mode === 'available') {
                        return parseInt(b.getAttribute('data-qty'), 10) - parseInt(a.getAttribute('data-qty'), 10);
                    }
                    var aNeed = a.getAttribute('data-type') === 'need' ? 0 : 1;
                    var bNeed = b.getAttribute('data-type') === 'need' ? 0 : 1;
                    return aNeed - bNeed;
                });
                sorted.forEach(function (card) { grid.appendChild(card); });
            }

            typeChips.forEach(function (chip) {
                chip.addEventListener('click', function () {
                    activeType = chip.getAttribute('data-filter-type');
                    if (typeSelect) typeSelect.value = activeType === 'all' ? '' : activeType;
                    syncChips();
                    applyFilters();
                });
            });

            categoryChips.forEach(function (chip) {
                chip.addEventListener('click', function () {
                    var cat = chip.getAttribute('data-filter-category');
                    activeCategory = (activeCategory === cat) ? '' : cat;
                    if (categorySelect) categorySelect.value = activeCategory;
                    syncChips();
                    applyFilters();
                });
            });

            if (categorySelect) {
                categorySelect.addEventListener('change', function () {
                    activeCategory = categorySelect.value;
                    syncChips();
                    applyFilters();
                });
            }

            if (typeSelect) {
                typeSelect.addEventListener('change', function () {
                    activeType = typeSelect.value || 'all';
                    syncChips();
                    applyFilters();
                });
            }

            if (locationSelect) locationSelect.addEventListener('change', applyFilters);
            if (sortSelect) sortSelect.addEventListener('change', applySort);
            if (searchInput) searchInput.addEventListener('input', applyFilters);
            if (searchBtn) searchBtn.addEventListener('click', applyFilters);

            if (clearBtn) {
                clearBtn.addEventListener('click', function () {
                    activeType = 'all';
                    activeCategory = '';
                    if (categorySelect) categorySelect.value = '';
                    if (locationSelect) locationSelect.value = '';
                    if (typeSelect) typeSelect.value = '';
                    if (searchInput) searchInput.value = '';
                    syncChips();
                    applyFilters();
                });
            }

            var params = new URLSearchParams(window.location.search);
            var paramType = params.get('type');
            var paramCat = params.get('category');
            if (paramType === 'need' || paramType === 'surplus') {
                activeType = paramType;
                if (typeSelect) typeSelect.value = paramType;
            }
            if (paramCat) {
                var normCat = paramCat.toLowerCase();
                categoryChips.forEach(function (chip) {
                    var chipVal = chip.getAttribute('data-filter-category');
                    var chipStem = chipVal.split('-')[0].replace(/y$/, '');
                    if (normCat.indexOf(chipStem) !== -1) normCat = chipVal;
                });
                activeCategory = normCat;
                if (categorySelect) categorySelect.value = normCat;
            }
            syncChips();
            applyFilters();
        })();
    </script>
</asp:Content>
<asp:Content ID="Content3" runat="server" contentplaceholderid="ContentPlaceHolder1">
</asp:Content>
