/* ═══════════════════════════════════════════════════════
   QL SHOPS — NUI Script
   ═══════════════════════════════════════════════════════ */

// ── State ──
let shopData = { categories: [], items: [], shopLabel: '', payment: 'both', managed: false };
let cart = [];
let currentCategory = null;   // null = all products
let activeTab = 'all';
let selectedPayment = 'cash';
let purchasing = false;
let searchTimeout = null;
let playerMoney = { cash: 0, bank: 0 };
let purchaseHistory = [];
let currentSort = 'default';

// ── Locale ──
let L = {};
function t(key) { return (L && L[key] !== undefined) ? L[key] : key; }

// ── DOM Refs ──
const $ = id => document.getElementById(id);
const $catView     = $('category-view');
const $catGridView = $('cat-grid-view');
const $catGrid     = $('cat-grid');
const $prodView    = $('product-view');
const $catCont     = $('categories-container');
const $itemsGrid   = $('items-grid');
const $prodTitle   = $('product-view-title');
const $shopTitle   = $('shop-title');
const $header      = $('main-header');
const $footer      = $('main-footer');
const $cartItems   = $('cart-items');
const $cartTotal   = $('cart-total');
const $cartSub     = $('cart-subtotal');
const $cartTax     = $('cart-tax');
const $cartCount   = $('pcart-count');
const $btnCheckout = $('btn-checkout');
const $searchInput = $('prod-search-input');
const $dots        = $('pagination-dots');
const $toasts      = $('toast-container');
const $payToggle   = $('payment-toggle');
const $prodTabs    = $('prod-tabs');
const $balCash     = $('bal-cash');
const $balBank     = $('bal-bank');
const $histOverlay = $('history-overlay');
const $histList    = $('history-list');

const TAX_RATE = 0.02;

// ── NUI Fetch ──
function post(endpoint, data = {}) {
    return fetch(`https://ql-shops/${endpoint}`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(data),
    }).then(r => r.json()).catch(() => null);
}

// ── Custom Select Dropdown ──
function buildCustomSelect(id, options, selectedValue = '') {
    const sel = options.find(o => o.value === selectedValue) || options[0] || { label: '' };
    return `<div class="custom-select" id="${id}">
        <button class="custom-select-trigger">
            <span class="custom-select-label">${sel.label}</span>
            <span class="material-symbols-outlined">expand_more</span>
        </button>
        <div class="custom-select-menu">
            ${options.map(o => `<button class="custom-select-opt${o.value === selectedValue ? ' active' : ''}" data-value="${esc(o.value)}">${esc(o.label)}</button>`).join('')}
        </div>
    </div>`;
}
function initCustomSelect(id, onChange) {
    const wrap = document.getElementById(id);
    if (!wrap) return;
    wrap.querySelector('.custom-select-trigger').addEventListener('click', (e) => {
        e.stopPropagation();
        document.querySelectorAll('.custom-select.open').forEach(s => { if (s !== wrap) s.classList.remove('open'); });
        wrap.classList.toggle('open');
    });
    wrap.querySelectorAll('.custom-select-opt').forEach(opt => {
        opt.addEventListener('click', (e) => {
            e.stopPropagation();
            const val = opt.dataset.value;
            wrap.querySelector('.custom-select-label').textContent = opt.textContent;
            wrap.querySelectorAll('.custom-select-opt').forEach(o => o.classList.remove('active'));
            opt.classList.add('active');
            wrap.classList.remove('open');
            if (onChange) onChange(val);
        });
    });
}
document.addEventListener('click', () => {
    document.querySelectorAll('.custom-select.open').forEach(s => s.classList.remove('open'));
});

// ══════════════════════════════════════════════════════
// NUI MESSAGE HANDLER
// ══════════════════════════════════════════════════════
window.addEventListener('message', function(e) {
    const data = e.data;
    switch (data.action) {
        case 'open':
            if (data.locale) L = data.locale;
            shopData.categories = data.categories || [];
            shopData.items      = data.items || [];
            shopData.shopLabel  = data.shopLabel || '24/7 Market';
            shopData.payment    = data.payment || 'both';
            shopData.managed    = data.managed || false;
            cart = [];
            currentCategory = null;
            activeTab = 'all';
            purchasing = false;
            selectedPayment = 'cash';
            currentSort = 'default';
            $shopTitle.textContent = shopData.shopLabel.toUpperCase();
            setupPaymentToggle();
            renderCategories();
            renderCatGrid();
            showView('landing');
            updateCartState();
            renderCartItems();
            // Ensure tablet is visible (may have been hidden by drawtext)
            document.getElementById('app').style.display = '';
            document.body.style.display = 'flex';
            break;

        case 'close':
            document.getElementById('app').style.display = 'none';
            document.body.style.display = 'none';
            break;

        case 'updateMoney':
            playerMoney.cash = data.cash || 0;
            playerMoney.bank = data.bank || 0;
            updateBalanceUI();
            break;

        case 'updateHistory':
            purchaseHistory = data.history || [];
            renderHistory();
            break;

        case 'showInvoice':
            showInvoice(data);
            break;

        case 'closeInvoice':
            closeInvoice();
            break;

        // Boss Menu actions
        case 'bossOpen':
            bossHandleOpen(data);
            break;
        case 'bossClose':
            bossHandleClose();
            break;
        case 'bossUpdateDashboard':
            bossData.dashboard = data.dashboard;
            if (bossCurrentPage === 'dashboard') renderBossDashboard();
            break;
        case 'bossUpdateStock':
            bossData.stock = data.items || [];
            if (bossCurrentPage === 'stock') renderBossStock();
            break;
        case 'bossUpdateOrders':
            bossData.orders = data.orders || [];
            bossData.orderPages = data.totalPages || 1;
            bossData.orderPage = data.currentPage || 1;
            if (bossCurrentPage === 'orders') renderBossOrders();
            break;
        case 'bossUpdateAnalytics':
            bossData.analytics = data.analytics;
            if (bossCurrentPage === 'analytics') renderBossAnalytics();
            break;
        case 'bossUpdateFunds':
            bossData.funds = data.funds;
            if (bossCurrentPage === 'funds') renderBossFunds();
            break;
        case 'bossUpdateEmployees':
            bossData.employees = data.employees || [];
            if (bossCurrentPage === 'employees') renderBossEmployees();
            break;
        case 'bossUpdateProfile':
            bossData.profile = data.profile;
            if (bossCurrentPage === 'profile') renderBossProfile();
            break;

        // Custom Progress Circle
        case 'startProgress':
            startApexProgress(data.duration, data.label);
            break;
        case 'stopProgress':
            stopApexProgress();
            break;

        // Custom DrawText (premium centered prompt)
        case 'showDrawtext':
            showCustomDrawtext(data.text, data.icon);
            break;
        case 'hideDrawtext':
            hideCustomDrawtext();
            break;
    }
});

// ══════════════════════════════════════════════════════
// CUSTOM DRAWTEXT (Premium Centered Prompt)
// ══════════════════════════════════════════════════════
const ICON_MAP = {
    'shopping-cart': 'shopping_cart',
    'briefcase': 'work',
    'warehouse': 'warehouse',
    'box': 'inventory_2',
    'box-open': 'package_2',
    'truck-loading': 'local_shipping',
    'circle-info': 'info',
};
let qlDrawtextTimer = null;

function showCustomDrawtext(text, icon) {
    const el = document.getElementById('ql-drawtext');
    const labelEl = document.getElementById('ql-drawtext-label');
    const iconEl = document.getElementById('ql-drawtext-icon');
    if (!el) return;

    // Ensure body is visible for HUD elements
    document.body.style.display = 'block';

    // Hide shop/boss UI — only the drawtext prompt should be visible
    const app = document.getElementById('app');
    const boss = document.getElementById('boss-app');
    if (app) app.style.display = 'none';
    if (boss) boss.classList.add('hidden');

    // Strip [E] prefix since we have the key badge
    const cleanText = text.replace(/^\[E\]\s*/i, '');
    labelEl.textContent = cleanText;

    // Map FontAwesome-style icon names to Material Symbols
    iconEl.textContent = ICON_MAP[icon] || icon || 'info';

    // Cancel any pending hide animation
    if (qlDrawtextTimer) { clearTimeout(qlDrawtextTimer); qlDrawtextTimer = null; }
    el.classList.remove('hiding');
    el.classList.add('active');
}

function hideCustomDrawtext() {
    const el = document.getElementById('ql-drawtext');
    if (!el || !el.classList.contains('active')) return;

    el.classList.add('hiding');
    if (qlDrawtextTimer) clearTimeout(qlDrawtextTimer);
    qlDrawtextTimer = setTimeout(() => {
        el.classList.remove('active', 'hiding');
        qlDrawtextTimer = null;

        // Hide body if nothing else is open
        const app = document.getElementById('app');
        const boss = document.getElementById('boss-app');
        const progress = document.getElementById('apex-progress-overlay');
        const shopVisible = app && app.style.display !== 'none' && !app.classList.contains('hidden');
        const bossVisible = boss && !boss.classList.contains('hidden');
        const progressVisible = progress && progress.classList.contains('active');
        if (!shopVisible && !bossVisible && !progressVisible) {
            document.body.style.display = 'none';
        }
    }, 220);
}

// ══════════════════════════════════════════════════════
// CUSTOM PROGRESS CIRCLE
// ══════════════════════════════════════════════════════
let apexProgressTimer = null;
let apexProgressRAF = null;

function startApexProgress(duration, label) {
    const overlay   = document.getElementById('apex-progress-overlay');
    const fill      = document.getElementById('apex-progress-fill');
    const glow      = document.getElementById('apex-progress-glow');
    const bubbles   = document.querySelector('.apex-progress-bubbles');
    const number    = document.getElementById('apex-progress-number');
    const labelEl   = document.getElementById('apex-progress-label');

    // Ensure NUI body is visible (may be hidden after shop/boss close)
    document.body.style.display = 'block';
    // Hide shop/boss so only progress shows
    document.getElementById('app').style.display = 'none';
    document.getElementById('boss-app').classList.add('hidden');

    // Stop any running progress
    if (apexProgressRAF) cancelAnimationFrame(apexProgressRAF);

    labelEl.textContent = label || '';
    overlay.classList.remove('fade-out');
    overlay.classList.add('active', 'fade-in');

    const startTime = performance.now();
    const endTime   = startTime + duration;

    function tick() {
        const now       = performance.now();
        const elapsed   = now - startTime;
        const remaining = Math.max(0, duration - elapsed);
        const progress  = remaining / duration;

        // Update CSS variable for conic-gradient mask
        const val = progress.toFixed(4);
        fill.style.setProperty('--progress', val);
        glow.style.setProperty('--progress', val);
        bubbles.style.setProperty('--progress', val);

        // Update countdown number
        number.textContent = Math.ceil(remaining / 1000);

        if (now < endTime) {
            apexProgressRAF = requestAnimationFrame(tick);
        } else {
            // Done
            number.textContent = '0';
            fill.style.setProperty('--progress', '0');
            glow.style.setProperty('--progress', '0');
            bubbles.style.setProperty('--progress', '0');
            setTimeout(() => {
                overlay.classList.remove('active', 'fade-in');
            }, 200);
            apexProgressRAF = null;
        }
    }

    apexProgressRAF = requestAnimationFrame(tick);
}

function stopApexProgress() {
    if (apexProgressRAF) {
        cancelAnimationFrame(apexProgressRAF);
        apexProgressRAF = null;
    }
    const overlay = document.getElementById('apex-progress-overlay');
    overlay.classList.add('fade-out');
    overlay.classList.remove('fade-in');
    setTimeout(() => {
        overlay.classList.remove('active', 'fade-out');
        // Hide NUI body again if no shop/boss/drawtext is open
        const app = document.getElementById('app');
        const boss = document.getElementById('boss-app');
        const drawtext = document.getElementById('ql-drawtext');
        const shopVisible = app && app.style.display !== 'none' && !app.classList.contains('hidden');
        const bossVisible = boss && !boss.classList.contains('hidden');
        const drawtextVisible = drawtext && drawtext.classList.contains('active');
        if (!shopVisible && !bossVisible && !drawtextVisible) {
            document.body.style.display = 'none';
        }
    }, 200);
}

// ══════════════════════════════════════════════════════
// VIEW SWITCHING
// ══════════════════════════════════════════════════════
function showView(view) {
    $catView.classList.add('hidden');
    $catGridView.classList.add('hidden');
    $prodView.classList.add('hidden');

    const pageIndex = view === 'landing' ? 0 : view === 'grid' ? 1 : 2;

    if (view === 'landing') {
        $header.classList.remove('hidden');
        $footer.classList.remove('hidden');
        $catView.classList.remove('hidden');
    } else if (view === 'grid') {
        $header.classList.remove('hidden');
        $footer.classList.remove('hidden');
        $catGridView.classList.remove('hidden');
    } else {
        $header.classList.add('hidden');
        $footer.classList.add('hidden');
        $prodView.classList.remove('hidden');
        if ($searchInput) $searchInput.value = '';
    }

    updatePageDots(pageIndex);
}

function updatePageDots(activeIndex) {
    $dots.innerHTML = '';
    for (let i = 0; i < 3; i++) {
        const dot = document.createElement('div');
        dot.className = i === activeIndex ? 'dot-active' : 'dot-inactive';
        $dots.appendChild(dot);
    }
}

// ══════════════════════════════════════════════════════
// RENDER CATEGORIES (horizontal scroll - landing)
// ══════════════════════════════════════════════════════
function renderCategories() {
    const itemNames = shopData.items.map(i => i.label).join(', ');
    const desc = itemNames || 'Browse our full collection of products.';

    const tile = document.createElement('div');
    tile.className = 'category-tile';
    tile.innerHTML = `
        <div class="glass-card category-inner">
            <div class="top-line"></div>
            <div class="cat-icon-wrap">
                <span class="material-symbols-outlined">storefront</span>
            </div>
            <h3 class="cat-title">${esc(shopData.shopLabel)}</h3>
            <p class="cat-desc">${esc(desc)}</p>
            <div class="browse-badge">
                <span>${t('nui_browse_shop')}</span>
                <span class="material-symbols-outlined">arrow_forward</span>
            </div>
        </div>
    `;
    tile.querySelector('.browse-badge').addEventListener('click', () => showView('grid'));

    $catCont.innerHTML = '';
    $catCont.appendChild(tile);
}

function makeBrandTile() {
    const div = document.createElement('div');
    div.className = 'category-tile brand-tile';
    div.innerHTML = `
        <div class="glass-card category-inner">
            <h3 class="brand-text">24/7</h3>
            <p class="brand-sub">MARKET</p>
        </div>
    `;
    return div;
}

// ══════════════════════════════════════════════════════
// RENDER CATEGORY GRID (page 2)
// ══════════════════════════════════════════════════════
function renderCatGrid() {
    const frag = document.createDocumentFragment();

    shopData.categories.forEach(cat => {
        const card = document.createElement('div');
        card.className = 'cg-card';
        card.innerHTML = `
            <div class="cg-icon">
                <span class="material-symbols-outlined">${esc(cat.icon)}</span>
            </div>
            <h3 class="cg-name">${esc(cat.label)}</h3>
            <p class="cg-desc">${esc(cat.description)}</p>
        `;
        card.addEventListener('click', () => openCategory(cat));
        frag.appendChild(card);
    });

    $catGrid.innerHTML = '';
    $catGrid.appendChild(frag);
}

// ══════════════════════════════════════════════════════
// OPEN CATEGORY → PRODUCT VIEW
// ══════════════════════════════════════════════════════
function openCategory(cat) {
    currentCategory = cat.id;
    activeTab = cat.id;
    updateBrandTitle();
    renderTabs();
    renderItems();
    renderCartItems();
    updateBalanceUI();
    showView('products');
    post('getMoney');
}

function updateBrandTitle() {
    const label = shopData.shopLabel || '24/7 Market';
    const parts = label.split(' ');
    if (parts.length >= 2) {
        $prodTitle.innerHTML = `${esc(parts[0])} <em>${esc(parts.slice(1).join(' '))}</em>`;
    } else {
        $prodTitle.innerHTML = esc(label);
    }
}

// ══════════════════════════════════════════════════════
// CATEGORY TABS
// ══════════════════════════════════════════════════════
function renderTabs() {
    const frag = document.createDocumentFragment();

    // "All Products" tab
    const allTab = document.createElement('button');
    allTab.className = 'prod-tab' + (activeTab === 'all' ? ' active' : '');
    allTab.textContent = t('nui_all_products');
    allTab.addEventListener('click', () => switchTab('all'));
    frag.appendChild(allTab);

    // Category tabs
    shopData.categories.forEach(cat => {
        const tab = document.createElement('button');
        tab.className = 'prod-tab' + (activeTab === cat.id ? ' active' : '');
        tab.textContent = cat.label;
        tab.addEventListener('click', () => switchTab(cat.id));
        frag.appendChild(tab);
    });

    $prodTabs.innerHTML = '';
    $prodTabs.appendChild(frag);
}

function switchTab(tabId) {
    activeTab = tabId;
    currentCategory = tabId === 'all' ? null : tabId;
    renderTabs();
    renderItems();
}

// ══════════════════════════════════════════════════════
// RENDER ITEMS (product grid)
// ══════════════════════════════════════════════════════
function sortItems(items) {
    switch (currentSort) {
        case 'price-asc':  return items.slice().sort((a, b) => a.price - b.price);
        case 'price-desc': return items.slice().sort((a, b) => b.price - a.price);
        case 'name-asc':   return items.slice().sort((a, b) => a.label.localeCompare(b.label));
        case 'name-desc':  return items.slice().sort((a, b) => b.label.localeCompare(a.label));
        default:           return items;
    }
}

function renderItems(filter = '') {
    let items = shopData.items.filter(i => {
        if (currentCategory && i.category !== currentCategory) return false;
        if (filter && !i.label.toLowerCase().includes(filter.toLowerCase())) return false;
        return true;
    });

    items = sortItems(items);

    if (items.length === 0) {
        $itemsGrid.innerHTML = `
            <div class="empty-state">
                <span class="material-symbols-outlined">inventory_2</span>
                <p>${t('nui_no_items_found')}</p>
            </div>
        `;
        return;
    }

    const frag = document.createDocumentFragment();

    items.forEach(item => {
        const cartItem = cart.find(c => c.name === item.name);
        const qty = cartItem ? cartItem.count : 0;
        const imgSrc = item.image || `nui://ox_inventory/web/images/${item.name}.png`;
        const isManaged = shopData.managed;
        const hasStock = item.stock !== null && item.stock !== undefined;
        const outOfStock = isManaged && hasStock && item.stock <= 0;

        const card = document.createElement('div');
        card.className = 'item-card' + (outOfStock ? ' out-of-stock' : '');
        card.innerHTML = `
            <div class="item-image-area">
                <img class="item-inv-img" src="${esc(imgSrc)}" alt="${esc(item.label)}" onerror="this.style.display='none';this.nextElementSibling.style.display='flex';" />
                <div class="item-icon-circle" style="display:none;">
                    <span class="material-symbols-outlined">${esc(item.icon)}</span>
                </div>
                ${qty > 0 ? `<div class="cart-tag">x${qty}</div>` : ''}
                ${outOfStock ? `<div class="item-oos-label">${t('nui_out_of_stock_badge')}</div>` : ''}
                ${isManaged && hasStock && !outOfStock ? `<div class="item-stock-badge">${item.stock} left</div>` : ''}
            </div>
            <h3 class="item-label">${esc(item.label)}</h3>
            <p class="item-desc">${esc(item.description)}</p>
            <div class="item-footer">
                <span class="price-value">$${item.price}</span>
                <button class="btn-add" data-item="${esc(item.name)}" ${outOfStock ? 'disabled' : ''}>
                    <span class="material-symbols-outlined">${outOfStock ? 'block' : 'shopping_cart'}</span>
                </button>
            </div>
        `;

        if (!outOfStock) {
            card.querySelector('.btn-add').addEventListener('click', (e) => {
                e.stopPropagation();
                addToCart(item);
            });
        }

        frag.appendChild(card);
    });

    $itemsGrid.innerHTML = '';
    $itemsGrid.appendChild(frag);
}

// ══════════════════════════════════════════════════════
// CART LOGIC
// ══════════════════════════════════════════════════════
function addToCart(item) {
    // Check stock limit for managed shops
    if (shopData.managed && item.stock !== null && item.stock !== undefined) {
        const existing = cart.find(c => c.name === item.name);
        const currentInCart = existing ? existing.count : 0;
        if (currentInCart >= item.stock) {
            showToast(`${item.label} — ${t('nui_low_stock_only')}: ${item.stock}`, 'error');
            return;
        }
    }

    const existing = cart.find(c => c.name === item.name);
    if (existing) {
        existing.count++;
        patchCartRowQty(item.name, existing.count);
    } else {
        cart.push({ name: item.name, label: item.label, price: item.price, icon: item.icon, image: item.image, count: 1 });
        renderCartItems();
    }
    updateCartState();
    updateCartTags();
    showToast(`${item.label} ${t('nui_added')}`, 'success');
}

function removeFromCart(name) {
    cart = cart.filter(c => c.name !== name);
    updateCartState();
    renderCartItems();
    updateCartTags();
}

function updateCartQty(name, delta) {
    const item = cart.find(c => c.name === name);
    if (!item) return;

    // Check stock limit when incrementing
    if (delta > 0 && shopData.managed) {
        const shopItem = shopData.items.find(i => i.name === name);
        if (shopItem && shopItem.stock !== null && shopItem.stock !== undefined) {
            if (item.count + delta > shopItem.stock) {
                showToast(`${t('nui_low_stock_only')}: ${shopItem.stock}`, 'error');
                return;
            }
        }
    }

    item.count += delta;
    if (item.count <= 0) return removeFromCart(name);
    updateCartState();
    patchCartRowQty(name, item.count);
    updateCartTags();
}

// Patch only the qty text on a cart row (no full re-render)
function patchCartRowQty(name, qty) {
    const rows = $cartItems.querySelectorAll('.cart-row');
    rows.forEach(row => {
        if (row.dataset.name === name) {
            const qtyEl = row.querySelector('.qty-count');
            if (qtyEl) qtyEl.textContent = qty;
        }
    });
}

function clearCart() {
    cart = [];
    updateCartState();
    renderCartItems();
    updateCartTags();
}

// Update only the cart badges on item cards (no full re-render)
function updateCartTags() {
    if (!$itemsGrid) return;
    const cards = $itemsGrid.querySelectorAll('.item-card');
    cards.forEach(card => {
        const btn = card.querySelector('.btn-add');
        if (!btn) return;
        const name = btn.dataset.item;
        const cartItem = cart.find(c => c.name === name);
        const qty = cartItem ? cartItem.count : 0;
        const area = card.querySelector('.item-image-area');
        const existingTag = area.querySelector('.cart-tag');

        if (qty > 0) {
            if (existingTag) {
                existingTag.textContent = 'x' + qty;
            } else {
                const tag = document.createElement('div');
                tag.className = 'cart-tag';
                tag.textContent = 'x' + qty;
                area.appendChild(tag);
            }
        } else if (existingTag) {
            existingTag.remove();
        }
    });
}

function getCartSubtotal() {
    return cart.reduce((sum, c) => sum + c.price * c.count, 0);
}

function getCartCount() {
    return cart.reduce((sum, c) => sum + c.count, 0);
}

function updateCartState() {
    const subtotal = getCartSubtotal();
    const tax = subtotal * TAX_RATE;
    const total = subtotal + tax;

    if ($cartSub) $cartSub.textContent = '$' + subtotal.toFixed(2);
    if ($cartTax) $cartTax.textContent = '$' + tax.toFixed(2);
    if ($cartTotal) $cartTotal.textContent = '$' + total.toFixed(2);
    if ($cartCount) $cartCount.textContent = getCartCount() + ' ' + t('nui_items');
    if ($btnCheckout) $btnCheckout.disabled = getCartCount() === 0 || purchasing;
}

// ══════════════════════════════════════════════════════
// RENDER CART ITEMS (sidebar)
// ══════════════════════════════════════════════════════
function renderCartItems() {
    updateCartState();

    if (cart.length === 0) {
        $cartItems.innerHTML = `
            <div class="cart-empty">
                <span class="material-symbols-outlined">remove_shopping_cart</span>
                <p>${t('nui_empty_cart')}</p>
            </div>
        `;
        return;
    }

    const frag = document.createDocumentFragment();

    cart.forEach(item => {
        const imgSrc = item.image || `nui://ox_inventory/web/images/${item.name}.png`;
        const row = document.createElement('div');
        row.className = 'cart-row';
        row.dataset.name = item.name;
        row.innerHTML = `
            <div class="cart-row-icon">
                <img src="${esc(imgSrc)}" alt="" style="width:24px;height:24px;object-fit:contain;" onerror="this.style.display='none';this.nextElementSibling.style.display='inline';" />
                <span class="material-symbols-outlined" style="display:none;">${esc(item.icon)}</span>
            </div>
            <div class="cart-row-info">
                <p class="name">${esc(item.label)}</p>
                <p class="each">$${item.price.toFixed(2)}</p>
            </div>
            <div class="qty-controls">
                <button class="qty-btn qty-plus"><span class="material-symbols-outlined">add</span></button>
                <span class="qty-count">${item.count}</span>
                <button class="qty-btn qty-minus"><span class="material-symbols-outlined">remove</span></button>
            </div>
        `;
        row.querySelector('.qty-minus').addEventListener('click', () => updateCartQty(item.name, -1));
        row.querySelector('.qty-plus').addEventListener('click', () => updateCartQty(item.name, 1));
        frag.appendChild(row);
    });

    $cartItems.innerHTML = '';
    $cartItems.appendChild(frag);
}

// ══════════════════════════════════════════════════════
// BALANCE UI
// ══════════════════════════════════════════════════════
function updateBalanceUI() {
    if ($balCash) $balCash.textContent = '$' + playerMoney.cash.toLocaleString();
    if ($balBank) $balBank.textContent = '$' + playerMoney.bank.toLocaleString();
}

// ══════════════════════════════════════════════════════
// PAYMENT TOGGLE
// ══════════════════════════════════════════════════════
function setupPaymentToggle() {
    const btns = $payToggle.querySelectorAll('.payment-btn');
    if (shopData.payment === 'cash') {
        btns[1].style.display = 'none';
        selectedPayment = 'cash';
    } else if (shopData.payment === 'bank') {
        btns[0].style.display = 'none';
        selectedPayment = 'bank';
    } else {
        btns[0].style.display = '';
        btns[1].style.display = '';
        selectedPayment = 'cash';
    }
    updatePaymentUI();
}

function updatePaymentUI() {
    $payToggle.querySelectorAll('.payment-btn').forEach(btn => {
        btn.classList.toggle('active', btn.dataset.type === selectedPayment);
    });
}

$payToggle.querySelectorAll('.payment-btn').forEach(btn => {
    btn.addEventListener('click', () => {
        selectedPayment = btn.dataset.type;
        updatePaymentUI();
    });
});

// ══════════════════════════════════════════════════════
// PURCHASE
// ══════════════════════════════════════════════════════
async function doPurchase() {
    if (cart.length === 0 || purchasing) return;
    purchasing = true;
    $btnCheckout.disabled = true;
    $btnCheckout.innerHTML = `<span class="material-symbols-outlined">hourglass_top</span> ${t('nui_processing')}`;

    const items = cart.map(c => ({ name: c.name, count: c.count }));
    const totalPaid = cart.reduce((s, c) => s + c.price * c.count, 0);
    const tax = totalPaid * TAX_RATE;
    const grandTotal = totalPaid + tax;
    const result = await post('purchase', { items, paymentType: selectedPayment });

    if (result && result.success) {
        // Update local stock counts for managed shops
        if (shopData.managed) {
            cart.forEach(c => {
                const shopItem = shopData.items.find(i => i.name === c.name);
                if (shopItem && shopItem.stock !== null && shopItem.stock !== undefined) {
                    shopItem.stock = Math.max(0, shopItem.stock - c.count);
                }
            });
        }
        // Show payment success page
        showSuccessPage(grandTotal);
        cart = [];
        updateCartState();
        renderCartItems();
        updateCartTags();
        renderItems($searchInput ? $searchInput.value : '');
        post('getMoney');
    } else {
        showToast(result?.message || t('nui_purchase_failed'), 'error');
    }

    purchasing = false;
    $btnCheckout.disabled = cart.length === 0;
    $btnCheckout.innerHTML = `<span class="material-symbols-outlined">shopping_cart_checkout</span> ${t('nui_purchase_items')}`;
}

function showSuccessPage(amount) {
    const txid = '#' + Math.random().toString(36).substring(2, 7).toUpperCase();
    const shopName = shopData.shopLabel || '24/7 Market';
    $('success-shop-name').textContent = 'FIVEM ' + shopName.toUpperCase();
    $('success-txid').textContent = txid;
    $('success-method').textContent = selectedPayment === 'bank' ? t('nui_bank_transfer') : t('nui_cash');
    $('success-amount').textContent = '$' + amount.toFixed(2);
    $('success-overlay').classList.remove('hidden');
}

function closeSuccessPage() {
    $('success-overlay').classList.add('hidden');
}

// ══════════════════════════════════════════════════════
// INVOICE (store_invoice item use)
// ══════════════════════════════════════════════════════
function showInvoice(data) {
    $('invoice-shop').textContent = data.shop || '24/7 Market';
    $('invoice-player').textContent = data.player || 'Unknown';
    $('invoice-date').textContent = data.date || '-';
    $('invoice-txid').textContent = data.txid || '#00000';
    $('invoice-total').textContent = '$' + (data.total || 0).toFixed(2);

    const $items = $('invoice-items');
    const frag = document.createDocumentFragment();
    (data.items || []).forEach(item => {
        const row = document.createElement('div');
        row.className = 'invoice-item-row';
        row.innerHTML = `
            <img class="invoice-item-img" src="nui://ox_inventory/web/images/${esc(item.name)}.png" alt="" onerror="this.style.display='none';" />
            <span class="invoice-item-name">${esc(item.label)}</span>
            <span class="invoice-item-qty">x${item.count}</span>
            <span class="invoice-item-price">$${(item.price * item.count).toFixed(2)}</span>
        `;
        frag.appendChild(row);
    });
    $items.innerHTML = '';
    $items.appendChild(frag);

    // Show body but hide the tablet so only invoice is visible
    document.body.style.display = 'flex';
    $('app').style.display = 'none';
    $('invoice-overlay').classList.remove('hidden');
}

function closeInvoice() {
    $('invoice-overlay').classList.add('hidden');
    $('app').style.display = '';
    document.body.style.display = 'none';
    post('closeInvoice');
}

// ══════════════════════════════════════════════════════
// PURCHASE HISTORY
// ══════════════════════════════════════════════════════
function openHistory() {
    post('getHistory');
    $histOverlay.classList.remove('hidden');
}

function closeHistory() {
    $histOverlay.classList.add('hidden');
}

function renderHistory() {
    if (purchaseHistory.length === 0) {
        $histList.innerHTML = `
            <div class="history-empty">
                <span class="material-symbols-outlined">receipt_long</span>
                <p>${t('nui_no_history')}</p>
            </div>
        `;
        return;
    }

    const frag = document.createDocumentFragment();
    purchaseHistory.forEach(entry => {
        const row = document.createElement('div');
        row.className = 'history-row';
        row.innerHTML = `
            <div class="history-row-icon">
                <img src="nui://ox_inventory/web/images/${esc(entry.name)}.png" alt="" style="width:24px;height:24px;object-fit:contain;" onerror="this.style.display='none';this.nextElementSibling.style.display='inline';" />
                <span class="material-symbols-outlined" style="display:none;">${esc(entry.icon || 'shopping_bag')}</span>
            </div>
            <div class="history-row-info">
                <p class="h-name">${esc(entry.label)}</p>
                <p class="h-date">${esc(entry.date || '')}</p>
            </div>
            <span class="history-row-qty">x${entry.count}</span>
            <span class="history-row-price">$${(entry.price * entry.count).toFixed(2)}</span>
        `;
        frag.appendChild(row);
    });

    $histList.innerHTML = '';
    $histList.appendChild(frag);
}

// ══════════════════════════════════════════════════════
// TOAST NOTIFICATIONS
// ══════════════════════════════════════════════════════
function showToast(message, type = 'info') {
    const icons = { success: 'check_circle', error: 'error', info: 'info' };
    const toast = document.createElement('div');
    toast.className = `toast toast-${type}`;
    toast.innerHTML = `
        <span class="material-symbols-outlined">${icons[type] || icons.info}</span>
        <span>${esc(message)}</span>
    `;
    $toasts.appendChild(toast);
    setTimeout(() => toast.remove(), 3000);
}

// ══════════════════════════════════════════════════════
// XSS ESCAPE UTILITY
// ══════════════════════════════════════════════════════
function esc(str) {
    const d = document.createElement('div');
    d.textContent = str;
    return d.innerHTML;
}

// ══════════════════════════════════════════════════════
// EVENT LISTENERS
// ══════════════════════════════════════════════════════
$('btn-close').addEventListener('click', () => post('close'));
$('btn-grid-back').addEventListener('click', () => showView('landing'));
$('btn-prod-back').addEventListener('click', () => showView('grid'));
$('btn-checkout').addEventListener('click', doPurchase);
$('btn-clear-cart').addEventListener('click', clearCart);
$('btn-profile').addEventListener('click', openHistory);
$('btn-history-close').addEventListener('click', closeHistory);
$('btn-exit-shop').addEventListener('click', () => post('close'));
$('btn-success-back').addEventListener('click', closeSuccessPage);
$('btn-success-close').addEventListener('click', () => { closeSuccessPage(); post('close'); });
$('btn-invoice-close').addEventListener('click', closeInvoice);
$('invoice-overlay').addEventListener('click', (e) => { if (e.target === $('invoice-overlay')) closeInvoice(); });
$histOverlay.addEventListener('click', (e) => {
    if (e.target === $histOverlay) closeHistory();
});

// Sort dropdown
const $sortBtn = $('prod-sort');
const $sortDropdown = $('sort-dropdown');
const $sortLabel = $('sort-label');
const sortLabels = {
    'default': () => 'Sort: ' + t('nui_sort_default'),
    'price-asc': () => t('nui_sort_price_asc'),
    'price-desc': () => t('nui_sort_price_desc'),
    'name-asc': () => t('nui_sort_name_asc'),
    'name-desc': () => t('nui_sort_name_desc'),
};

$sortBtn.addEventListener('click', (e) => {
    e.stopPropagation();
    $sortDropdown.classList.toggle('hidden');
});

$sortDropdown.querySelectorAll('.sort-option').forEach(opt => {
    opt.addEventListener('click', (e) => {
        e.stopPropagation();
        currentSort = opt.dataset.sort;
        const fn = sortLabels[currentSort]; $sortLabel.textContent = fn ? fn() : 'Sort: ' + t('nui_sort_default');
        $sortDropdown.querySelectorAll('.sort-option').forEach(o => o.classList.remove('active'));
        opt.classList.add('active');
        $sortDropdown.classList.add('hidden');
        renderItems($searchInput ? $searchInput.value : '');
    });
});

document.addEventListener('click', () => {
    if ($sortDropdown && !$sortDropdown.classList.contains('hidden')) {
        $sortDropdown.classList.add('hidden');
    }
});

// Debounced search
if ($searchInput) {
    $searchInput.addEventListener('input', (e) => {
        clearTimeout(searchTimeout);
        searchTimeout = setTimeout(() => renderItems(e.target.value), 150);
    });
}

// ══════════════════════════════════════════════════════
// BOSS MENU
// ══════════════════════════════════════════════════════
let bossMenuOpen = false;
let bossCurrentPage = 'dashboard';
const bossPages = [
    { id: 'dashboard', labelKey: 'nui_dashboard', icon: 'dashboard' },
    { id: 'stock', labelKey: 'nui_stock_management', icon: 'inventory_2' },
    { id: 'orders', labelKey: 'nui_order_history', icon: 'receipt_long' },
    { id: 'analytics', labelKey: 'nui_analytics', icon: 'monitoring' },
    { id: 'funds', labelKey: 'nui_funds', icon: 'account_balance_wallet' },
    { id: 'employees', labelKey: 'nui_employees', icon: 'badge' },
    { id: 'profile', labelKey: 'nui_profile', icon: 'person' },
];
let bossData = {
    dashboard: null, stock: [], orders: [], orderPages: 1, orderPage: 1,
    analytics: null, funds: null, employees: [], profile: null,
};
let bossIsEmployee = false;
let bossEmployeePermissions = {};

const $bossApp = $('boss-app');
const $bossGate = $('boss-gate');
const $bossLayout = $('boss-layout');
const $bossNav = $('boss-sidebar-nav');
const $bossContent = $('boss-content');

function bossHandleOpen(data) {
    if (data.locale) L = data.locale;
    bossIsEmployee = data.isEmployee || false;
    bossEmployeePermissions = data.employeePermissions || {};
    $('app').style.display = 'none';
    $bossApp.classList.remove('hidden');
    document.body.style.display = 'flex';
    bossMenuOpen = true;

    if (data.page === 'gate') {
        showBossGate(data);
    } else {
        bossData.dashboard = data.dashboard;
        showBossLayout('dashboard');
    }
}

function bossHandleClose() {
    $bossApp.classList.add('hidden');
    $('app').style.display = '';
    document.body.style.display = 'none';
    bossMenuOpen = false;
    bossIsEmployee = false;
    bossEmployeePermissions = {};
}

function showBossGate(data) {
    $bossGate.classList.remove('hidden');
    $bossLayout.classList.add('hidden');
    $('boss-gate-lifetime-price').textContent = '$' + (data.lifetimePrice || 50000).toLocaleString();
    $('boss-gate-rental-price').textContent = '$' + (data.rentalPrice || 10000).toLocaleString();
}

function showBossLayout(page) {
    $bossGate.classList.add('hidden');
    $bossLayout.classList.remove('hidden');
    renderBossSidebar();
    switchBossPage(page || 'dashboard');
}

function renderBossSidebar() {
    $bossNav.innerHTML = '';
    const visiblePages = bossIsEmployee
        ? bossPages.filter(p => {
            // Employees always see dashboard and stock (for restock)
            if (p.id === 'dashboard' || p.id === 'stock') return true;
            // Orders visible to all employees
            if (p.id === 'orders') return true;
            // Funds only for owner
            if (p.id === 'funds') return false;
            // Employees page: visible if hire or fire permission
            if (p.id === 'employees') return bossEmployeePermissions['hire'] || bossEmployeePermissions['fire'];
            // Profile visible to all
            if (p.id === 'profile') return true;
            // Analytics visible to all
            if (p.id === 'analytics') return true;
            return false;
        })
        : bossPages;

    visiblePages.forEach(p => {
        const item = document.createElement('div');
        item.className = 'boss-nav-item' + (p.id === bossCurrentPage ? ' active' : '');
        item.innerHTML = `<span class="material-symbols-outlined">${p.icon}</span><span>${t(p.labelKey)}</span>`;
        item.addEventListener('click', () => switchBossPage(p.id));
        $bossNav.appendChild(item);
    });
}

const bossPageMeta = {
    dashboard:  { titleKey: 'nui_dashboard',        subtitleKey: 'nui_dashboard_desc' },
    stock:      { titleKey: 'nui_stock_management',  subtitleKey: 'nui_stock_management_desc' },
    orders:     { titleKey: 'nui_order_history',     subtitleKey: 'nui_order_history_desc' },
    analytics:  { titleKey: 'nui_analytics',         subtitleKey: 'nui_analytics_desc' },
    funds:      { titleKey: 'nui_funds',             subtitleKey: 'nui_funds_desc' },
    employees:  { titleKey: 'nui_employees',         subtitleKey: 'nui_employees_desc' },
    profile:    { titleKey: 'nui_profile',           subtitleKey: 'nui_profile_desc' },
};

function switchBossPage(pageId) {
    bossCurrentPage = pageId;
    renderBossSidebar();

    // Update topbar
    const meta = bossPageMeta[pageId] || {};
    const titleEl = document.getElementById('boss-topbar-title');
    const subEl = document.getElementById('boss-topbar-subtitle');
    if (titleEl) titleEl.textContent = meta.titleKey ? t(meta.titleKey) : pageId;
    if (subEl) subEl.textContent = meta.subtitleKey ? t(meta.subtitleKey) : '';

    // All pages manage their own scroll via flex layout
    $bossContent.classList.add('no-scroll');

    switch (pageId) {
        case 'dashboard':
            if (bossData.dashboard) renderBossDashboard();
            else post('bossGetDashboard');
            break;
        case 'stock':
            post('bossGetStock');
            break;
        case 'orders':
            post('bossGetOrders', { page: 1 });
            break;
        case 'analytics':
            post('bossGetAnalytics', { period: '7d' });
            break;
        case 'funds':
            post('bossGetFunds');
            break;
        case 'employees':
            post('bossGetEmployees');
            break;
        case 'profile':
            post('bossGetProfile');
            break;
    }
}

// ── Dashboard ──
function renderBossDashboard() {
    const d = bossData.dashboard;
    if (!d) { $bossContent.innerHTML = `<p style="color:var(--text-dim);padding:2rem;">${t('nui_loading')}</p>`; return; }

    const stockPct = d.stockMax > 0 ? Math.round(d.stockQty / d.stockMax * 100) : 0;

    $bossContent.innerHTML = `
        <div class="boss-fullpage">
        <div class="boss-kpi-grid">
            <div class="boss-kpi-card">
                <div class="boss-kpi-glow" style="background:var(--primary)"></div>
                <div class="boss-kpi-icon" style="background:rgba(249,115,22,0.15);color:var(--primary)">
                    <span class="material-symbols-outlined">payments</span>
                </div>
                <div class="boss-kpi-label">${t('nui_total_sales_kpi')}</div>
                <div class="boss-kpi-value">$${(d.totalSales||0).toLocaleString()}</div>
                <div class="boss-kpi-bar"><div class="boss-kpi-bar-fill" style="width:75%;background:var(--primary)"></div></div>
            </div>
            <div class="boss-kpi-card">
                <div class="boss-kpi-glow" style="background:#258cf4"></div>
                <div class="boss-kpi-icon" style="background:rgba(37,140,244,0.15);color:#258cf4">
                    <span class="material-symbols-outlined">inventory</span>
                </div>
                <div class="boss-kpi-label">${t('nui_stock_levels_kpi')}</div>
                <div class="boss-kpi-value">${(d.stockQty||0).toLocaleString()} ${t('nui_units')}</div>
                <div class="boss-kpi-bar"><div class="boss-kpi-bar-fill" style="width:${stockPct}%;background:#258cf4"></div></div>
            </div>
            <div class="boss-kpi-card">
                <div class="boss-kpi-glow" style="background:#a855f7"></div>
                <div class="boss-kpi-icon" style="background:rgba(168,85,247,0.15);color:#a855f7">
                    <span class="material-symbols-outlined">groups</span>
                </div>
                <div class="boss-kpi-label">${t('nui_employee_count')}</div>
                <div class="boss-kpi-value">${d.employeeCount||0}</div>
                <div class="boss-kpi-bar"><div class="boss-kpi-bar-fill" style="width:${Math.min((d.employeeCount||0)*10,100)}%;background:#a855f7"></div></div>
            </div>
            <div class="boss-kpi-card">
                <div class="boss-kpi-glow" style="background:var(--green)"></div>
                <div class="boss-kpi-icon" style="background:rgba(52,211,153,0.15);color:var(--green)">
                    <span class="material-symbols-outlined">trending_up</span>
                </div>
                <div class="boss-kpi-label">${t('nui_avg_transaction')}</div>
                <div class="boss-kpi-value">$${(d.avgTransaction||0).toLocaleString()}</div>
                <div class="boss-kpi-bar"><div class="boss-kpi-bar-fill" style="width:60%;background:var(--green)"></div></div>
            </div>
        </div>

        <div class="boss-grid-2col">
            <div class="boss-section">
                <div class="boss-section-header"><h3>${t('nui_critical_stock')}</h3></div>
                <div class="boss-section-body">
                    <table class="boss-table">
                        <thead><tr><th>${t('nui_col_item')}</th><th>${t('nui_col_qty')}</th><th>${t('nui_status')}</th><th style="text-align:right">${t('nui_price')}</th></tr></thead>
                        <tbody id="boss-dash-stock"></tbody>
                    </table>
                </div>
            </div>
            <div class="boss-section">
                <div class="boss-section-header"><h3>${t('nui_recent_activity')}</h3></div>
                <div class="boss-section-body">
                    <div class="boss-activity-list" id="boss-dash-activity"></div>
                </div>
            </div>
        </div>

        <div class="boss-section">
            <div class="boss-section-header"><h3>${t('nui_revenue_7d')}</h3></div>
            <div class="boss-section-body">
                <div class="boss-chart-wrap" id="boss-dash-chart"></div>
            </div>
        </div>
        </div>
    `;

    // Critical stock
    const stockTbody = document.getElementById('boss-dash-stock');
    if (d.criticalStock && d.criticalStock.length > 0) {
        stockTbody.innerHTML = d.criticalStock.map(s => {
            const pct = s.max_quantity > 0 ? (s.quantity / s.max_quantity * 100) : 0;
            const badge = pct <= 10 ? 'critical' : 'low';
            return `<tr>
                <td><div class="td-name"><div class="td-icon"><span class="material-symbols-outlined">${esc(s.icon||'inventory_2')}</span></div>${esc(s.label)}</div></td>
                <td>${s.quantity} / ${s.max_quantity}</td>
                <td><span class="boss-badge boss-badge-${badge}">${badge}</span></td>
                <td style="text-align:right;font-weight:700;color:var(--text)">$${(s.price||0).toLocaleString()}</td>
            </tr>`;
        }).join('');
    } else {
        stockTbody.innerHTML = `<tr><td colspan="4" style="text-align:center;color:var(--text-dim);padding:1.5rem">${t('nui_stock_healthy')}</td></tr>`;
    }

    // Activity
    const actDiv = document.getElementById('boss-dash-activity');
    if (d.activity && d.activity.length > 0) {
        const actIcons = { purchase: 'sell', restock: 'local_shipping', hire: 'person_add', fire: 'person_remove', deposit: 'savings', withdraw: 'payments', price_change: 'price_change', rental_expired: 'event_busy' };
        const actColors = { purchase: 'var(--primary)', restock: '#258cf4', hire: 'var(--green)', fire: 'var(--red)', deposit: 'var(--green)', withdraw: 'var(--amber)', price_change: '#a855f7', rental_expired: 'var(--red)' };
        actDiv.innerHTML = d.activity.map(a => `
            <div class="boss-activity-item">
                <div class="boss-activity-dot" style="background:${actColors[a.type]||'var(--primary)'}20">
                    <span class="material-symbols-outlined" style="color:${actColors[a.type]||'var(--primary)'}">${actIcons[a.type]||'info'}</span>
                </div>
                <div>
                    <div class="boss-activity-text">${esc(a.message)}</div>
                    <div class="boss-activity-date">${esc(a.date||'')}</div>
                </div>
            </div>
        `).join('');
    } else {
        actDiv.innerHTML = `<div style="text-align:center;color:var(--text-dim);padding:1.5rem">${t('nui_no_activity')}</div>`;
    }

    // Revenue chart
    renderBossBarChart(document.getElementById('boss-dash-chart'), d.revenueChart || []);
}

function renderBossBarChart(container, data) {
    if (!container) return;
    if (data.length === 0) {
        container.innerHTML = `<div style="width:100%;height:100%;display:flex;align-items:center;justify-content:center;color:var(--text-dim)">${t('nui_no_revenue_data')}</div>`;
        return;
    }

    const days = ['Sun','Mon','Tue','Wed','Thu','Fri','Sat'];
    const values = data.map(d => d.revenue || 0);
    const maxVal = Math.max(...values, 1);
    const uid = container.id || 'c' + Math.random().toString(36).slice(2, 6);

    // SVG dimensions
    const W = 600, H = 280;
    const pad = { t: 20, r: 20, b: 32, l: 45 };
    const cW = W - pad.l - pad.r, cH = H - pad.t - pad.b;

    // Y-axis ticks (nice rounded values)
    const tickCount = 5;
    const gridSvg = [];
    for (let i = 0; i <= tickCount; i++) {
        const val = Math.round(maxVal * i / tickCount);
        const y = pad.t + cH - (i / tickCount) * cH;
        gridSvg.push(`<line x1="${pad.l}" y1="${y}" x2="${W - pad.r}" y2="${y}" stroke="rgba(255,255,255,0.06)" stroke-width="1"/>`);
        const label = val >= 1000 ? '$' + (val / 1000).toFixed(1) + 'k' : '$' + val;
        gridSvg.push(`<text x="${pad.l - 6}" y="${y + 3.5}" fill="rgba(255,255,255,0.3)" font-size="9" text-anchor="end" font-family="Inter,sans-serif">${label}</text>`);
    }
    // X-axis baseline
    gridSvg.push(`<line x1="${pad.l}" y1="${pad.t + cH}" x2="${W - pad.r}" y2="${pad.t + cH}" stroke="rgba(255,255,255,0.1)" stroke-width="1"/>`);
    // Y-axis baseline
    gridSvg.push(`<line x1="${pad.l}" y1="${pad.t}" x2="${pad.l}" y2="${pad.t + cH}" stroke="rgba(255,255,255,0.06)" stroke-width="1"/>`);


    // Data points
    const pts = values.map((v, i) => ({
        x: pad.l + (data.length === 1 ? cW / 2 : (i / (data.length - 1)) * cW),
        y: pad.t + cH - (v / maxVal) * cH,
    }));

    // X-axis labels
    const xLabels = data.map((d, i) => {
        const dayName = d.day ? days[new Date(d.day + 'T00:00:00').getDay()] ?? d.day.slice(-2) : '?';
        return `<text x="${pts[i].x}" y="${H - 6}" fill="rgba(255,255,255,0.3)" font-size="9" text-anchor="middle" font-family="Inter,sans-serif">${dayName}</text>`;
    });

    // Smooth bezier path (Catmull-Rom spline)
    let linePath;
    if (pts.length === 1) {
        linePath = `M ${pts[0].x},${pts[0].y} L ${pts[0].x},${pts[0].y}`;
    } else if (pts.length === 2) {
        linePath = `M ${pts[0].x},${pts[0].y} L ${pts[1].x},${pts[1].y}`;
    } else {
        linePath = `M ${pts[0].x},${pts[0].y}`;
        for (let i = 0; i < pts.length - 1; i++) {
            const p0 = pts[Math.max(0, i - 1)];
            const p1 = pts[i];
            const p2 = pts[i + 1];
            const p3 = pts[Math.min(pts.length - 1, i + 2)];
            const cp1x = p1.x + (p2.x - p0.x) / 6;
            const cp1y = p1.y + (p2.y - p0.y) / 6;
            const cp2x = p2.x - (p3.x - p1.x) / 6;
            const cp2y = p2.y - (p3.y - p1.y) / 6;
            linePath += ` C ${cp1x},${cp1y} ${cp2x},${cp2y} ${p2.x},${p2.y}`;
        }
    }

    // Area fill path (close at bottom)
    const areaPath = linePath + ` L ${pts[pts.length - 1].x},${pad.t + cH} L ${pts[0].x},${pad.t + cH} Z`;

    // Glowing dots
    const dots = pts.map(p => `
        <circle cx="${p.x}" cy="${p.y}" r="8" fill="rgba(249,115,22,0.12)"/>
        <circle cx="${p.x}" cy="${p.y}" r="3.5" fill="#fb923c" stroke="rgba(255,255,255,0.9)" stroke-width="1.5"/>
    `).join('');

    // Value labels above dots
    const valLabels = data.length <= 10 ? pts.map((p, i) => {
        const label = values[i] >= 1000 ? '$' + (values[i] / 1000).toFixed(1) + 'k' : '$' + values[i];
        return `<text x="${p.x}" y="${p.y - 14}" fill="rgba(255,255,255,0.55)" font-size="8.5" font-weight="600" text-anchor="middle" font-family="Inter,sans-serif">${label}</text>`;
    }).join('') : '';

    container.innerHTML = `
        <svg viewBox="0 0 ${W} ${H}" preserveAspectRatio="xMidYMid meet" style="width:100%;height:100%">
            <defs>
                <linearGradient id="aGrad-${uid}" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="0%" stop-color="rgba(249,115,22,0.3)"/>
                    <stop offset="60%" stop-color="rgba(249,115,22,0.08)"/>
                    <stop offset="100%" stop-color="rgba(249,115,22,0)"/>
                </linearGradient>
                <filter id="glow-${uid}">
                    <feGaussianBlur stdDeviation="4" result="b"/>
                    <feMerge><feMergeNode in="b"/><feMergeNode in="SourceGraphic"/></feMerge>
                </filter>
            </defs>

            ${gridSvg.join('')}
            ${xLabels.join('')}

            <path d="${areaPath}" fill="url(#aGrad-${uid})"/>

            <path d="${linePath}" fill="none" stroke="rgba(249,115,22,0.4)" stroke-width="6" stroke-linejoin="round" stroke-linecap="round" filter="url(#glow-${uid})"/>
            <path d="${linePath}" fill="none" stroke="#fb923c" stroke-width="2.5" stroke-linejoin="round" stroke-linecap="round"/>

            ${dots}
            ${valLabels}
        </svg>
    `;
}

// ── Stock ──
// ── Stock page state ──
let stockPage = 1;
const STOCK_PER_PAGE = 8;
let stockFilter = 'all';
let stockSearch = '';

function renderBossStock() {
    const items = bossData.stock || [];
    stockPage = 1;
    stockFilter = 'all';
    stockSearch = '';

    // Compute stats
    const totalQty = items.reduce((s, i) => s + i.quantity, 0);
    const lowCount = items.filter(i => i.status === 'low' || i.status === 'critical').length;
    const oosCount = items.filter(i => i.quantity === 0).length;

    // Unique categories for filter
    const cats = [...new Set(items.map(i => i.category))];

    $bossContent.innerHTML = `
        <div class="stock-page">
            <div class="stock-stats-row">
                <div class="stock-stat-card">
                    <div class="stock-stat-icon" style="background:rgba(249,115,22,0.12)">
                        <span class="material-symbols-outlined" style="color:var(--primary)">inventory_2</span>
                    </div>
                    <div class="stock-stat-info">
                        <span class="stock-stat-label">${t('nui_total_inventory')}</span>
                        <span class="stock-stat-value">${totalQty.toLocaleString()}</span>
                        <span class="stock-stat-sub">${t('nui_products_tracked').replace('%s', items.length)}</span>
                    </div>
                </div>
                <div class="stock-stat-card">
                    <div class="stock-stat-icon" style="background:rgba(251,191,36,0.12)">
                        <span class="material-symbols-outlined" style="color:var(--amber)">warning</span>
                    </div>
                    <div class="stock-stat-info">
                        <span class="stock-stat-label">${t('nui_low_stock_alerts_stat')}</span>
                        <span class="stock-stat-value">${lowCount}</span>
                        <span class="stock-stat-sub ${lowCount > 0 ? 'stock-stat-warn' : ''}">${lowCount > 0 ? t('nui_requires_attention') : t('nui_all_good')}</span>
                    </div>
                </div>
                <div class="stock-stat-card">
                    <div class="stock-stat-icon" style="background:rgba(248,113,113,0.12)">
                        <span class="material-symbols-outlined" style="color:var(--red)">remove_shopping_cart</span>
                    </div>
                    <div class="stock-stat-info">
                        <span class="stock-stat-label">${t('nui_out_of_stock_stat')}</span>
                        <span class="stock-stat-value">${String(oosCount).padStart(2, '0')}</span>
                        <span class="stock-stat-sub ${oosCount > 0 ? 'stock-stat-critical' : ''}">${oosCount > 0 ? t('nui_critical_impact') : t('nui_none')}</span>
                    </div>
                </div>
            </div>

            <div class="stock-body">
                <div class="stock-toolbar">
                    <div class="stock-toolbar-left">
                        <span class="stock-toolbar-title">${t('nui_all_items')}</span>
                        <span class="stock-toolbar-badge">SHOWING <span id="stock-showing-count">${items.length}</span> ITEMS</span>
                    </div>
                    <div class="stock-toolbar-right">
                        <div class="stock-search-wrap">
                            <span class="material-symbols-outlined">search</span>
                            <input type="text" id="boss-stock-search" placeholder="${t('nui_search_inventory')}" />
                        </div>
                        ${buildCustomSelect('boss-stock-filter', [
                            { value: 'all', label: t('nui_all_categories') },
                            ...cats.map(c => {
                                const it = items.find(i => i.category === c);
                                return { value: c, label: it && it.categoryLabel ? it.categoryLabel : c };
                            }),
                            { value: 'low', label: t('nui_low_stock_only') },
                            { value: 'oos', label: t('nui_out_of_stock_only') }
                        ], 'all')}
                    </div>
                </div>

                <div class="stock-table-wrap">
                    <table class="stock-table">
                        <thead>
                            <tr>
                                <th class="st-col-product">${t('nui_col_product')}</th>
                                <th class="st-col-sku">${t('nui_col_sku')}</th>
                                <th class="st-col-cat">${t('nui_col_category')}</th>
                                <th class="st-col-qty">${t('nui_col_current_stock')}</th>
                                <th class="st-col-price">${t('nui_col_unit_price')}</th>
                                <th class="st-col-status">${t('nui_status')}</th>
                                <th class="st-col-actions">${t('nui_actions')}</th>
                            </tr>
                        </thead>
                        <tbody id="boss-stock-tbody"></tbody>
                    </table>
                </div>

                <div class="stock-footer">
                    <div class="stock-footer-info" id="stock-footer-info"></div>
                    <div class="stock-footer-pagination" id="stock-pagination"></div>
                </div>
            </div>
        </div>
    `;

    renderBossStockRows();

    document.getElementById('boss-stock-search').addEventListener('input', (e) => {
        stockSearch = e.target.value.toLowerCase();
        stockPage = 1;
        renderBossStockRows();
    });

    initCustomSelect('boss-stock-filter', (val) => {
        stockFilter = val;
        stockPage = 1;
        renderBossStockRows();
    });
}

function getFilteredStockItems() {
    let items = bossData.stock || [];
    if (stockSearch) {
        items = items.filter(i => i.label.toLowerCase().includes(stockSearch) || i.name.toLowerCase().includes(stockSearch));
    }
    if (stockFilter === 'low') {
        items = items.filter(i => i.status === 'low' || i.status === 'critical');
    } else if (stockFilter === 'oos') {
        items = items.filter(i => i.quantity === 0);
    } else if (stockFilter !== 'all') {
        items = items.filter(i => i.category === stockFilter);
    }
    return items;
}

function renderBossStockRows() {
    const tbody = document.getElementById('boss-stock-tbody');
    if (!tbody) return;

    const allFiltered = getFilteredStockItems();
    const totalPages = Math.max(1, Math.ceil(allFiltered.length / STOCK_PER_PAGE));
    if (stockPage > totalPages) stockPage = totalPages;
    const start = (stockPage - 1) * STOCK_PER_PAGE;
    const pageItems = allFiltered.slice(start, start + STOCK_PER_PAGE);

    // Update showing count
    const countEl = document.getElementById('stock-showing-count');
    if (countEl) countEl.textContent = allFiltered.length;

    if (allFiltered.length === 0) {
        tbody.innerHTML = `<tr><td colspan="7" class="stock-empty">${t('nui_no_items_found')}</td></tr>`;
        document.getElementById('stock-footer-info').textContent = '';
        document.getElementById('stock-pagination').innerHTML = '';
        return;
    }

    tbody.innerHTML = pageItems.map(it => {
        const statusLabel = it.quantity === 0 ? t('nui_out_of_stock_badge') : (it.status === 'low' || it.status === 'critical') ? t('nui_low_stock_badge') : t('nui_in_stock_badge');
        const statusClass = it.quantity === 0 ? 'oos' : (it.status === 'low' || it.status === 'critical') ? 'low' : 'instock';
        const isOos = it.quantity === 0;
        const restockLabel = isOos ? t('nui_restock_now') : t('nui_refill');
        const restockClass = isOos ? 'stock-btn-restock-now' : 'stock-btn-refill';
        const skuShort = it.name.substring(0, 4).toUpperCase() + '-';
        const skuId = String(Math.abs(hashCode(it.name)) % 10000).padStart(3, '0').substring(0, 3);

        return `<tr class="${isOos ? 'stock-row-oos' : ''}">
            <td class="st-col-product">
                <div class="stock-product-cell">
                    <div class="stock-product-icon" style="background:${isOos ? 'rgba(248,113,113,0.1)' : 'rgba(249,115,22,0.1)'}">
                        <span class="material-symbols-outlined" style="color:${isOos ? 'var(--red)' : 'var(--primary)'}">${esc(it.icon)}</span>
                    </div>
                    <div class="stock-product-info">
                        <span class="stock-product-name">${esc(it.label)}</span>
                        <span class="stock-product-desc">${esc(it.description || it.name)}</span>
                    </div>
                </div>
            </td>
            <td class="st-col-sku">
                <span class="stock-sku">${esc(skuShort)}</span>
                <span class="stock-sku-id">${skuId}</span>
            </td>
            <td class="st-col-cat">${esc(it.categoryLabel || it.category)}</td>
            <td class="st-col-qty">
                <span class="stock-qty-num ${isOos ? 'stock-qty-zero' : ''}">${it.quantity}</span>
                <span class="stock-qty-unit">${t('nui_units')}</span>
            </td>
            <td class="st-col-price">
                <span class="stock-price">$${Number(it.price).toFixed(2)}</span>
                ${it.hasOverride ? `<span class="stock-price-custom">${t('nui_custom_price')}</span>` : ''}
            </td>
            <td class="st-col-status">
                <span class="stock-status-badge stock-status-${statusClass}">${statusLabel}</span>
            </td>
            <td class="st-col-actions">
                <div class="stock-action-btns">
                    <button class="stock-action-btn ${restockClass} boss-restock-btn" data-item="${esc(it.name)}">
                        ${restockLabel}
                    </button>
                    <button class="stock-action-btn stock-btn-edit boss-price-btn" data-item="${esc(it.name)}" data-price="${it.price}" data-baseprice="${it.basePrice}" data-label="${esc(it.label)}" data-pricemin="${it.priceMin ?? ''}" data-pricemax="${it.priceMax ?? ''}">
                        ${t('nui_edit')}
                    </button>
                </div>
            </td>
        </tr>`;
    }).join('');

    // Footer info
    const infoEl = document.getElementById('stock-footer-info');
    if (infoEl) {
        infoEl.textContent = t('nui_showing_items').replace('%s', start + 1).replace('%s', Math.min(start + STOCK_PER_PAGE, allFiltered.length)).replace('%s', allFiltered.length);
    }

    // Pagination
    const pagDiv = document.getElementById('stock-pagination');
    if (pagDiv && totalPages > 1) {
        let html = `<button class="stock-pag-btn" ${stockPage <= 1 ? 'disabled' : ''} data-p="${stockPage - 1}"><span class="material-symbols-outlined">chevron_left</span></button>`;
        for (let p = 1; p <= totalPages; p++) {
            html += `<button class="stock-pag-btn ${p === stockPage ? 'active' : ''}" data-p="${p}">${p}</button>`;
        }
        html += `<button class="stock-pag-btn" ${stockPage >= totalPages ? 'disabled' : ''} data-p="${stockPage + 1}"><span class="material-symbols-outlined">chevron_right</span></button>`;
        pagDiv.innerHTML = html;
        pagDiv.querySelectorAll('.stock-pag-btn').forEach(btn => {
            btn.addEventListener('click', () => {
                const p = parseInt(btn.dataset.p);
                if (p >= 1 && p <= totalPages) {
                    stockPage = p;
                    renderBossStockRows();
                }
            });
        });
    } else if (pagDiv) {
        pagDiv.innerHTML = '';
    }

    // Event listeners
    tbody.querySelectorAll('.boss-restock-btn').forEach(btn => {
        btn.addEventListener('click', () => {
            const allItems = bossData.stock || [];
            const item = allItems.find(i => i.name === btn.dataset.item);
            if (item) showRestockModal(item);
        });
    });

    tbody.querySelectorAll('.boss-price-btn').forEach(btn => {
        btn.addEventListener('click', () => {
            const pMin = btn.dataset.pricemin !== '' ? parseInt(btn.dataset.pricemin) : null;
            const pMax = btn.dataset.pricemax !== '' ? parseInt(btn.dataset.pricemax) : null;
            showPriceEditModal(btn.dataset.item, parseInt(btn.dataset.price), parseInt(btn.dataset.baseprice), btn.dataset.label, pMin, pMax);
        });
    });
}

// Simple string hash for SKU generation
function hashCode(str) {
    let hash = 0;
    for (let i = 0; i < str.length; i++) {
        hash = ((hash << 5) - hash) + str.charCodeAt(i);
        hash |= 0;
    }
    return hash;
}

// ── Orders ──
function renderBossOrders() {
    const orders = bossData.orders || [];
    const curPage = bossData.orderPage || 1;
    const totalPages = bossData.orderPages || 1;

    $bossContent.innerHTML = `
        <div class="boss-orders-page">
            <div class="boss-orders-header">
                <div class="stock-toolbar" style="border-radius:var(--radius-sm) var(--radius-sm) 0 0">
                    <div class="stock-toolbar-left">
                        <span class="stock-toolbar-title">${t('nui_transactions_title')}</span>
                        <span class="stock-toolbar-badge">${orders.length} ORDERS</span>
                    </div>
                </div>
            </div>
            <div class="boss-orders-table-wrap">
                <table class="boss-table">
                    <thead><tr>
                        <th>${t('nui_col_customer')}</th><th>${t('nui_col_items_hdr')}</th><th>${t('nui_col_total')}</th><th>${t('nui_col_type')}</th><th>${t('nui_col_date_hdr')}</th>
                    </tr></thead>
                    <tbody id="boss-orders-tbody"></tbody>
                </table>
            </div>
            <div class="boss-orders-footer">
                <div class="stock-footer-info" id="orders-footer-info"></div>
                <div class="stock-footer-pagination" id="boss-orders-pagination"></div>
            </div>
        </div>
    `;

    const tbody = document.getElementById('boss-orders-tbody');
    if (orders.length === 0) {
        tbody.innerHTML = `<tr><td colspan="5" class="stock-empty">${t('nui_no_orders')}</td></tr>`;
    } else {
        tbody.innerHTML = orders.map(o => {
            const isRestock = o.payment_type === 'restock';
            const itemsSummary = Array.isArray(o.items) ? o.items.map(i => `${i.count}x ${i.label||i.name}`).join(', ') : '-';
            const totalColor = isRestock ? 'var(--red)' : 'var(--green)';
            const totalPrefix = isRestock ? '-$' : '$';
            const typeLabel = isRestock ? `<span class="boss-order-badge restock">${t('nui_restock_badge')}</span>` : `<span class="boss-order-badge sale">${t('nui_sale_badge')}</span>`;
            return `<tr class="${isRestock ? 'boss-row-restock' : ''}">
                <td style="color:var(--text);font-weight:600">${esc(o.customer_name)}</td>
                <td style="max-width:200px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap" title="${esc(itemsSummary)}">${esc(itemsSummary)}</td>
                <td style="color:${totalColor};font-weight:700">${totalPrefix}${(o.total||0).toLocaleString()}</td>
                <td>${typeLabel}</td>
                <td>${esc(o.date||'')}</td>
            </tr>`;
        }).join('');
    }

    // Footer info
    const infoEl = document.getElementById('orders-footer-info');
    if (infoEl) infoEl.textContent = t('nui_showing_page').replace('%s', curPage).replace('%s', totalPages);

    // Pagination - numbered like stock page
    const pagDiv = document.getElementById('boss-orders-pagination');
    if (totalPages > 1) {
        let html = `<button class="stock-pag-btn" ${curPage <= 1 ? 'disabled' : ''} data-p="${curPage - 1}"><span class="material-symbols-outlined">chevron_left</span></button>`;
        for (let i = 1; i <= totalPages; i++) {
            html += `<button class="stock-pag-btn ${i === curPage ? 'active' : ''}" data-p="${i}">${i}</button>`;
        }
        html += `<button class="stock-pag-btn" ${curPage >= totalPages ? 'disabled' : ''} data-p="${curPage + 1}"><span class="material-symbols-outlined">chevron_right</span></button>`;
        pagDiv.innerHTML = html;
        pagDiv.querySelectorAll('.stock-pag-btn').forEach(btn => {
            btn.addEventListener('click', () => {
                if (!btn.disabled) post('bossGetOrders', { page: parseInt(btn.dataset.p) });
            });
        });
    }
}

// ── Analytics ──
let bossAnalyticsPeriod = '7d';
function renderBossAnalytics() {
    const a = bossData.analytics;
    if (!a) { $bossContent.innerHTML = `<p style="color:var(--text-dim);padding:2rem;">${t('nui_loading')}</p>`; return; }

    $bossContent.innerHTML = `
        <div class="boss-fullpage">
        <div style="display:flex;justify-content:flex-end;margin-bottom:0.8rem">
            <div class="boss-period-toggle" id="boss-period-toggle">
                <button class="boss-period-btn ${bossAnalyticsPeriod==='7d'?'active':''}" data-period="7d">${t('nui_period_7_days')}</button>
                <button class="boss-period-btn ${bossAnalyticsPeriod==='30d'?'active':''}" data-period="30d">${t('nui_period_30_days')}</button>
            </div>
        </div>

        <div class="boss-kpi-grid boss-kpi-grid-2">
            <div class="boss-kpi-card">
                <div class="boss-kpi-icon" style="background:rgba(249,115,22,0.15);color:var(--primary)"><span class="material-symbols-outlined">payments</span></div>
                <div class="boss-kpi-label">${t('nui_total_revenue')}</div>
                <div class="boss-kpi-value">$${(a.totalRevenue||0).toLocaleString()}</div>
            </div>
            <div class="boss-kpi-card">
                <div class="boss-kpi-icon" style="background:rgba(52,211,153,0.15);color:var(--green)"><span class="material-symbols-outlined">groups</span></div>
                <div class="boss-kpi-label">${t('nui_unique_customers')}</div>
                <div class="boss-kpi-value">${(a.customerCount||0).toLocaleString()}</div>
            </div>
        </div>

        <div class="boss-grid-2col">
            <div class="boss-section">
                <div class="boss-section-header"><h3>${t('nui_revenue_chart_title')}</h3></div>
                <div class="boss-section-body">
                    <div class="boss-chart-wrap" id="boss-analytics-chart"></div>
                </div>
            </div>
            <div class="boss-section">
                <div class="boss-section-header"><h3>${t('nui_top_items')}</h3></div>
                <div class="boss-section-body">
                    <div class="boss-top-items" id="boss-top-items"></div>
                </div>
            </div>
        </div>
        </div>
    `;

    // Period toggle
    document.getElementById('boss-period-toggle').querySelectorAll('.boss-period-btn').forEach(btn => {
        btn.addEventListener('click', () => {
            bossAnalyticsPeriod = btn.dataset.period;
            post('bossGetAnalytics', { period: bossAnalyticsPeriod });
        });
    });

    // Chart
    renderBossBarChart(document.getElementById('boss-analytics-chart'), a.revenueChart || []);

    // Top items
    const topDiv = document.getElementById('boss-top-items');
    if (a.topItems && a.topItems.length > 0) {
        topDiv.innerHTML = a.topItems.map((it, i) => `
            <div class="boss-top-item">
                <div class="boss-top-rank">${i+1}</div>
                <span class="boss-top-name">${esc(it.label)}</span>
                <span class="boss-top-count">${it.count} ${t('nui_sale_badge').toLowerCase()}</span>
                <span class="boss-top-rev">$${(it.revenue||0).toLocaleString()}</span>
            </div>
        `).join('');
    } else {
        topDiv.innerHTML = `<div style="text-align:center;color:var(--text-dim);padding:1.5rem">${t('nui_no_sales_data')}</div>`;
    }
}

// ── Funds ──
function renderBossFunds() {
    const f = bossData.funds;
    if (!f) { $bossContent.innerHTML = `<p style="color:var(--text-dim);padding:2rem;">${t('nui_loading')}</p>`; return; }

    $bossContent.innerHTML = `
        <div class="boss-funds-page">
            <div class="boss-funds-fixed">
                <div class="boss-fund-top">
                    <div class="boss-balance-card">
                        <div class="boss-balance-icon">
                            <span class="material-symbols-outlined">account_balance_wallet</span>
                        </div>
                        <div class="boss-balance-label">${t('nui_store_balance')}</div>
                        <div class="boss-balance-value">$${(f.balance||0).toLocaleString()}</div>
                    </div>
                    <div class="boss-fund-btns">
                        <button class="boss-fund-action-btn deposit" id="boss-deposit-open">
                            <div class="fund-action-icon"><span class="material-symbols-outlined">savings</span></div>
                            <div class="fund-action-text"><h4>${t('nui_deposit')}</h4><p>${t('nui_add_funds_desc')}</p></div>
                        </button>
                        <button class="boss-fund-action-btn withdraw" id="boss-withdraw-open">
                            <div class="fund-action-icon"><span class="material-symbols-outlined">payments</span></div>
                            <div class="fund-action-text"><h4>${t('nui_withdraw')}</h4><p>${t('nui_take_funds_desc')}</p></div>
                        </button>
                    </div>
                </div>
                <div class="boss-section-header" style="margin-top:1rem"><h3>${t('nui_transaction_history')}</h3></div>
            </div>
            <div class="boss-funds-scroll">
                <div class="boss-fund-txn-list" id="boss-fund-txn-list"></div>
            </div>
        </div>
    `;

    // Deposit button → popup
    document.getElementById('boss-deposit-open').addEventListener('click', () => {
        showFundModal('deposit', f.balance);
    });

    // Withdraw button → popup
    document.getElementById('boss-withdraw-open').addEventListener('click', () => {
        showFundModal('withdraw', f.balance);
    });

    // Transaction log
    const txnList = document.getElementById('boss-fund-txn-list');
    const txns = f.transactions || [];
    if (txns.length === 0) {
        txnList.innerHTML = `<div style="text-align:center;color:var(--text-dim);padding:2rem">${t('nui_no_transactions')}</div>`;
    } else {
        const typeColors = { sale: 'var(--green)', restock: 'var(--amber)', deposit: 'var(--green)', withdraw: 'var(--red)' };
        const typeIcons = { sale: 'sell', restock: 'local_shipping', deposit: 'savings', withdraw: 'payments' };
        const typeLabels = { sale: 'Customer Sale', restock: 'Stock Restock', deposit: 'Fund Deposit', withdraw: 'Fund Withdrawal' };

        txnList.innerHTML = txns.map(t => {
            const color = typeColors[t.type] || 'var(--primary)';
            const icon = typeIcons[t.type] || 'info';
            const label = typeLabels[t.type] || t.type;
            const isPositive = t.type === 'sale' || t.type === 'deposit';
            const amountStr = (isPositive ? '+' : '-') + '$' + (t.amount || 0).toLocaleString();
            const playerName = t.playerName || 'System';

            return `<div class="boss-fund-txn-item">
                <div class="boss-fund-txn-icon" style="background:${color}15">
                    <span class="material-symbols-outlined" style="color:${color}">${icon}</span>
                </div>
                <div class="boss-fund-txn-details">
                    <div class="boss-fund-txn-top">
                        <span class="boss-fund-txn-label">${esc(label)}</span>
                        <span class="boss-fund-txn-badge" style="background:${color}15;color:${color}">${esc(t.type)}</span>
                    </div>
                    <div class="boss-fund-txn-note">${esc(t.note || '-')}</div>
                    <div class="boss-fund-txn-meta">
                        <span class="boss-fund-txn-player"><span class="material-symbols-outlined" style="font-size:11px">person</span> ${esc(playerName)}</span>
                        <span class="boss-fund-txn-date"><span class="material-symbols-outlined" style="font-size:11px">schedule</span> ${esc(t.date || '-')}</span>
                    </div>
                </div>
                <div class="boss-fund-txn-amount" style="color:${isPositive ? 'var(--green)' : 'var(--red)'}">
                    ${amountStr}
                </div>
            </div>`;
        }).join('');
    }
}

function showFundModal(type, balance) {
    const existing = document.querySelector('.boss-fund-overlay');
    if (existing) existing.remove();

    const isDeposit = type === 'deposit';
    const title = isDeposit ? t('nui_deposit_funds') : t('nui_withdraw_funds');
    const icon = isDeposit ? 'savings' : 'payments';
    const iconColor = isDeposit ? 'var(--green)' : 'var(--red)';
    const btnClass = isDeposit ? 'boss-btn-primary' : 'boss-btn-danger';
    const btnLabel = isDeposit ? t('nui_deposit') : t('nui_withdraw');

    const overlay = document.createElement('div');
    overlay.className = 'boss-fund-overlay';
    overlay.innerHTML = `
        <div class="boss-fund-modal">
            <div class="boss-fund-modal-header">
                <h3>${title}</h3>
                <button class="boss-btn boss-btn-ghost boss-fund-close-btn">
                    <span class="material-symbols-outlined">close</span>
                </button>
            </div>
            <div class="boss-fund-modal-body">
                <div style="text-align:center;padding:0.25rem 0">
                    <span class="material-symbols-outlined" style="font-size:32px;color:${iconColor};font-variation-settings:'FILL' 1">${icon}</span>
                </div>
                <div>
                    <label>${t('nui_amount')} ($)</label>
                    <input class="boss-input" id="boss-fund-amount" type="number" placeholder="${t('nui_enter_amount')}" min="1" autofocus />
                </div>
                <div>
                    <label>${t('nui_payment_method')}</label>
                    ${buildCustomSelect('boss-fund-paytype', [
                        { value: 'cash', label: t('nui_cash') },
                        { value: 'bank', label: t('nui_bank') }
                    ], 'cash')}
                </div>
                ${!isDeposit ? `<div style="color:var(--text-dim);font-size:0.68rem;text-align:center">Available: $${(balance||0).toLocaleString()}</div>` : ''}
            </div>
            <div class="boss-fund-modal-footer">
                <button class="boss-btn boss-btn-ghost boss-fund-cancel-btn">${t('nui_cancel')}</button>
                <button class="boss-btn ${btnClass}" id="boss-fund-confirm-btn">
                    <span class="material-symbols-outlined">${isDeposit ? 'check' : 'check'}</span> ${btnLabel}
                </button>
            </div>
        </div>
    `;

    $bossLayout.appendChild(overlay);

    const closeModal = () => overlay.remove();
    overlay.querySelector('.boss-fund-close-btn').addEventListener('click', closeModal);
    overlay.querySelector('.boss-fund-cancel-btn').addEventListener('click', closeModal);
    overlay.addEventListener('click', (e) => { if (e.target === overlay) closeModal(); });

    let fundPayType = 'cash';
    initCustomSelect('boss-fund-paytype', (val) => { fundPayType = val; });

    document.getElementById('boss-fund-confirm-btn').addEventListener('click', () => {
        const amount = parseInt(document.getElementById('boss-fund-amount').value) || 0;
        const paymentType = fundPayType;
        if (amount < 1) return showToast(t('nui_enter_valid_amount'), 'error');

        const endpoint = isDeposit ? 'bossDeposit' : 'bossWithdraw';
        post(endpoint, { amount, paymentType }).then(r => {
            if (r && r.success) {
                showToast(r.message, 'success');
                closeModal();
                post('bossGetFunds');
            } else {
                showToast(r?.message || 'Failed', 'error');
            }
        });
    });
}

// ── Employees ──
function renderBossEmployees() {
    const emps = bossData.employees || [];

    const showMock = false;
    const displayEmps = emps;

    $bossContent.innerHTML = `
        <div class="boss-emp-page">
            <div class="boss-emp-header">
                <div class="stock-toolbar" style="border-radius:var(--radius-sm) var(--radius-sm) 0 0">
                    <div class="stock-toolbar-left">
                        <span class="stock-toolbar-title">${t('nui_staff_title')}</span>
                        <span class="stock-toolbar-badge">${emps.length} EMPLOYEE${emps.length!==1?'S':''}</span>
                    </div>
                    <div class="stock-toolbar-right">
                        <button class="boss-btn boss-btn-primary" id="boss-hire-btn"><span class="material-symbols-outlined">person_add</span> ${t('nui_hire')}</button>
                    </div>
                </div>
            </div>
            <div class="boss-emp-table-wrap">
                <table class="boss-table">
                    <thead><tr>
                        <th>${t('nui_col_employee')}</th><th>${t('nui_col_grade_hdr')}</th><th>${t('nui_status')}</th><th>${t('nui_col_hired_hdr')}</th><th style="text-align:right">${t('nui_actions')}</th>
                    </tr></thead>
                    <tbody id="boss-emp-tbody"></tbody>
                </table>
            </div>
            <div class="boss-emp-footer">
                <div class="stock-footer-info">${emps.length} of ${emps.length} staff members</div>
            </div>
        </div>
    `;

    const tbody = document.getElementById('boss-emp-tbody');

    tbody.innerHTML = displayEmps.map(e => `<tr class="${showMock ? 'emp-mock-row' : ''}">
        <td>
            <div class="emp-name-cell">
                <div class="emp-avatar" style="background:${e.online ? 'rgba(52,211,153,0.15)' : 'rgba(255,255,255,0.05)'}">
                    <span class="material-symbols-outlined" style="color:${e.online ? 'var(--green)' : 'var(--text-dim)'}">person</span>
                </div>
                <span style="color:var(--text);font-weight:600">${esc(e.name)}</span>
            </div>
        </td>
        <td><span class="emp-grade-badge grade-${e.grade}">${esc(e.gradeLabel || 'Grade ' + e.grade)}</span></td>
        <td><span class="boss-badge boss-badge-${e.online?'online':'offline'}">${e.online?t('nui_online'):t('nui_offline')}</span></td>
        <td>${esc(e.hired_at||'')}</td>
        <td><div class="td-actions emp-actions-cell">
            ${buildCustomSelect('grade-sel-' + esc(e.citizenid), [
                { value: '1', label: 'Cashier' },
                { value: '2', label: 'Supervisor' },
                { value: '3', label: 'Manager' }
            ], String(e.grade))}
            <button class="boss-btn boss-btn-danger boss-fire-btn" data-cid="${esc(e.citizenid)}" ${showMock ? 'disabled' : ''} title="Fire Employee">
                <span class="material-symbols-outlined">person_remove</span>
            </button>
        </div></td>
    </tr>`).join('');

    if (emps.length === 0) {
        tbody.innerHTML = `<tr><td colspan="5" style="text-align:center;padding:2rem;color:var(--text-dim);font-size:0.78rem">${t('nui_no_employees_yet')}</td></tr>`;
    }

    if (emps.length > 0) {
        emps.forEach(e => {
            initCustomSelect('grade-sel-' + e.citizenid, (val) => {
                post('bossSetGrade', { citizenid: e.citizenid, grade: parseInt(val) }).then(r => {
                    if (r && r.success) showToast(r.message, 'success');
                    else showToast(r?.message || 'Failed', 'error');
                });
            });
        });

        tbody.querySelectorAll('.boss-fire-btn').forEach(btn => {
            btn.addEventListener('click', () => {
                post('bossFireEmployee', { citizenid: btn.dataset.cid }).then(r => {
                    if (r && r.success) { showToast(r.message, 'success'); post('bossGetEmployees'); }
                    else showToast(r?.message || 'Failed', 'error');
                });
            });
        });
    }

    // Hire button
    document.getElementById('boss-hire-btn').addEventListener('click', () => {
        post('bossGetNearbyPlayers').then(r => {
            const players = r?.players || [];
            showBossHireModal(players);
        });
    });
}

function showBossHireModal(players) {
    // Remove existing modal if any
    const existing = document.querySelector('.boss-hire-overlay');
    if (existing) existing.remove();

    const overlay = document.createElement('div');
    overlay.className = 'boss-hire-overlay';
    overlay.innerHTML = `
        <div class="boss-hire-modal">
            <div class="boss-hire-modal-header">
                <h3>${t('nui_hire_employee')}</h3>
                <button class="boss-btn boss-btn-ghost boss-hire-close-btn"><span class="material-symbols-outlined">close</span></button>
            </div>
            <div class="boss-hire-list" id="boss-hire-list">
                ${players.length === 0
                    ? `<div class="boss-hire-empty">${t('nui_no_players_nearby')}</div>`
                    : players.map(p => `
                        <div class="boss-hire-item">
                            <span class="boss-hire-name">${esc(p.name)} (ID: ${p.serverId})</span>
                            <button class="boss-btn boss-btn-primary boss-do-hire" data-sid="${p.serverId}">${t('nui_hire')}</button>
                        </div>
                    `).join('')
                }
            </div>
        </div>
    `;

    $bossLayout.appendChild(overlay);

    overlay.querySelector('.boss-hire-close-btn').addEventListener('click', () => overlay.remove());
    overlay.addEventListener('click', (e) => { if (e.target === overlay) overlay.remove(); });

    overlay.querySelectorAll('.boss-do-hire').forEach(btn => {
        btn.addEventListener('click', () => {
            post('bossHireEmployee', { serverId: parseInt(btn.dataset.sid) }).then(r => {
                if (r && r.success) {
                    showToast(r.message, 'success');
                    overlay.remove();
                    post('bossGetEmployees');
                } else {
                    showToast(r?.message || 'Failed', 'error');
                }
            });
        });
    });
}

// ── Gate Event Listeners ──
// ── Price Edit Modal ──
function showPriceEditModal(itemName, currentPrice, basePrice, itemLabel, priceMin, priceMax) {
    const existing = document.querySelector('.boss-price-overlay');
    if (existing) existing.remove();

    // Use server-supplied limits (from Config.Items priceMin/priceMax or Config.AllowedPrice %)
    const minPrice = (priceMin !== null && priceMin !== undefined) ? priceMin : Math.floor(basePrice * 0.5);
    const maxPrice = (priceMax !== null && priceMax !== undefined) ? priceMax : Math.floor(basePrice * 3.0);

    const overlay = document.createElement('div');
    overlay.className = 'boss-price-overlay';
    overlay.innerHTML = `
        <div class="boss-price-modal">
            <div class="boss-price-modal-header">
                <h3>${t('nui_edit_price')}</h3>
                <button class="boss-btn boss-btn-ghost boss-price-close-btn">
                    <span class="material-symbols-outlined">close</span>
                </button>
            </div>
            <div class="boss-price-modal-body">
                <div class="boss-price-info">
                    <div class="boss-price-row">
                        <span>${t('nui_col_item')}</span>
                        <span class="boss-price-val">${esc(itemLabel)}</span>
                    </div>
                    <div class="boss-price-row">
                        <span>${t('nui_current_price_label')}</span>
                        <span class="boss-price-val" style="color:var(--primary)">$${currentPrice}</span>
                    </div>
                    <div class="boss-price-row">
                        <span>${t('nui_base_price')}</span>
                        <span class="boss-price-val">$${basePrice}</span>
                    </div>
                    <div class="boss-price-row">
                        <span>${t('nui_allowed_range')}</span>
                        <span class="boss-price-val">$${minPrice} — $${maxPrice}</span>
                    </div>
                </div>
                <div class="boss-price-input-wrap">
                    <label>${t('nui_new_price')}</label>
                    <input class="boss-input" id="boss-price-input" type="number"
                        value="${currentPrice}" min="${minPrice}" max="${maxPrice}" step="1" />
                    <span class="boss-price-hint">${t('nui_reset_hint').replace('%s', basePrice)}</span>
                </div>
            </div>
            <div class="boss-price-modal-footer">
                <button class="boss-btn boss-btn-ghost boss-price-cancel">${t('nui_cancel')}</button>
                <button class="boss-btn boss-btn-primary boss-price-save">
                    <span class="material-symbols-outlined">check</span> ${t('nui_save_price')}
                </button>
            </div>
        </div>
    `;

    $bossLayout.appendChild(overlay);

    const closeModal = () => overlay.remove();
    overlay.querySelector('.boss-price-close-btn').addEventListener('click', closeModal);
    overlay.querySelector('.boss-price-cancel').addEventListener('click', closeModal);
    overlay.addEventListener('click', (e) => { if (e.target === overlay) closeModal(); });

    overlay.querySelector('.boss-price-save').addEventListener('click', () => {
        const newPrice = parseInt(document.getElementById('boss-price-input').value) || 0;
        if (newPrice !== 0 && (newPrice < minPrice || newPrice > maxPrice)) {
            showToast(`${t('nui_price')}: $${minPrice} — $${maxPrice}`, 'error');
            return;
        }
        post('bossUpdatePrice', { itemName, newPrice }).then(r => {
            if (r && r.success) {
                showToast(r.message, 'success');
                closeModal();
                post('bossGetStock');
            } else {
                showToast(r?.message || 'Failed', 'error');
            }
        });
    });
}

// ── Restock Quantity Modal ──
function showRestockModal(item) {
    const existing = document.querySelector('.boss-restock-overlay');
    if (existing) existing.remove();

    const maxOrder = item.maxQuantity - item.quantity;
    if (maxOrder < 1) {
        showToast(t('nui_stock_full'), 'error');
        return;
    }

    const unitCost = item.restockCost || 0;

    const overlay = document.createElement('div');
    overlay.className = 'boss-restock-overlay';
    overlay.innerHTML = `
        <div class="boss-restock-modal">
            <div class="boss-restock-modal-header">
                <h3>${t('nui_restock_order')}</h3>
                <button class="boss-btn boss-btn-ghost boss-restock-close-btn">
                    <span class="material-symbols-outlined">close</span>
                </button>
            </div>
            <div class="boss-restock-modal-body">
                <div style="text-align:center;padding:0.25rem 0">
                    <span class="material-symbols-outlined" style="font-size:32px;color:var(--primary);font-variation-settings:'FILL' 1">local_shipping</span>
                </div>
                <div class="boss-restock-info">
                    <div class="boss-restock-row">
                        <span>${t('nui_col_item')}</span>
                        <span class="boss-restock-val">${esc(item.label)}</span>
                    </div>
                    <div class="boss-restock-row">
                        <span>${t('nui_current_stock_label')}</span>
                        <span class="boss-restock-val">${item.quantity} / ${item.maxQuantity}</span>
                    </div>
                    <div class="boss-restock-row">
                        <span>${t('nui_unit_cost')}</span>
                        <span class="boss-restock-val">$${unitCost.toLocaleString()}</span>
                    </div>
                </div>
                <div class="boss-restock-input-wrap">
                    <label>${t('nui_order_quantity')}</label>
                    <input class="boss-input" id="boss-restock-qty" type="number" value="1" min="1" max="${maxOrder}" step="1" />
                    <span class="boss-restock-hint">${t('nui_max_units').replace('%s', maxOrder)}</span>
                </div>
                <div class="boss-restock-total-row">
                    <span>${t('nui_total_cost')}</span>
                    <span class="boss-restock-total-val" id="boss-restock-total">$${unitCost.toLocaleString()}</span>
                </div>
            </div>
            <div class="boss-restock-modal-footer">
                <button class="boss-btn boss-btn-ghost boss-restock-cancel">${t('nui_cancel')}</button>
                <button class="boss-btn boss-btn-primary" id="boss-restock-confirm">
                    <span class="material-symbols-outlined">local_shipping</span> ${t('nui_start_delivery')}
                </button>
            </div>
        </div>
    `;

    $bossLayout.appendChild(overlay);

    // Update total cost dynamically
    const qtyInput = document.getElementById('boss-restock-qty');
    const totalEl = document.getElementById('boss-restock-total');
    qtyInput.addEventListener('input', () => {
        let qty = parseInt(qtyInput.value) || 0;
        if (qty < 0) qty = 0;
        if (qty > maxOrder) qty = maxOrder;
        totalEl.textContent = '$' + (unitCost * qty).toLocaleString();
    });

    const closeModal = () => overlay.remove();
    overlay.querySelector('.boss-restock-close-btn').addEventListener('click', closeModal);
    overlay.querySelector('.boss-restock-cancel').addEventListener('click', closeModal);
    overlay.addEventListener('click', (e) => { if (e.target === overlay) closeModal(); });

    document.getElementById('boss-restock-confirm').addEventListener('click', () => {
        let qty = parseInt(qtyInput.value) || 0;
        if (qty < 1) return showToast(t('nui_enter_valid_qty'), 'error');
        if (qty > maxOrder) qty = maxOrder;

        post('bossStartRestock', { itemName: item.name, amount: qty }).then(r => {
            if (r && r.success) {
                showToast(t('nui_restock_started_msg'), 'success');
                closeModal();
            } else {
                showToast(r?.message || 'Failed', 'error');
            }
        });
    });
}

// ── Profile ──
function renderBossProfile() {
    const p = bossData.profile;
    if (!p) { $bossContent.innerHTML = `<p style="color:var(--text-dim);padding:2rem;">${t('nui_loading')}</p>`; return; }

    const levels = p.levels || [];
    const currentLevel = p.shopLevel || 1;
    const currentSales = p.totalSalesCount || 0;
    const lvl = levels[currentLevel - 1] || { name: 'Starter', salesRequired: 0, maxQuantity: 100 };
    const nextLvl = levels[currentLevel] || null;

    const levelColors = { 1: '#94a3b8', 2: '#cd7f32', 3: '#c0c0c0', 4: '#fbbf24', 5: '#a855f7' };
    const levelColor = levelColors[currentLevel] || '#94a3b8';

    let progressPct = 100;
    let progressText = 'MAX LEVEL';
    if (nextLvl) {
        const prevReq = lvl.salesRequired;
        const needed = nextLvl.salesRequired - prevReq;
        const done = currentSales - prevReq;
        progressPct = Math.min(100, Math.round((done / needed) * 100));
        progressText = `${currentSales} / ${nextLvl.salesRequired} sales`;
    }

    const displayName = p.customName || p.shopLabel || p.shopId;
    const refund = Math.floor((p.originalPrice || 0) * 0.65);
    const isLifetime = p.ownershipType === 'lifetime';

    $bossContent.innerHTML = `
        <div class="boss-fullpage">
            <!-- Shop Identity -->
            <div class="boss-profile-section">
                <div class="boss-profile-section-header">
                    <span class="material-symbols-outlined" style="color:var(--primary)">storefront</span>
                    <h3>${t('nui_shop_identity')}</h3>
                </div>
                <div class="boss-profile-section-body">
                    <div class="boss-profile-info-grid">
                        <div class="boss-profile-info-item">
                            <span class="boss-profile-info-label">${t('nui_current_name')}</span>
                            <span class="boss-profile-info-value">${esc(displayName)}</span>
                        </div>
                        <div class="boss-profile-info-item">
                            <span class="boss-profile-info-label">${t('nui_owner')}</span>
                            <span class="boss-profile-info-value">${esc(p.ownerName || 'Unknown')}</span>
                        </div>
                        <div class="boss-profile-info-item">
                            <span class="boss-profile-info-label">${t('nui_ownership_type')}</span>
                            <span class="boss-profile-info-value" style="text-transform:capitalize">${esc(p.ownershipType || 'lifetime')}</span>
                        </div>
                        <div class="boss-profile-info-item">
                            <span class="boss-profile-info-label">${t('nui_opened_since')}</span>
                            <span class="boss-profile-info-value">${esc(p.createdAt || '-')}</span>
                        </div>
                    </div>
                    <div class="boss-profile-rename-wrap">
                        <label>${t('nui_rename_store_action')}</label>
                        <div class="boss-profile-rename-row">
                            <input type="text" class="boss-input boss-profile-rename-input" id="profile-rename-input" placeholder="${t('nui_enter_name')}" maxlength="30" value="${esc(p.customName || '')}"/>
                            <button class="boss-btn boss-btn-primary" id="profile-rename-btn">
                                <span class="material-symbols-outlined">save</span> ${t('nui_save')}
                            </button>
                        </div>
                        <span class="boss-profile-rename-hint">${t('nui_rename_hint')}</span>
                    </div>
                </div>
            </div>

            <!-- Level System -->
            <div class="boss-profile-section">
                <div class="boss-profile-section-header">
                    <span class="material-symbols-outlined" style="color:${levelColor}">military_tech</span>
                    <h3>${t('nui_store_level')}</h3>
                </div>
                <div class="boss-profile-section-body">
                    <div class="boss-level-hero">
                        <div class="boss-level-badge" style="border-color:${levelColor};color:${levelColor}">
                            <span class="boss-level-num">${currentLevel}</span>
                        </div>
                        <div class="boss-level-hero-info">
                            <div class="boss-level-hero-name" style="color:${levelColor}">${esc(lvl.name)}</div>
                            <div class="boss-level-hero-sales">${t('nui_total_sales_count_fmt').replace('%s', currentSales)}</div>
                        </div>
                    </div>
                    <div class="boss-level-progress-wrap">
                        <div class="boss-level-progress-bar">
                            <div class="boss-level-progress-fill" style="width:${progressPct}%;background:${levelColor}"></div>
                        </div>
                        <span class="boss-level-progress-text">${nextLvl ? progressText : progressText}</span>
                    </div>
                    <div class="boss-level-benefits-table">
                        <div class="boss-level-benefits-header">
                            <span>${t('nui_shop_level')}</span><span>${t('nui_current_name')}</span><span>${t('nui_sales_req_col')}</span><span>${t('nui_max_stock_col')}</span>
                        </div>
                        ${levels.map((l, i) => `
                            <div class="boss-level-benefits-row${i + 1 === currentLevel ? ' active' : ''}${i + 1 < currentLevel ? ' completed' : ''}">
                                <span class="boss-level-tier" style="color:${levelColors[i + 1] || '#94a3b8'}">${i + 1}</span>
                                <span>${esc(l.name)}</span>
                                <span>${l.salesRequired}</span>
                                <span>${l.maxQuantity} ${t('nui_units')}</span>
                            </div>
                        `).join('')}
                    </div>
                </div>
            </div>

            <!-- Sell Shop -->
            <div class="boss-profile-section boss-profile-danger">
                <div class="boss-profile-section-header">
                    <span class="material-symbols-outlined" style="color:var(--red)">warning</span>
                    <h3>${t('nui_danger_zone')}</h3>
                </div>
                <div class="boss-profile-section-body">
                    ${isLifetime ? `
                        <div class="boss-sell-info">
                            <p>${t('nui_sell_warning')}</p>
                            <div class="boss-sell-refund">
                                <span>${t('nui_original_price')}</span>
                                <span>$${(p.originalPrice || 0).toLocaleString()}</span>
                            </div>
                            <div class="boss-sell-refund boss-sell-refund-total">
                                <span>${t('nui_you_receive')}</span>
                                <span style="color:var(--green);font-weight:800">$${refund.toLocaleString()}</span>
                            </div>
                        </div>
                        <div class="boss-sell-confirm-wrap">
                            <label>${t('nui_type_sell_confirm')}</label>
                            <input type="text" class="boss-input boss-sell-confirm-input" id="profile-sell-input" placeholder="${t('nui_type_sell_confirm')}..." />
                            <button class="boss-btn boss-btn-danger" id="profile-sell-btn" disabled>
                                <span class="material-symbols-outlined">delete_forever</span> ${t('nui_sell_store_btn')}
                            </button>
                        </div>
                    ` : `
                        <div class="boss-sell-info">
                            <p style="color:var(--text-dim)">${t('nui_rental_no_sell_desc')}</p>
                            ${p.rentalExpires ? `<p style="color:var(--text-mid);font-size:0.75rem;">Expires: ${esc(p.rentalExpires)}</p>` : ''}
                        </div>
                    `}
                </div>
            </div>
        </div>
    `;

    // Rename handler
    const renameBtn = document.getElementById('profile-rename-btn');
    const renameInput = document.getElementById('profile-rename-input');
    if (renameBtn && renameInput) {
        renameBtn.addEventListener('click', () => {
            const newName = renameInput.value.trim();
            if (!newName || newName.length < 2) { showToast(t('nui_name_min_chars'), 'error'); return; }
            renameBtn.disabled = true;
            post('bossRenameShop', { name: newName }).then(r => {
                renameBtn.disabled = false;
                if (r && r.success) {
                    showToast(r.message, 'success');
                    post('bossGetProfile');
                } else {
                    showToast(r?.message || t('nui_failed'), 'error');
                }
            });
        });
    }

    // Sell handler
    const sellInput = document.getElementById('profile-sell-input');
    const sellBtn = document.getElementById('profile-sell-btn');
    if (sellInput && sellBtn) {
        sellInput.addEventListener('input', () => {
            sellBtn.disabled = sellInput.value.trim().toUpperCase() !== 'SELL';
        });
        sellBtn.addEventListener('click', () => {
            if (sellInput.value.trim().toUpperCase() !== 'SELL') return;
            sellBtn.disabled = true;
            post('bossSellShop').then(r => {
                if (r && r.success) {
                    showToast(r.message, 'success');
                } else {
                    sellBtn.disabled = false;
                    showToast(r?.message || t('nui_failed'), 'error');
                }
            });
        });
    }
}

// ── Gate Event Listeners ──
$('boss-gate-lifetime').addEventListener('click', () => {
    post('bossPurchase', { purchaseType: 'lifetime' }).then(r => {
        if (r && r.success) {
            showToast(r.message, 'success');
            showBossLayout('dashboard');
            post('bossGetDashboard');
        } else {
            showToast(r?.message || t('nui_purchase_failed'), 'error');
        }
    });
});

$('boss-gate-rental').addEventListener('click', () => {
    post('bossPurchase', { purchaseType: 'rental' }).then(r => {
        if (r && r.success) {
            showToast(r.message, 'success');
            showBossLayout('dashboard');
            post('bossGetDashboard');
        } else {
            showToast(r?.message || t('nui_purchase_failed'), 'error');
        }
    });
});

$('boss-gate-close').addEventListener('click', () => post('bossClose'));
$('boss-btn-exit').addEventListener('click', () => post('bossClose'));

document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') {
        if (bossMenuOpen) {
            post('bossClose');
        } else if (!$('invoice-overlay').classList.contains('hidden')) {
            closeInvoice();
        } else if (!$('success-overlay').classList.contains('hidden')) {
            closeSuccessPage();
        } else if (!$sortDropdown.classList.contains('hidden')) {
            $sortDropdown.classList.add('hidden');
        } else if (!$histOverlay.classList.contains('hidden')) {
            closeHistory();
        } else {
            post('close');
        }
    }
});
