/**
 * ShopSupply - Shop Owner Portal Interactive Client Script
 * Handles client-side interactivity, search, filtering, previews, modals, and toasts.
 */

window.ShopSupply = (function () {
    // Toast Notification Utility
    function showToast(message, duration) {
        duration = duration || 3200;
        let toast = document.getElementById('shopToast');
        if (!toast) {
            toast = document.createElement('div');
            toast.id = 'shopToast';
            toast.className = 'shop-toast';
            toast.innerHTML = '<span class="shop-toast-dot"></span><span id="shopToastMsg"></span>';
            document.body.appendChild(toast);
        }
        document.getElementById('shopToastMsg').textContent = message;
        toast.classList.add('is-show');
        
        clearTimeout(toast._timeout);
        toast._timeout = setTimeout(function () {
            toast.classList.remove('is-show');
        }, duration);
    }

    // Modal Dialog Helpers
    function openModal(modalId) {
        const modal = document.getElementById(modalId);
        if (modal) {
            modal.classList.add('is-open');
        }
    }

    function closeModal(modalId) {
        const modal = document.getElementById(modalId);
        if (modal) {
            modal.classList.remove('is-open');
        }
    }

    // Setup PostStock Live Preview & Form Interactions
    function initPostStockForm() {
        const nameInput = document.getElementById('txtProductName');
        const catSelect = document.getElementById('ddlCategory');
        const brandInput = document.getElementById('txtBrand');
        const qtyInput = document.getElementById('txtQuantity');
        const unitSelect = document.getElementById('ddlUnit');
        const origPriceInput = document.getElementById('txtOriginalPrice');
        const sellPriceInput = document.getElementById('txtSellingPrice');
        const fileInput = document.getElementById('fileProductImage');
        const previewBox = document.getElementById('imagePreviewBox');
        const previewImg = document.getElementById('imagePreviewTarget');
        const discountBadge = document.getElementById('discountBadge');

        // Live preview card targets
        const pCardName = document.getElementById('previewCardName');
        const pCardCat = document.getElementById('previewCardCategory');
        const pCardQty = document.getElementById('previewCardQty');
        const pCardPrice = document.getElementById('previewCardPrice');
        const pCardOrig = document.getElementById('previewCardOriginal');
        const pCardImg = document.getElementById('previewCardImg');

        function updateLivePreview() {
            if (pCardName && nameInput) pCardName.textContent = nameInput.value.trim() || 'New Stock Product Name';
            if (pCardCat && catSelect) pCardCat.textContent = catSelect.options[catSelect.selectedIndex]?.text || 'General Stock';
            
            const qty = qtyInput ? qtyInput.value : '';
            const unit = unitSelect ? unitSelect.value : 'units';
            if (pCardQty) pCardQty.textContent = (qty ? qty + ' ' + unit : 'Available Quantity');

            const orig = origPriceInput ? parseFloat(origPriceInput.value) : 0;
            const sell = sellPriceInput ? parseFloat(sellPriceInput.value) : 0;

            if (pCardPrice) pCardPrice.textContent = sell > 0 ? '₹' + sell : '₹--';
            if (pCardOrig) {
                if (orig > 0 && orig > sell) {
                    pCardOrig.textContent = '₹' + orig;
                    pCardOrig.style.display = 'inline';
                } else {
                    pCardOrig.style.display = 'none';
                }
            }

            if (discountBadge) {
                if (orig > 0 && sell > 0 && orig > sell) {
                    const discount = Math.round(((orig - sell) / orig) * 100);
                    discountBadge.textContent = discount + '% OFF';
                    discountBadge.style.display = 'inline-block';
                } else {
                    discountBadge.style.display = 'none';
                }
            }
        }

        if (nameInput) nameInput.addEventListener('input', updateLivePreview);
        if (catSelect) catSelect.addEventListener('change', updateLivePreview);
        if (brandInput) brandInput.addEventListener('input', updateLivePreview);
        if (qtyInput) qtyInput.addEventListener('input', updateLivePreview);
        if (unitSelect) unitSelect.addEventListener('change', updateLivePreview);
        if (origPriceInput) origPriceInput.addEventListener('input', updateLivePreview);
        if (sellPriceInput) sellPriceInput.addEventListener('input', updateLivePreview);

        // File upload handler
        if (fileInput) {
            fileInput.addEventListener('change', function (e) {
                const file = e.target.files && e.target.files[0];
                if (file) {
                    const reader = new FileReader();
                    reader.onload = function (ev) {
                        if (previewImg) previewImg.src = ev.target.result;
                        if (previewBox) previewBox.style.display = 'block';
                        if (pCardImg) pCardImg.src = ev.target.result;
                    };
                    reader.readAsDataURL(file);
                }
            });
        }

        // Quick fills
        document.querySelectorAll('.quick-chip').forEach(function (chip) {
            chip.addEventListener('click', function () {
                const data = JSON.parse(this.getAttribute('data-sample') || '{}');
                if (nameInput && data.name) nameInput.value = data.name;
                if (catSelect && data.category) catSelect.value = data.category;
                if (brandInput && data.brand) brandInput.value = data.brand;
                if (qtyInput && data.qty) qtyInput.value = data.qty;
                if (unitSelect && data.unit) unitSelect.value = data.unit;
                if (origPriceInput && data.origPrice) origPriceInput.value = data.origPrice;
                if (sellPriceInput && data.sellPrice) sellPriceInput.value = data.sellPrice;
                
                const desc = document.getElementById('txtDescription');
                if (desc && data.desc) desc.value = data.desc;
                
                updateLivePreview();
                showToast('Filled form with sample data: ' + data.name);
            });
        });

        // Form Submission mock
        const formSubmitBtn = document.getElementById('btnSubmitListing');
        if (formSubmitBtn) {
            formSubmitBtn.addEventListener('click', function (e) {
                e.preventDefault();
                if (!nameInput || !nameInput.value.trim()) {
                    alert('Please enter a product name.');
                    nameInput.focus();
                    return;
                }
                if (!sellPriceInput || !sellPriceInput.value.trim()) {
                    alert('Please specify the selling price.');
                    sellPriceInput.focus();
                    return;
                }
                showToast('✓ Stock listing published successfully!');
                setTimeout(function () {
                    window.location.href = 'MyStock.aspx';
                }, 1200);
            });
        }
    }

    // Setup MyStock Live Search, Category Filter, and View Switcher
    function initMyStockTable() {
        const searchInput = document.getElementById('txtStockSearch');
        const categoryFilter = document.getElementById('ddlStockCategory');
        const statusTabs = document.querySelectorAll('.filter-tab-pill');
        const tableRows = document.querySelectorAll('#gvMyStock tbody tr, #stockTable tbody tr');
        const countSpan = document.getElementById('stockActiveCount');

        let currentStatus = 'all';

        function filterStock() {
            const query = (searchInput ? searchInput.value.toLowerCase().trim() : '');
            const category = (categoryFilter ? categoryFilter.value.toLowerCase().trim() : '');
            let visibleCount = 0;

            tableRows.forEach(function (row) {
                const name = (row.getAttribute('data-name') || '').toLowerCase();
                const cat = (row.getAttribute('data-category') || '').toLowerCase();
                const status = (row.getAttribute('data-status') || '').toLowerCase();

                const matchesSearch = !query || name.includes(query) || cat.includes(query);
                const matchesCat = !category || cat === category;
                const matchesStatus = currentStatus === 'all' || status === currentStatus;

                if (matchesSearch && matchesCat && matchesStatus) {
                    row.style.display = '';
                    visibleCount++;
                } else {
                    row.style.display = 'none';
                }
            });

            if (countSpan) {
                countSpan.textContent = visibleCount + ' items displayed';
            }
        }

        if (searchInput) {
            searchInput.addEventListener('input', filterStock);
        }

        if (categoryFilter) {
            categoryFilter.addEventListener('change', filterStock);
        }

        statusTabs.forEach(function (tab) {
            tab.addEventListener('click', function () {
                statusTabs.forEach(function (t) { t.classList.remove('is-active'); });
                this.classList.add('is-active');
                currentStatus = this.getAttribute('data-status') || 'all';
                filterStock();
            });
        });

        // Row delete handling
        document.querySelectorAll('.btn-delete-stock').forEach(function (btn) {
            btn.addEventListener('click', function (e) {
                e.preventDefault();
                const tr = this.closest('tr');
                const name = tr ? tr.getAttribute('data-name') : 'this item';
                if (confirm('Are you sure you want to remove "' + name + '" from active listings?')) {
                    if (tr) tr.style.display = 'none';
                    showToast('Removed ' + name + ' from inventory listings.');
                }
            });
        });
    }

    // Requests Management Interactions
    function initRequestsPage() {
        // Dual tab switcher (Incoming vs Outgoing)
        const tabIncoming = document.getElementById('tabIncoming');
        const tabOutgoing = document.getElementById('tabOutgoing');
        const sectionIncoming = document.getElementById('sectionIncoming');
        const sectionOutgoing = document.getElementById('sectionOutgoing');

        if (tabIncoming && tabOutgoing) {
            tabIncoming.addEventListener('click', function () {
                tabIncoming.classList.add('is-active');
                tabOutgoing.classList.remove('is-active');
                if (sectionIncoming) sectionIncoming.style.display = 'block';
                if (sectionOutgoing) sectionOutgoing.style.display = 'none';
            });

            tabOutgoing.addEventListener('click', function () {
                tabOutgoing.classList.add('is-active');
                tabIncoming.classList.remove('is-active');
                if (sectionIncoming) sectionIncoming.style.display = 'none';
                if (sectionOutgoing) sectionOutgoing.style.display = 'block';
            });
        }

        // Accept / Reject button events
        document.querySelectorAll('.btn-accept-request').forEach(function (btn) {
            btn.addEventListener('click', function (e) {
                e.preventDefault();
                const card = this.closest('.request-card');
                const badge = card ? card.querySelector('.badge-pill') : null;
                if (badge) {
                    badge.className = 'badge-pill status-active';
                    badge.innerHTML = '<span class="badge-dot"></span> Accepted';
                }
                this.textContent = 'Accepted ✓';
                this.disabled = true;
                this.classList.remove('btn-shop-primary');
                this.classList.add('btn-shop-success');
                showToast('Stock exchange request accepted! Trade slip generated.');
            });
        });

        document.querySelectorAll('.btn-reject-request').forEach(function (btn) {
            btn.addEventListener('click', function (e) {
                e.preventDefault();
                if (confirm('Decline this stock request from buyer?')) {
                    const card = this.closest('.request-card');
                    const badge = card ? card.querySelector('.badge-pill') : null;
                    if (badge) {
                        badge.className = 'badge-pill status-rejected';
                        badge.innerHTML = '<span class="badge-dot"></span> Rejected';
                    }
                    this.textContent = 'Declined';
                    this.disabled = true;
                    showToast('Request was declined.');
                }
            });
        });
    }

    // Notifications page interactions
    function initNotificationsPage() {
        const markAllBtn = document.getElementById('btnMarkAllRead');
        const unreadCountBadge = document.getElementById('unreadCountBadge');
        const notifTabs = document.querySelectorAll('.notif-filter-tab');
        const notifItems = document.querySelectorAll('.notification-item');

        if (markAllBtn) {
            markAllBtn.addEventListener('click', function (e) {
                e.preventDefault();
                notifItems.forEach(function (item) {
                    item.classList.remove('is-unread');
                });
                if (unreadCountBadge) {
                    unreadCountBadge.textContent = '0 Unread';
                    unreadCountBadge.style.opacity = '0.5';
                }
                showToast('All notifications marked as read.');
            });
        }

        notifTabs.forEach(function (tab) {
            tab.addEventListener('click', function () {
                notifTabs.forEach(function (t) { t.classList.remove('is-active'); });
                this.classList.add('is-active');
                const cat = this.getAttribute('data-cat') || 'all';

                notifItems.forEach(function (item) {
                    const itemCat = item.getAttribute('data-cat') || '';
                    if (cat === 'all' || itemCat === cat) {
                        item.style.display = 'flex';
                    } else {
                        item.style.display = 'none';
                    }
                });
            });
        });
    }

    // Auto initialize on DOMContentLoaded
    document.addEventListener('DOMContentLoaded', function () {
        initPostStockForm();
        initMyStockTable();
        initRequestsPage();
        initNotificationsPage();
    });

    return {
        showToast: showToast,
        openModal: openModal,
        closeModal: closeModal
    };
})();
