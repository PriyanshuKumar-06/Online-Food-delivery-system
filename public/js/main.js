// Shared Utility Functions

// Zomato/Swiggy Style Toast Notification
function showToast(message, type = 'success') {
    let container = document.getElementById('toast-container');
    if (!container) {
        container = document.createElement('div');
        container.id = 'toast-container';
        document.body.appendChild(container);
    }

    const toast = document.createElement('div');
    toast.className = `toast ${type}`;
    
    // Icon based on type
    const icon = type === 'success' ? '✓' : '✕';
    toast.innerHTML = `<span style="font-weight:bold; font-size: 1.1rem; color: ${type === 'success' ? 'var(--toast-success)' : 'var(--toast-error)'}">${icon}</span> <span style="line-height:1.4;">${message}</span>`;

    container.appendChild(toast);

    setTimeout(() => {
        toast.classList.add('fade-out');
        setTimeout(() => toast.remove(), 300); // Wait for fade-out animation
    }, 3000);
}

async function apiFetch(url, options = {}) {
    const defaultHeaders = {
        'Content-Type': 'application/json',
    };

    const finalOptions = {
        ...options,
        headers: {
            ...defaultHeaders,
            ...options.headers,
        },
    };

    if (finalOptions.body && typeof finalOptions.body !== 'string') {
        finalOptions.body = JSON.stringify(finalOptions.body);
    }

    try {
        const response = await fetch(url, finalOptions);
        const data = await response.json();
        
        if (!response.ok) {
            throw new Error(data.error || 'API Error');
        }
        
        return data;
    } catch (error) {
        console.error('Fetch Error:', error);
        if (!options.silent) {
            showToast(error.message, 'error');
        }
        throw error;
    }
}

function getCart() {
    const cart = localStorage.getItem('food_cart');
    return cart ? JSON.parse(cart) : [];
}

function setCart(cart) {
    localStorage.setItem('food_cart', JSON.stringify(cart));
}

function clearCart() {
    localStorage.removeItem('food_cart');
}

async function checkSession() {
    try {
        const user = await apiFetch('/api/auth/me', { silent: true });
        if (user && user.user_id) {
            let loginNav = document.getElementById('nav-login');
            if(loginNav) loginNav.classList.add('hidden');
            let regNav = document.getElementById('nav-register');
            if(regNav) regNav.classList.add('hidden');
            let outNav = document.getElementById('nav-logout');
            if(outNav) outNav.classList.remove('hidden');
            
            let greeting = document.getElementById('user-greeting');
            if (greeting) {
                greeting.textContent = `Hi, ${user.name}`;
                greeting.classList.remove('hidden');
            }
            return user;
        }
    } catch (error) {
        // Not logged in
        let loginNav = document.getElementById('nav-login');
        if(loginNav) loginNav.classList.remove('hidden');
        let regNav = document.getElementById('nav-register');
        if(regNav) regNav.classList.remove('hidden');
        let outNav = document.getElementById('nav-logout');
        if(outNav) outNav.classList.add('hidden');
        
        let greeting = document.getElementById('user-greeting');
        if (greeting) greeting.classList.add('hidden');
        
        return null;
    }
}

async function logout() {
    try {
        await apiFetch('/api/auth/logout', { method: 'POST' });
        clearCart();
        window.location.href = '/login.html';
    } catch (e) {
        console.error(e);
    }
}

// Theme Logic
function initTheme() {
    const savedTheme = localStorage.getItem('theme');
    const prefersDark = window.matchMedia('(prefers-color-scheme: dark)').matches;
    
    if (savedTheme === 'dark' || (!savedTheme && prefersDark)) {
        document.documentElement.setAttribute('data-theme', 'dark');
    } else {
        document.documentElement.setAttribute('data-theme', 'light');
    }
}

function toggleTheme() {
    const isDark = document.documentElement.getAttribute('data-theme') === 'dark';
    const newTheme = isDark ? 'light' : 'dark';
    document.documentElement.setAttribute('data-theme', newTheme);
    localStorage.setItem('theme', newTheme);
    updateThemeIcon(newTheme);
}

function updateThemeIcon(theme) {
    const btn = document.getElementById('theme-toggle-btn');
    if (btn) btn.innerHTML = theme === 'dark' ? '☀️' : '🌙';
}

initTheme();

// Global enforcement of login
document.addEventListener('DOMContentLoaded', async () => {
    updateThemeIcon(document.documentElement.getAttribute('data-theme'));
    
    const user = await checkSession();
    
    const currentPath = window.location.pathname;
    const isAuthPage = currentPath.includes('login.html') || currentPath.includes('register.html');
    
    // Globally enforce login
    if (!user && !isAuthPage) {
        // Unauthenticated user trying to access secure pages
        window.location.href = '/login.html';
    } else if (user && isAuthPage) {
        // Authenticated user trying to access login/register
        window.location.href = '/index.html';
    }

    const logoutBtn = document.getElementById('nav-logout');
    if (logoutBtn) {
        logoutBtn.addEventListener("click", (e) => {
            e.preventDefault();
            logout();
        });
    }
});
