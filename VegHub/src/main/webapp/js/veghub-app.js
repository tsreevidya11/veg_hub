/* =====================================================================
   VegHub Application Client-Side JS (js/veghub-app.js)
   Handles Dark Mode, Live Search, Category Filtering, Quantity Counters,
   and Floating Cart Badge updates.
===================================================================== */

document.addEventListener('DOMContentLoaded', () => {
    initTheme();
    initSkeletonLoader();
});

/* Dark Mode Theme Handler */
function initTheme() {
    const savedTheme = localStorage.getItem('veghub_theme');
    if (savedTheme === 'dark') {
        document.body.classList.add('dark-mode');
        updateThemeIcon('☀️');
    } else {
        updateThemeIcon('🌙');
    }
}

function toggleDarkMode() {
    document.body.classList.toggle('dark-mode');
    const isDark = document.body.classList.contains('dark-mode');
    localStorage.setItem('veghub_theme', isDark ? 'dark' : 'light');
    updateThemeIcon(isDark ? '☀️' : '🌙');
}

function updateThemeIcon(icon) {
    const btns = document.querySelectorAll('.vh-theme-btn');
    btns.forEach(btn => btn.innerText = icon);
}

/* Skeleton Loader Hide Handler */
function initSkeletonLoader() {
    setTimeout(() => {
        const skeletons = document.querySelectorAll('.vh-skeleton-card');
        skeletons.forEach(el => el.style.display = 'none');
        
        const realContent = document.querySelectorAll('.vh-restaurant-card, .vh-menu-card');
        realContent.forEach(el => el.style.display = '');
    }, 300);
}

/* Live Search Filter */
function filterSearch(inputId, cardClass) {
    const input = document.getElementById(inputId);
    if (!input) return;
    const query = input.value.toLowerCase().trim();
    const cards = document.querySelectorAll('.' + cardClass);
    
    let visibleCount = 0;
    cards.forEach(card => {
        const text = card.innerText.toLowerCase();
        if (text.includes(query)) {
            card.style.display = '';
            visibleCount++;
        } else {
            card.style.display = 'none';
        }
    });

    // Update count chip if exists
    const countChip = document.getElementById('itemCountChip');
    if (countChip) {
        countChip.innerText = visibleCount + ' Available';
    }
}

/* Category Tab Filter */
function filterCategory(catName, tabBtn, cardClass) {
    // Update tab active states
    const tabs = document.querySelectorAll('.vh-cat-tab');
    tabs.forEach(t => t.classList.remove('active'));
    if (tabBtn) tabBtn.classList.add('active');

    const cards = document.querySelectorAll('.' + cardClass);
    let visibleCount = 0;
    
    cards.forEach(card => {
        const cuisine = card.getAttribute('data-cuisine') || card.innerText;
        if (catName === 'All' || cuisine.toLowerCase().includes(catName.toLowerCase())) {
            card.style.display = '';
            visibleCount++;
        } else {
            card.style.display = 'none';
        }
    });

    const countChip = document.getElementById('itemCountChip');
    if (countChip) {
        countChip.innerText = visibleCount + ' Available';
    }
}

/* Quantity Adjuster */
function changeQty(btn, delta) {
    const container = btn.parentElement;
    const valSpan = container.querySelector('.vh-qty-val');
    let current = parseInt(valSpan.innerText, 10) || 1;
    current += delta;
    if (current < 1) current = 1;
    if (current > 10) current = 10;
    valSpan.innerText = current;

    // Update the Add to cart link href quantity param if present
    const addBtn = container.parentElement.querySelector('.vh-btn-add');
    if (addBtn && addBtn.href) {
        const url = new URL(addBtn.href, window.location.origin);
        url.searchParams.set('quantity', current);
        addBtn.href = url.pathname + url.search;
    }
}

/* Dynamic Floating Cart Badge Update */
function updateCartCount(count) {
    const badges = document.querySelectorAll('.vh-cart-count-badge, .vh-float-badge');
    badges.forEach(b => b.innerText = count);
}
