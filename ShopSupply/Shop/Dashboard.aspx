<%@ Page Title="Shop Dashboard - ShopSupply" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="ShopSupply.Shop.Dashboard" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="<%= ResolveUrl("~/Content/shop.css") %>" />
    <style>
        /* ==========================================================================
           ShopSupply SaaS Dashboard — Premium Visual Layout & Spacing System
           ========================================================================== */

        :root {
            --dash-ink: #102622;
            --dash-cream: #f6f3ec;
            --dash-paper: #ffffff;
            --dash-orange: #ff5b2b;
            --dash-orange-hover: #e54e20;
            --dash-orange-tint: #fff2ed;
            --dash-border: #dbe3dc;
            --dash-border-subtle: #ece6dc;
            --dash-muted: #5d7069;
            --dash-muted-light: #839790;
            --dash-success: #15803d;
            --dash-success-tint: #edf8f2;
            --dash-warning: #b45309;
            --dash-warning-tint: #fff8eb;
            --dash-shadow-sm: 0 1px 3px rgba(16, 38, 34, 0.04);
            --dash-shadow-md: 0 6px 18px rgba(16, 38, 34, 0.05);
            --dash-shadow-hover: 0 10px 28px rgba(16, 38, 34, 0.08);
            --dash-radius: 12px;
            --dash-radius-sm: 8px;
        }

        /* Container & Grid Proportions */
        .shop-portal {
            background-color: var(--dash-cream);
            min-height: calc(100vh - 120px);
            padding-bottom: 5rem;
        }

        .dash-container {
            max-width: 1320px;
            margin: 0 auto;
            padding: 0 2rem;
            box-sizing: border-box;
        }

        /* Secondary Topbar Navigation */
        .dash-topbar-inner {
            max-width: 1320px;
            margin: 0 auto;
            padding: 0 2rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 1.5rem;
            flex-wrap: wrap;
        }

        /* --------------------------------------------------------------------------
           1. Header Section
           -------------------------------------------------------------------------- */
        .dash-page-header {
            padding: 2.25rem 0 2rem;
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
            gap: 2rem;
            flex-wrap: wrap;
            border-bottom: 1px solid var(--dash-border);
            margin-bottom: 32px;
        }

        .dash-title-group .dash-eyebrow {
            font: 600 11px var(--mono, 'DM Mono', monospace);
            text-transform: uppercase;
            letter-spacing: 0.12em;
            color: var(--dash-orange);
            margin: 0 0 8px;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(255, 91, 43, 0.08);
            padding: 4px 10px;
            border-radius: 99px;
        }

        .dash-page-title {
            font: 800 36px/1.15 var(--display, Manrope, sans-serif);
            letter-spacing: -0.035em;
            color: var(--dash-ink);
            margin: 0 0 10px;
        }

        .dash-page-subtitle {
            font-size: 15px;
            color: var(--dash-muted);
            margin: 0;
            max-width: 640px;
            line-height: 1.6;
        }

        .dash-header-actions {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .dash-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            height: 44px;
            padding: 0 20px;
            font: 700 12.5px var(--display, Manrope, sans-serif);
            letter-spacing: 0.03em;
            text-transform: uppercase;
            border-radius: var(--dash-radius-sm);
            text-decoration: none;
            cursor: pointer;
            transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
            white-space: nowrap;
            box-sizing: border-box;
        }

        .dash-btn-primary {
            background: var(--dash-orange);
            color: #ffffff;
            border: 1px solid var(--dash-orange);
            box-shadow: 0 2px 8px rgba(255, 91, 43, 0.25);
        }

        .dash-btn-primary:hover {
            background: var(--dash-orange-hover);
            border-color: var(--dash-orange-hover);
            color: #ffffff;
            box-shadow: 0 4px 14px rgba(255, 91, 43, 0.35);
            transform: translateY(-1px);
        }

        .dash-btn-outline {
            background: #ffffff;
            color: var(--dash-ink);
            border: 1px solid var(--dash-border);
        }

        .dash-btn-outline:hover {
            border-color: var(--dash-ink);
            background: #ffffff;
            color: var(--dash-ink);
            transform: translateY(-1px);
        }

        /* --------------------------------------------------------------------------
           2. Statistics / KPI Metric Cards
           -------------------------------------------------------------------------- */
        .dash-stats-grid {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 20px;
            margin-bottom: 32px;
        }

        .dash-kpi-card {
            background: var(--dash-paper);
            border: 1px solid var(--dash-border);
            border-radius: var(--dash-radius);
            padding: 20px 22px 18px;
            box-shadow: var(--dash-shadow-sm);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            min-height: 146px;
            position: relative;
            transition: transform 0.2s cubic-bezier(0.16, 1, 0.3, 1), box-shadow 0.2s ease, border-color 0.2s ease;
            box-sizing: border-box;
        }

        .dash-kpi-card:hover {
            transform: translateY(-2px);
            box-shadow: var(--dash-shadow-hover);
            border-color: #c5d0c7;
        }

        .dash-kpi-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
        }

        .dash-kpi-label {
            font: 600 11.5px var(--mono, monospace);
            text-transform: uppercase;
            letter-spacing: 0.07em;
            color: var(--dash-muted);
            margin: 0;
        }

        .dash-kpi-icon {
            width: 36px;
            height: 36px;
            border-radius: 8px;
            background: #fbf9f4;
            border: 1px solid #eae5db;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--dash-ink);
            flex-shrink: 0;
            transition: color 0.15s ease, background 0.15s ease;
        }

        .dash-kpi-card:hover .dash-kpi-icon {
            background: var(--dash-orange-tint);
            color: var(--dash-orange);
            border-color: #fedcd0;
        }

        .dash-kpi-icon.is-pending {
            background: var(--dash-orange-tint);
            color: var(--dash-orange);
            border-color: #fedcd0;
        }

        .dash-kpi-value {
            font: 800 36px/1 var(--display, Manrope, sans-serif);
            letter-spacing: -0.04em;
            color: var(--dash-ink);
            margin: 10px 0 8px;
        }

        .dash-kpi-value.is-accent {
            color: var(--dash-orange);
        }

        .dash-kpi-footer {
            display: flex;
            align-items: center;
            gap: 8px;
            font: 11.5px var(--mono, monospace);
            color: var(--dash-muted);
            padding-top: 10px;
            border-top: 1px dashed rgba(219, 227, 220, 0.7);
        }

        .dash-kpi-trend {
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 3px;
        }

        .dash-kpi-trend.is-up {
            color: var(--dash-success);
        }

        /* --------------------------------------------------------------------------
           3. Main Two-Column Layout (65:35 ratio)
           -------------------------------------------------------------------------- */
        .dash-main-grid {
            display: grid;
            grid-template-columns: minmax(0, 1.85fr) minmax(0, 1fr);
            gap: 32px;
            align-items: start;
        }

        .dash-column-left {
            display: flex;
            flex-direction: column;
            gap: 32px;
        }

        .dash-column-right {
            display: flex;
            flex-direction: column;
            gap: 32px;
        }

        /* --------------------------------------------------------------------------
           4. Card Components System
           -------------------------------------------------------------------------- */
        .dash-card {
            background: var(--dash-paper);
            border: 1px solid var(--dash-border);
            border-radius: var(--dash-radius);
            box-shadow: var(--dash-shadow-sm);
            overflow: hidden;
            box-sizing: border-box;
        }

        .dash-card-header {
            padding: 1.25rem 1.75rem;
            border-bottom: 1px solid var(--dash-border-subtle);
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 1rem;
            background: #ffffff;
        }

        .dash-card-title {
            font: 700 16px/1.3 var(--display, Manrope, sans-serif);
            letter-spacing: -0.02em;
            color: var(--dash-ink);
            margin: 0;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .dash-card-title svg {
            color: var(--dash-orange);
            flex-shrink: 0;
        }

        .dash-card-action {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font: 600 12px var(--mono, monospace);
            color: var(--dash-orange);
            text-decoration: none;
            transition: color 0.15s ease, gap 0.15s ease;
        }

        .dash-card-action:hover {
            color: var(--dash-orange-hover);
            gap: 9px;
        }

        .dash-card-action.is-muted {
            color: var(--dash-muted);
        }

        .dash-card-action.is-muted:hover {
            color: var(--dash-ink);
        }

        .dash-card-body {
            padding: 1.75rem;
            box-sizing: border-box;
        }

        /* --------------------------------------------------------------------------
           5. Stock Turnover & Performance
           -------------------------------------------------------------------------- */
        .perf-lead-text {
            font-size: 14px;
            color: var(--dash-muted);
            margin: 0 0 1.5rem;
            line-height: 1.6;
        }

        .perf-category-list {
            display: flex;
            flex-direction: column;
            gap: 18px;
            margin-bottom: 1.75rem;
        }

        .perf-category-row {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .perf-category-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .perf-category-name {
            font: 700 13.5px var(--display, Manrope, sans-serif);
            color: var(--dash-ink);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .perf-category-subtag {
            font: 400 12px var(--sans, sans-serif);
            color: var(--dash-muted-light);
        }

        .perf-category-val {
            font: 700 12.5px var(--mono, monospace);
        }

        .perf-progress-track {
            height: 9px;
            background: #ede8df;
            border-radius: 99px;
            overflow: hidden;
        }

        .perf-progress-fill {
            height: 100%;
            border-radius: 99px;
            transition: width 0.6s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .perf-summary-tiles {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
        }

        .perf-tile {
            background: #fbf9f4;
            border: 1px solid var(--dash-border-subtle);
            border-radius: 10px;
            padding: 16px 14px;
            text-align: center;
            transition: background 0.15s ease;
        }

        .perf-tile:hover {
            background: #f7f3eb;
        }

        .perf-tile-label {
            font: 600 10.5px var(--mono, monospace);
            color: var(--dash-muted);
            text-transform: uppercase;
            letter-spacing: 0.06em;
            display: block;
            margin-bottom: 4px;
        }

        .perf-tile-number {
            font: 800 22px var(--display, Manrope, sans-serif);
            letter-spacing: -0.03em;
            color: var(--dash-ink);
            margin: 0 0 3px;
        }

        .perf-tile-subtext {
            font: 11px var(--mono, monospace);
            color: var(--dash-muted-light);
            margin: 0;
        }

        /* --------------------------------------------------------------------------
           6. Recent Incoming Stock Requests Table
           -------------------------------------------------------------------------- */
        .dash-table-container {
            overflow-x: auto;
            width: 100%;
        }

        .dash-data-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            text-align: left;
        }

        .dash-data-table th {
            background: #fbf9f4;
            color: #556661;
            font: 600 11px var(--mono, monospace);
            text-transform: uppercase;
            letter-spacing: 0.08em;
            padding: 14px 22px;
            border-bottom: 1px solid var(--dash-border);
            white-space: nowrap;
        }

        .dash-data-table td {
            padding: 18px 22px;
            border-bottom: 1px solid var(--dash-border-subtle);
            vertical-align: middle;
            background: #ffffff;
            transition: background 0.15s ease;
        }

        .dash-data-table tr:hover td {
            background: #faf8f4;
        }

        .dash-data-table tr:last-child td {
            border-bottom: none;
        }

        /* Product Cell */
        .dash-prod-cell {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .dash-prod-thumb {
            width: 48px;
            height: 48px;
            border-radius: 10px;
            background: #fbf9f4;
            border: 1px solid var(--dash-border);
            display: flex;
            align-items: center;
            justify-content: center;
            font: 800 12px var(--mono, monospace);
            color: var(--dash-ink);
            letter-spacing: 0.06em;
            flex-shrink: 0;
        }

        .dash-prod-details strong {
            display: block;
            font: 700 14.5px/1.35 var(--display, Manrope, sans-serif);
            color: var(--dash-ink);
            margin-bottom: 4px;
        }

        .dash-prod-meta {
            font: 11.5px var(--mono, monospace);
            color: var(--dash-muted);
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
        }

        /* Requester Cell */
        .dash-requester-details strong {
            display: block;
            font: 700 14px/1.3 var(--display, Manrope, sans-serif);
            color: var(--dash-ink);
            margin-bottom: 4px;
        }

        .dash-requester-sub {
            display: flex;
            align-items: center;
            gap: 6px;
            font: 11.5px var(--mono, monospace);
            color: var(--dash-muted);
        }

        .dash-rating-pill {
            display: inline-flex;
            align-items: center;
            gap: 3px;
            font: 700 11px var(--mono, monospace);
            color: #b45309;
            background: #fff8eb;
            border: 1px solid #fedfba;
            padding: 2px 6px;
            border-radius: 4px;
        }

        /* Price Cell */
        .dash-price-details strong {
            display: block;
            font: 800 15px var(--mono, monospace);
            color: var(--dash-ink);
        }

        .dash-price-details span {
            display: block;
            font: 11.5px var(--mono, monospace);
            color: var(--dash-muted);
            margin-top: 2px;
        }

        /* Action Cell */
        .dash-table-btn {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            height: 36px;
            padding: 0 16px;
            font: 700 11.5px var(--display, Manrope, sans-serif);
            letter-spacing: 0.04em;
            text-transform: uppercase;
            border-radius: 6px;
            text-decoration: none;
            background: #ffffff;
            color: var(--dash-ink);
            border: 1px solid var(--dash-border);
            transition: all 0.15s ease;
            white-space: nowrap;
        }

        .dash-table-btn:hover {
            border-color: var(--dash-ink);
            background: #fbf9f4;
            color: var(--dash-orange);
            transform: translateY(-1px);
        }

        .dash-table-btn svg {
            transition: transform 0.15s ease;
        }

        .dash-table-btn:hover svg {
            transform: translateX(2px);
        }

        /* --------------------------------------------------------------------------
           7. Recent Stock Activity Timeline
           -------------------------------------------------------------------------- */
        .dash-timeline {
            display: flex;
            flex-direction: column;
            gap: 0;
            position: relative;
        }

        .dash-timeline-item {
            display: flex;
            gap: 16px;
            position: relative;
            padding-bottom: 24px;
        }

        .dash-timeline-item:last-child {
            padding-bottom: 0;
        }

        .dash-timeline-item::before {
            content: '';
            position: absolute;
            left: 17px;
            top: 36px;
            bottom: 0;
            width: 2px;
            background: #e7dfd2;
        }

        .dash-timeline-item:last-child::before {
            display: none;
        }

        .dash-timeline-node {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            z-index: 2;
            border: 1px solid transparent;
        }

        .dash-timeline-node.is-primary {
            background: var(--dash-orange-tint);
            color: var(--dash-orange);
            border-color: #fedcd0;
        }

        .dash-timeline-node.is-success {
            background: var(--dash-success-tint);
            color: var(--dash-success);
            border-color: #ccefd9;
        }

        .dash-timeline-node.is-warning {
            background: var(--dash-warning-tint);
            color: var(--dash-warning);
            border-color: #fedfba;
        }

        .dash-timeline-content {
            flex: 1;
            padding-top: 2px;
        }

        .dash-timeline-title {
            font: 700 14px/1.4 var(--display, Manrope, sans-serif);
            color: var(--dash-ink);
            margin: 0 0 4px;
        }

        .dash-timeline-meta {
            font: 11.5px var(--mono, monospace);
            color: var(--dash-muted);
            display: flex;
            align-items: center;
            gap: 6px;
        }

        /* --------------------------------------------------------------------------
           8. Quick Actions Stack
           -------------------------------------------------------------------------- */
        .dash-quick-stack {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .dash-quick-btn {
            display: flex;
            align-items: center;
            justify-content: space-between;
            width: 100%;
            min-height: 52px;
            padding: 12px 18px;
            border-radius: var(--dash-radius-sm);
            text-decoration: none;
            box-sizing: border-box;
            transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .dash-quick-left {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .dash-quick-icon {
            width: 28px;
            height: 28px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .dash-quick-text strong {
            display: block;
            font: 700 13px var(--display, Manrope, sans-serif);
            letter-spacing: 0.02em;
        }

        .dash-quick-text span {
            display: block;
            font: 11px var(--mono, monospace);
            margin-top: 1px;
            opacity: 0.8;
        }

        .dash-quick-chevron {
            opacity: 0.5;
            transition: transform 0.15s ease, opacity 0.15s ease;
        }

        .dash-quick-btn:hover .dash-quick-chevron {
            transform: translateX(4px);
            opacity: 1;
        }

        .dash-quick-btn.is-primary {
            background: var(--dash-orange);
            color: #ffffff;
            border: 1px solid var(--dash-orange);
            box-shadow: 0 3px 10px rgba(255, 91, 43, 0.28);
        }

        .dash-quick-btn.is-primary:hover {
            background: var(--dash-orange-hover);
            border-color: var(--dash-orange-hover);
            box-shadow: 0 6px 16px rgba(255, 91, 43, 0.38);
            transform: translateY(-1px);
        }

        .dash-quick-btn.is-secondary {
            background: #ffffff;
            color: var(--dash-ink);
            border: 1px solid var(--dash-border);
        }

        .dash-quick-btn.is-secondary:hover {
            background: #fbf9f4;
            border-color: var(--dash-ink);
            transform: translateY(-1px);
        }

        /* --------------------------------------------------------------------------
           9. Recent Alerts Component
           -------------------------------------------------------------------------- */
        .dash-alerts-stack {
            display: flex;
            flex-direction: column;
            gap: 14px;
        }

        .dash-alert-card {
            background: #ffffff;
            border: 1px solid var(--dash-border-subtle);
            border-left: 4px solid var(--dash-orange);
            border-radius: var(--dash-radius-sm);
            padding: 16px 18px;
            transition: all 0.15s ease;
        }

        .dash-alert-card:hover {
            background: #faf8f4;
            border-color: #c7d2cb;
            transform: translateY(-1px);
        }

        .dash-alert-card.is-success {
            border-left-color: var(--dash-success);
        }

        .dash-alert-card.is-neutral {
            border-left-color: #728780;
        }

        .dash-alert-title {
            font: 700 13.5px var(--display, Manrope, sans-serif);
            color: var(--dash-ink);
            margin: 0 0 4px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .dash-alert-desc {
            font-size: 12.5px;
            color: #4d5f59;
            line-height: 1.5;
            margin: 0 0 8px;
        }

        .dash-alert-meta {
            font: 11px var(--mono, monospace);
            display: flex;
            align-items: center;
            gap: 6px;
        }

        /* --------------------------------------------------------------------------
           10. Shop Trust Score Component
           -------------------------------------------------------------------------- */
        .dash-trust-card {
            background: var(--dash-ink);
            color: #ffffff;
            border: 1px solid #1e3a34;
            border-radius: var(--dash-radius);
            padding: 2rem 1.75rem;
            text-align: center;
            box-shadow: 0 8px 25px rgba(16, 38, 34, 0.18);
        }

        .dash-trust-icon-ring {
            width: 54px;
            height: 54px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.15);
            margin: 0 auto 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #ff8c66;
        }

        .dash-trust-score {
            font: 800 32px var(--display, Manrope, sans-serif);
            letter-spacing: -0.04em;
            color: #ffffff;
            margin: 0 0 4px;
        }

        .dash-trust-stars {
            display: flex;
            justify-content: center;
            gap: 3px;
            margin-bottom: 12px;
        }

        .dash-trust-desc {
            font-size: 12.5px;
            color: #b0c2bb;
            line-height: 1.5;
            margin: 0 0 16px;
        }

        .dash-trust-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: rgba(52, 211, 153, 0.15);
            color: #34d399;
            border: 1px solid rgba(52, 211, 153, 0.3);
            border-radius: 99px;
            padding: 6px 14px;
            font: 700 11.5px var(--mono, monospace);
            letter-spacing: 0.02em;
        }

        /* --------------------------------------------------------------------------
           11. Responsive Breakpoints
           -------------------------------------------------------------------------- */
        @media (max-width: 1100px) {
            .dash-stats-grid {
                grid-template-columns: repeat(2, 1fr);
                gap: 16px;
            }

            .dash-main-grid {
                grid-template-columns: 1fr;
                gap: 32px;
            }
        }

        @media (max-width: 768px) {
            .dash-container {
                padding: 0 1.25rem;
            }

            .dash-page-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 1.25rem;
                padding: 1.75rem 0 1.5rem;
            }

            .dash-header-actions {
                width: 100%;
                justify-content: flex-start;
            }

            .dash-page-title {
                font-size: 28px;
            }

            .perf-summary-tiles {
                grid-template-columns: 1fr;
                gap: 12px;
            }
        }

        @media (max-width: 580px) {
            .dash-stats-grid {
                grid-template-columns: 1fr;
            }

            .dash-btn {
                width: 100%;
            }

            .dash-header-actions {
                flex-direction: column;
                width: 100%;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="ContentEmpty" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <div class="shop-portal">
        
        <!-- Shop Owner Secondary Command Topbar -->
        <div class="shop-topbar">
            <div class="dash-topbar-inner">
                <div class="shop-identity">
                    <div class="shop-avatar-badge" aria-hidden="true">GV</div>
                    <div class="shop-identity-info">
                        <h2>Green Valley Provisions <span class="badge-pill status-active" style="font-size:10px; padding:2px 8px;">Verified Supplier</span></h2>
                        <p>#42 100ft Road, Indiranagar, Bengaluru &bull; GSTIN: 29AAAAA0000A1Z5</p>
                    </div>
                </div>
                <div class="shop-topbar-actions">
                    <div class="shop-badge-status">
                        <span class="status-dot"></span> Open for Exchange
                    </div>
                    <a href="PostStock.aspx" class="dash-btn dash-btn-primary" style="height:36px; padding:0 14px; font-size:11.5px;">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
                        <span>Post Stock</span>
                    </a>
                </div>
            </div>
            
            <!-- Secondary Navigation Menu -->
            <div class="dash-container">
                <nav class="shop-subnav" aria-label="Shop Navigation">
                    <a href="Dashboard.aspx" class="is-active">Dashboard</a>
                    <a href="PostStock.aspx">Post Stock</a>
                    <a href="MyStock.aspx">My Stock</a>
                    <a href="Requests.aspx">Requests <span class="shop-subnav-badge">4</span></a>
                    <a href="Notifications.aspx">Notifications <span class="shop-subnav-badge">3</span></a>
                    <a href="Profile.aspx">My Profile</a>
                    <a href="ShopSettings.aspx">Shop Settings</a>
                </nav>
            </div>
        </div>

        <div class="dash-container">
            
            <!-- 1. Header Section -->
            <header class="dash-page-header">
                <div class="dash-title-group">
                    <span class="dash-eyebrow">
                        <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="10"></circle><polyline points="12 6 12 12 16 14"></polyline></svg>
                        Retailer Command Center
                    </span>
                    <h1 class="dash-page-title">Welcome back, Rajesh</h1>
                    <p class="dash-page-subtitle">Here is what is moving in your store today across surplus inventory, buyer trade requests, and local exchange activity.</p>
                </div>
                <div class="dash-header-actions">
                    <a href="<%= ResolveUrl("~/Pages/BrowseStock.aspx") %>" class="dash-btn dash-btn-outline">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m2 7 4.41-4.41A2 2 0 0 1 7.83 2h8.34a2 2 0 0 1 1.42.59L22 7"></path><path d="M4 12v8a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-8"></path><path d="M15 22v-4a2 2 0 0 0-2-2h-2a2 2 0 0 0-2 2v4"></path><path d="M2 7h20"></path><path d="M22 7a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2"></path></svg>
                        <span>Browse Network</span>
                        <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><line x1="5" y1="12" x2="19" y2="12"></line><polyline points="12 5 19 12 12 19"></polyline></svg>
                    </a>
                    <a href="PostStock.aspx?mode=need" class="dash-btn dash-btn-outline">
                        <span>+ Post Low-Stock Need</span>
                    </a>
                    <a href="PostStock.aspx?mode=surplus" class="dash-btn dash-btn-primary">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m7.5 4.27 9 5.15"></path><path d="M21 8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16Z"></path><path d="m3.3 7 8.7 5 8.7-5"></path><path d="M12 22V12"></path><line x1="12" y1="8" x2="12" y2="4"></line><line x1="10" y1="6" x2="14" y2="6"></line></svg>
                        <span>Post Surplus Stock</span>
                    </a>
                </div>
            </header>

            <!-- Low-Stock Alert Strip -->
            <div class="shop-card" style="margin-bottom:24px; background:var(--status-pending-bg, #fff8e1); border:1px solid var(--status-pending-border, #ffe082); box-shadow:none;">
                <div class="shop-card-body" style="padding:14px 20px; display:flex; align-items:center; justify-content:space-between; flex-wrap:wrap; gap:14px;">
                    <div style="display:flex; align-items:center; gap:12px; flex-wrap:wrap;">
                        <span class="badge-pill status-pending"><span class="badge-dot"></span> LOW STOCK ALERT</span>
                        <span style="font:700 14px var(--display, Manrope, sans-serif); color:var(--ink);">
                            28mm Bottle Caps &mdash; 5 left
                        </span>
                        <span style="font:12.5px var(--mono, 'DM Mono', monospace); color:var(--status-pending-text, #b06000);">
                            Running low? Request 15+ units from nearby shops with surplus.
                        </span>
                    </div>
                    <a href="PostStock.aspx?mode=need" class="btn-shop btn-shop-primary btn-shop-sm">Post Need &rarr;</a>
                </div>
            </div>

            <!-- 2. Statistics / KPI Metric Cards Row -->
            <section class="dash-stats-grid" aria-label="Key Performance Indicators">
                
                <!-- Stat 1: Total Listed -->
                <article class="dash-kpi-card">
                    <div class="dash-kpi-header">
                        <span class="dash-kpi-label">Total Listed Products</span>
                        <div class="dash-kpi-icon" title="Inventory Products Listed">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                <path d="m7.5 4.27 9 5.15"></path>
                                <path d="M21 8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16Z"></path>
                                <path d="m3.3 7 8.7 5 8.7-5"></path>
                                <path d="M12 22V12"></path>
                            </svg>
                        </div>
                    </div>
                    <div class="dash-kpi-value">24</div>
                    <div class="dash-kpi-footer">
                        <span class="dash-kpi-trend is-up">
                            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><polyline points="18 15 12 9 6 15"></polyline></svg>
                            +3
                        </span>
                        <span>added this week</span>
                    </div>
                </article>

                <!-- Stat 2: Active Listings -->
                <article class="dash-kpi-card">
                    <div class="dash-kpi-header">
                        <span class="dash-kpi-label">Active Listings</span>
                        <div class="dash-kpi-icon" title="Available to Local Buyers">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path>
                                <polyline points="22 4 12 14.01 9 11.01"></polyline>
                            </svg>
                        </div>
                    </div>
                    <div class="dash-kpi-value">18</div>
                    <div class="dash-kpi-footer">
                        <span class="badge-pill status-active" style="font-size:10px; padding:1px 7px;">Ready to trade</span>
                        <span>4 on reserve</span>
                    </div>
                </article>

                <!-- Stat 3: Pending Requests -->
                <article class="dash-kpi-card">
                    <div class="dash-kpi-header">
                        <span class="dash-kpi-label">Pending Requests</span>
                        <div class="dash-kpi-icon is-pending" title="Action Needed">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                <circle cx="12" cy="12" r="10"></circle>
                                <polyline points="12 6 12 12 16 14"></polyline>
                            </svg>
                        </div>
                    </div>
                    <div class="dash-kpi-value is-accent">4</div>
                    <div class="dash-kpi-footer">
                        <span class="badge-pill status-pending" style="font-size:10px; padding:1px 7px;">2 Incoming</span>
                        <span>2 Outgoing</span>
                    </div>
                </article>

                <!-- Stat 4: Completed Exchanges -->
                <article class="dash-kpi-card">
                    <div class="dash-kpi-header">
                        <span class="dash-kpi-label">Completed Exchanges</span>
                        <div class="dash-kpi-icon" title="Settled Inventory">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                <path d="m16 16 2 2 4-4"></path>
                                <path d="M21 10V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l2-1.14"></path>
                                <path d="m3.3 7 8.7 5 8.7-5"></path>
                                <path d="M12 22V12"></path>
                            </svg>
                        </div>
                    </div>
                    <div class="dash-kpi-value">42</div>
                    <div class="dash-kpi-footer">
                        <span class="dash-kpi-trend is-up">&#8377;1,48,500</span>
                        <span>stock liquidated</span>
                    </div>
                </article>

            </section>

            <!-- 3. Main Dashboard Grid (65:35 Column Balance) -->
            <div class="dash-main-grid">
                
                <!-- LEFT COLUMN (65%) -->
                <div class="dash-column-left">
                    
                    <!-- Section A: Stock Turnover & Performance -->
                    <div class="dash-card">
                        <div class="dash-card-header">
                            <h3 class="dash-card-title">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                    <polyline points="22 7 13.5 15.5 8.5 10.5 2 17"></polyline>
                                    <polyline points="16 7 22 7 22 13"></polyline>
                                </svg>
                                <span>Stock Turnover &amp; Performance</span>
                            </h3>
                            <span class="shop-card-badge">Last 30 Days</span>
                        </div>
                        <div class="dash-card-body">
                            <p class="perf-lead-text">
                                Your surplus inventory is turning over <strong style="color:var(--dash-ink);">3.8x faster</strong> than standard warehouse liquidation. High-velocity categories across Bengaluru stores:
                            </p>
                            
                            <!-- Category Performance Visual -->
                            <div class="perf-category-list">
                                <!-- Category 1 -->
                                <div class="perf-category-row">
                                    <div class="perf-category-meta">
                                        <div class="perf-category-name">
                                            <span>Grocery &amp; Staples</span>
                                            <span class="perf-category-subtag">(Atta, Basmati Rice, Pulses, Sunflower Oils)</span>
                                        </div>
                                        <span class="perf-category-val" style="color:var(--dash-orange);">58% Share &bull; &#8377;86,130</span>
                                    </div>
                                    <div class="perf-progress-track">
                                        <div class="perf-progress-fill" style="width:58%; background:var(--dash-orange);"></div>
                                    </div>
                                </div>

                                <!-- Category 2 -->
                                <div class="perf-category-row">
                                    <div class="perf-category-meta">
                                        <div class="perf-category-name">
                                            <span>Beverages &amp; Packaged Foods</span>
                                            <span class="perf-category-subtag">(Juices, Teas, Biscuits, Canned Goods)</span>
                                        </div>
                                        <span class="perf-category-val" style="color:var(--dash-ink);">24% Share &bull; &#8377;35,640</span>
                                    </div>
                                    <div class="perf-progress-track">
                                        <div class="perf-progress-fill" style="width:24%; background:var(--dash-ink);"></div>
                                    </div>
                                </div>

                                <!-- Category 3 -->
                                <div class="perf-category-row">
                                    <div class="perf-category-meta">
                                        <div class="perf-category-name">
                                            <span>Household &amp; Personal Care</span>
                                            <span class="perf-category-subtag">(Detergents, Soaps, Cleaning Supplies)</span>
                                        </div>
                                        <span class="perf-category-val" style="color:var(--dash-muted);">18% Share &bull; &#8377;26,730</span>
                                    </div>
                                    <div class="perf-progress-track">
                                        <div class="perf-progress-fill" style="width:18%; background:#738880;"></div>
                                    </div>
                                </div>
                            </div>

                            <!-- Bottom Summary Metrics -->
                            <div class="perf-summary-tiles">
                                <div class="perf-tile">
                                    <span class="perf-tile-label">Avg. Movement Time</span>
                                    <p class="perf-tile-number">4.2 Days</p>
                                    <p class="perf-tile-subtext">vs 16.5d wholesale</p>
                                </div>
                                <div class="perf-tile">
                                    <span class="perf-tile-label">Surplus Recovery</span>
                                    <p class="perf-tile-number" style="color:var(--dash-success);">92.4%</p>
                                    <p class="perf-tile-subtext">&#8377;1,48,500 recovered</p>
                                </div>
                                <div class="perf-tile">
                                    <span class="perf-tile-label">Trade Partners</span>
                                    <p class="perf-tile-number">19 Shops</p>
                                    <p class="perf-tile-subtext">Within 10 km radius</p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Section B: Recent Incoming Stock Requests (Major Improvement) -->
                    <div class="dash-card">
                        <div class="dash-card-header">
                            <h3 class="dash-card-title">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                    <path d="m11 17 2 2a1 1 0 0 0 1.4 0l4.3-4.3a1 1 0 0 0 0-1.4l-2.6-2.6a1 1 0 0 0-1.4 0l-1.3 1.3"></path>
                                    <path d="m15.5 9.5-2-2a1 1 0 0 0-1.4 0L7.8 11.8a1 1 0 0 0 0 1.4l2.6 2.6a1 1 0 0 0 1.4 0l1.3-1.3"></path>
                                    <path d="M2 13.5V9a1 1 0 0 1 1-1h1.5l3.5 3.5"></path>
                                    <path d="M22 13.5V9a1 1 0 0 0-1-1h-1.5L16 11.5"></path>
                                </svg>
                                <span>Recent Incoming Stock Requests</span>
                            </h3>
                            <a href="Requests.aspx" class="dash-card-action">
                                <span>View All (4)</span>
                                <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><line x1="5" y1="12" x2="19" y2="12"></line><polyline points="12 5 19 12 12 19"></polyline></svg>
                            </a>
                        </div>
                        <div class="dash-table-container">
                            <asp:GridView ID="gvRecentRequests" runat="server"
                                AutoGenerateColumns="False"
                                CssClass="shop-gridview dash-data-table"
                                GridLines="None"
                                ShowHeaderWhenEmpty="True">
                                <HeaderStyle CssClass="gridview-header" />
                                <RowStyle CssClass="gridview-row" />
                                <AlternatingRowStyle CssClass="gridview-row-alt" />
                                <EmptyDataTemplate>
                                    <div class="shop-gridview-empty">
                                        <p>No recent incoming stock requests at this time.</p>
                                    </div>
                                </EmptyDataTemplate>
                                <Columns>
                                    <asp:TemplateField HeaderText="Product &bull; Surplus Lot" HeaderStyle-Width="30%">
                                        <ItemTemplate>
                                            <div class="dash-prod-cell">
                                                <div class="dash-prod-thumb"><%# Eval("ProductCode") %></div>
                                                <div class="dash-prod-details">
                                                    <strong><%# Eval("ProductName") %></strong>
                                                    <div class="dash-prod-meta">
                                                        <span><%# Eval("SKU") %></span>
                                                        <span>&bull;</span>
                                                        <span><%# Eval("RequestedQty") %></span>
                                                    </div>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Requester Store" HeaderStyle-Width="25%">
                                        <ItemTemplate>
                                            <div class="dash-requester-details">
                                                <strong><%# Eval("RequesterName") %></strong>
                                                <div class="dash-requester-sub">
                                                    <span><%# Eval("Location") %></span>
                                                    <span class="dash-rating-pill">
                                                        <%# Eval("Rating") %>
                                                        <svg width="10" height="10" viewBox="0 0 24 24" fill="#b45309" stroke="#b45309" stroke-width="1" aria-hidden="true"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"></polygon></svg>
                                                    </span>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Qty &bull; Proposed Price" HeaderStyle-Width="20%">
                                        <ItemTemplate>
                                            <div class="dash-price-details">
                                                <strong><%# Eval("ProposedTotal") %></strong>
                                                <span><%# Eval("UnitPriceNote") %></span>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Status" HeaderStyle-Width="12%">
                                        <ItemTemplate>
                                            <span class='badge-pill status-<%# Eval("StatusClass") %>'>
                                                <span class="badge-dot"></span> <%# Eval("StatusText") %>
                                            </span>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Action" HeaderStyle-CssClass="text-right" ItemStyle-HorizontalAlign="Right" HeaderStyle-Width="13%">
                                        <ItemTemplate>
                                            <a href='<%# "RequestDetails.aspx?id=" + Eval("RequestId") %>' class="dash-table-btn">
                                                <span><%# Eval("ActionText") %></span>
                                                <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><line x1="5" y1="12" x2="19" y2="12"></line><polyline points="12 5 19 12 12 19"></polyline></svg>
                                            </a>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>

                    <!-- Section C: Recent Stock Activity Timeline -->
                    <div class="dash-card">
                        <div class="dash-card-header">
                            <h3 class="dash-card-title">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                    <polyline points="22 12 18 12 15 21 9 3 6 12 2 12"></polyline>
                                </svg>
                                <span>Recent Stock Activity</span>
                            </h3>
                            <a href="MyStock.aspx" class="dash-card-action is-muted">
                                <span>View Inventory</span>
                                <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><line x1="5" y1="12" x2="19" y2="12"></line><polyline points="12 5 19 12 12 19"></polyline></svg>
                            </a>
                        </div>
                        <div class="dash-card-body">
                            <div class="dash-timeline">
                                <!-- Activity 1 -->
                                <div class="dash-timeline-item">
                                    <div class="dash-timeline-node is-primary" title="Surplus Stock Listed">
                                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
                                    </div>
                                    <div class="dash-timeline-content">
                                        <p class="dash-timeline-title">Listed 120 packets of Fortune Sunflower Oil 1L at &#8377;118/pkt (12.6% below MRP).</p>
                                        <div class="dash-timeline-meta">
                                            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="10"></circle><polyline points="12 6 12 12 16 14"></polyline></svg>
                                            <span>Today at 10:15 AM &bull; Grocery &amp; Staples</span>
                                        </div>
                                    </div>
                                </div>

                                <!-- Activity 2 -->
                                <div class="dash-timeline-item">
                                    <div class="dash-timeline-node is-success" title="Exchange Completed">
                                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><polyline points="20 6 9 17 4 12"></polyline></svg>
                                    </div>
                                    <div class="dash-timeline-content">
                                        <p class="dash-timeline-title">Completed stock exchange #REQ-1018 with Sri Ganesh Mart. 15 bags Basmati Rice delivered.</p>
                                        <div class="dash-timeline-meta">
                                            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="10"></circle><polyline points="12 6 12 12 16 14"></polyline></svg>
                                            <span>Yesterday at 4:30 PM &bull; Gate Pass #GP-8841 verified</span>
                                        </div>
                                    </div>
                                </div>

                                <!-- Activity 3 -->
                                <div class="dash-timeline-item">
                                    <div class="dash-timeline-node is-warning" title="Threshold Alert">
                                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m21.73 18-8-14a2 2 0 0 0-3.48 0l-8 14A2 2 0 0 0 4 21h16a2 2 0 0 0 1.73-3Z"></path><line x1="12" y1="9" x2="12" y2="13"></line><line x1="12" y1="17" x2="12.01" y2="17"></line></svg>
                                    </div>
                                    <div class="dash-timeline-content">
                                        <p class="dash-timeline-title">Low stock threshold reached for Real Fruit Power Mixed Fruit Juice (8 cartons remaining).</p>
                                        <div class="dash-timeline-meta">
                                            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="10"></circle><polyline points="12 6 12 12 16 14"></polyline></svg>
                                            <span>28 Oct 2026 &bull; Automated Inventory Monitor</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>

                <!-- RIGHT COLUMN (35%) -->
                <div class="dash-column-right">

                    <!-- Nearby Shopkeeper Needs Card -->
                    <div class="dash-card" style="margin-bottom:24px;">
                        <div class="dash-card-header">
                            <h3 class="dash-card-title">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                    <path d="M10.29 3.86 1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"></path>
                                    <line x1="12" y1="9" x2="12" y2="13"></line>
                                    <line x1="12" y1="17" x2="12.01" y2="17"></line>
                                </svg>
                                <span>Nearby Shopkeeper Needs</span>
                            </h3>
                            <span class="badge-pill status-pending" style="font-size:10px;">3 Open</span>
                        </div>
                        <div class="dash-card-body" style="display:flex; flex-direction:column; gap:12px;">
                            <div style="padding:12px; background:var(--cream); border:1px solid var(--line); border-left:3px solid var(--orange); border-radius:var(--radius-sm);">
                                <div style="display:flex; justify-content:space-between; align-items:center; gap:8px; margin-bottom:4px;">
                                    <strong style="font-size:13.5px; color:var(--ink);">28mm Bottle Caps</strong>
                                    <span class="badge-pill status-pending" style="font-size:10px; padding:2px 8px;">NEEDED</span>
                                </div>
                                <div style="font:11.5px var(--mono); color:var(--muted); margin-bottom:8px;">
                                    Shop A (Indiranagar &bull; 1.2 km) &bull; <strong style="color:var(--orange-dark);">5 left &bull; Needs 15 Caps</strong>
                                </div>
                                <a href="Requests.aspx?mode=fulfill&item=caps" class="btn-shop btn-shop-primary btn-shop-sm" style="width:100%; justify-content:center;">Accept &amp; Supply &rarr;</a>
                            </div>

                            <div style="padding:12px; background:var(--cream); border:1px solid var(--line); border-left:3px solid var(--orange); border-radius:var(--radius-sm);">
                                <div style="display:flex; justify-content:space-between; align-items:center; gap:8px; margin-bottom:4px;">
                                    <strong style="font-size:13.5px; color:var(--ink);">500ml PET Bottles</strong>
                                    <span class="badge-pill status-pending" style="font-size:10px; padding:2px 8px;">NEEDED</span>
                                </div>
                                <div style="font:11.5px var(--mono); color:var(--muted); margin-bottom:8px;">
                                    FreshJuice Corner (HSR &bull; 3.4 km) &bull; <strong style="color:var(--orange-dark);">12 left &bull; Needs 50 Units</strong>
                                </div>
                                <a href="Requests.aspx?mode=fulfill&item=bottles" class="btn-shop btn-shop-outline btn-shop-sm" style="width:100%; justify-content:center;">Accept &amp; Supply &rarr;</a>
                            </div>

                            <div style="padding:12px; background:var(--cream); border:1px solid var(--line); border-left:3px solid var(--orange); border-radius:var(--radius-sm);">
                                <div style="display:flex; justify-content:space-between; align-items:center; gap:8px; margin-bottom:4px;">
                                    <strong style="font-size:13.5px; color:var(--ink);">Roasted Coffee Beans</strong>
                                    <span class="badge-pill status-pending" style="font-size:10px; padding:2px 8px;">NEEDED</span>
                                </div>
                                <div style="font:11.5px var(--mono); color:var(--muted); margin-bottom:8px;">
                                    Daily Brew Shop (0.9 km) &bull; <strong style="color:var(--orange-dark);">2 kg left &bull; Needs 15 kg</strong>
                                </div>
                                <a href="Requests.aspx?mode=fulfill&item=coffee" class="btn-shop btn-shop-outline btn-shop-sm" style="width:100%; justify-content:center;">Accept &amp; Supply &rarr;</a>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Section D: Quick Actions Stack -->
                    <div class="dash-card">
                        <div class="dash-card-header">
                            <h3 class="dash-card-title">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                    <polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"></polygon>
                                </svg>
                                <span>Quick Actions</span>
                            </h3>
                            <span class="shop-card-badge">Shortcuts</span>
                        </div>
                        <div class="dash-card-body">
                            <div class="dash-quick-stack">
                                <!-- Action 1 (Primary CTA) -->
                                <a href="PostStock.aspx" class="dash-quick-btn is-primary">
                                    <div class="dash-quick-left">
                                        <div class="dash-quick-icon">
                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                                <path d="m7.5 4.27 9 5.15"></path>
                                                <path d="M21 8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16Z"></path>
                                                <path d="m3.3 7 8.7 5 8.7-5"></path>
                                                <path d="M12 22V12"></path>
                                                <line x1="12" y1="8" x2="12" y2="4"></line>
                                                <line x1="10" y1="6" x2="14" y2="6"></line>
                                            </svg>
                                        </div>
                                        <div class="dash-quick-text">
                                            <strong>Post New Stock Listing</strong>
                                            <span>Liquidate surplus or excess inventory</span>
                                        </div>
                                    </div>
                                    <svg class="dash-quick-chevron" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><polyline points="9 18 15 12 9 6"></polyline></svg>
                                </a>

                                <!-- Action 2 -->
                                <a href="MyStock.aspx" class="dash-quick-btn is-secondary">
                                    <div class="dash-quick-left">
                                        <div class="dash-quick-icon">
                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                                <path d="M21 8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16Z"></path>
                                                <path d="m3.3 7 8.7 5 8.7-5"></path>
                                                <path d="M12 22V12"></path>
                                            </svg>
                                        </div>
                                        <div class="dash-quick-text">
                                            <strong>Manage My Stock (24)</strong>
                                            <span>24 items listed &bull; 18 active</span>
                                        </div>
                                    </div>
                                    <svg class="dash-quick-chevron" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><polyline points="9 18 15 12 9 6"></polyline></svg>
                                </a>

                                <!-- Action 3 -->
                                <a href="Requests.aspx" class="dash-quick-btn is-secondary">
                                    <div class="dash-quick-left">
                                        <div class="dash-quick-icon">
                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                                <path d="m11 17 2 2a1 1 0 0 0 1.4 0l4.3-4.3a1 1 0 0 0 0-1.4l-2.6-2.6a1 1 0 0 0-1.4 0l-1.3 1.3"></path>
                                                <path d="m15.5 9.5-2-2a1 1 0 0 0-1.4 0L7.8 11.8a1 1 0 0 0 0 1.4l2.6 2.6a1 1 0 0 0 1.4 0l1.3-1.3"></path>
                                                <path d="M2 13.5V9a1 1 0 0 1 1-1h1.5l3.5 3.5"></path>
                                                <path d="M22 13.5V9a1 1 0 0 0-1-1h-1.5L16 11.5"></path>
                                            </svg>
                                        </div>
                                        <div class="dash-quick-text">
                                            <strong>Review Exchange Requests</strong>
                                            <span>4 open proposals &bull; 2 pending action</span>
                                        </div>
                                    </div>
                                    <svg class="dash-quick-chevron" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><polyline points="9 18 15 12 9 6"></polyline></svg>
                                </a>

                                <!-- Action 4 -->
                                <a href="Profile.aspx" class="dash-quick-btn is-secondary">
                                    <div class="dash-quick-left">
                                        <div class="dash-quick-icon">
                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                                <path d="M19 21v-2a4 4 0 0 0-4-4H9a4 4 0 0 0-4 4v2"></path>
                                                <circle cx="12" cy="7" r="4"></circle>
                                            </svg>
                                        </div>
                                        <div class="dash-quick-text">
                                            <strong>View Shop Profile &amp; GSTIN</strong>
                                            <span>GSTIN 29AAAAA0000A1Z5 &bull; Indiranagar</span>
                                        </div>
                                    </div>
                                    <svg class="dash-quick-chevron" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><polyline points="9 18 15 12 9 6"></polyline></svg>
                                </a>
                            </div>
                        </div>
                    </div>

                    <!-- Section E: Recent Alerts Component -->
                    <div class="dash-card">
                        <div class="dash-card-header">
                            <h3 class="dash-card-title">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                    <path d="M6 8a6 6 0 0 1 12 0c0 7 3 9 3 9H3s3-2 3-9"></path>
                                    <path d="M10.3 21a1.94 1.94 0 0 0 3.4 0"></path>
                                </svg>
                                <span>Recent Alerts</span>
                            </h3>
                            <a href="Notifications.aspx" class="dash-card-action">
                                <span>View All (3)</span>
                                <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><line x1="5" y1="12" x2="19" y2="12"></line><polyline points="12 5 19 12 12 19"></polyline></svg>
                            </a>
                        </div>
                        <div class="dash-card-body">
                            <div class="dash-alerts-stack">
                                <!-- Alert 1 -->
                                <div class="dash-alert-card">
                                    <h4 class="dash-alert-title">New trade proposal received</h4>
                                    <p class="dash-alert-desc">Kaveri Supermarket wants 30 pkts Fortune Oil @ &#8377;115/pkt.</p>
                                    <div class="dash-alert-meta" style="color:var(--dash-orange);">
                                        <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="10"></circle><polyline points="12 6 12 12 16 14"></polyline></svg>
                                        <span>25 mins ago &bull; Immediate Action Required</span>
                                    </div>
                                </div>

                                <!-- Alert 2 -->
                                <div class="dash-alert-card is-success">
                                    <h4 class="dash-alert-title">Outgoing request accepted</h4>
                                    <p class="dash-alert-desc">Balaji Traders confirmed 100 pkts salt. Handover gate pass ready.</p>
                                    <div class="dash-alert-meta" style="color:var(--dash-success);">
                                        <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><polyline points="20 6 9 17 4 12"></polyline></svg>
                                        <span>2 hours ago &bull; Ready for Pickup</span>
                                    </div>
                                </div>

                                <!-- Alert 3 -->
                                <div class="dash-alert-card is-neutral">
                                    <h4 class="dash-alert-title">Benchmark rate update</h4>
                                    <p class="dash-alert-desc">Basmati Rice exchange pricing updated in Bengaluru East zone.</p>
                                    <div class="dash-alert-meta" style="color:var(--dash-muted);">
                                        <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="10"></circle><polyline points="12 6 12 12 16 14"></polyline></svg>
                                        <span>Yesterday &bull; Market Trend</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Section F: Shop Trust Score Component -->
                    <div class="dash-trust-card">
                        <div class="dash-trust-icon-ring">
                            <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                <circle cx="12" cy="8" r="6"></circle>
                                <path d="M15.477 12.89 17 22l-5-3-5 3 1.523-9.11"></path>
                            </svg>
                        </div>
                        <div class="dash-trust-score">4.9 / 5.0</div>
                        <div class="dash-trust-stars" aria-label="5 star rating">
                            <svg width="13" height="13" viewBox="0 0 24 24" fill="#ff5b2b" stroke="#ff5b2b" stroke-width="1" aria-hidden="true"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"></polygon></svg>
                            <svg width="13" height="13" viewBox="0 0 24 24" fill="#ff5b2b" stroke="#ff5b2b" stroke-width="1" aria-hidden="true"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"></polygon></svg>
                            <svg width="13" height="13" viewBox="0 0 24 24" fill="#ff5b2b" stroke="#ff5b2b" stroke-width="1" aria-hidden="true"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"></polygon></svg>
                            <svg width="13" height="13" viewBox="0 0 24 24" fill="#ff5b2b" stroke="#ff5b2b" stroke-width="1" aria-hidden="true"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"></polygon></svg>
                            <svg width="13" height="13" viewBox="0 0 24 24" fill="#ff5b2b" stroke="#ff5b2b" stroke-width="1" aria-hidden="true"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"></polygon></svg>
                        </div>
                        <h4 style="font:700 16px var(--display, Manrope, sans-serif); color:#ffffff; margin:0 0 8px;">Shop Trust &amp; Reliability Score</h4>
                        <p class="dash-trust-desc">
                            100% On-Time Handover Rate &bull; FSSAI &amp; GSTIN Confirmed &bull; 42 Completed Local Exchanges
                        </p>
                        <span class="dash-trust-badge">
                            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><polyline points="20 6 9 17 4 12"></polyline></svg>
                            Tier 2 Certified Merchant
                        </span>
                    </div>

                </div>

            </div>

        </div>

    </div>

    <script src="<%= ResolveUrl("~/Scripts/shop.js") %>"></script>
</asp:Content>
