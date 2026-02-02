/**
 * ADMIN DASHBOARD JAVASCRIPT - Frontend Management Interface
 * 
 * Purpose: Provides comprehensive admin management interface for Dbrand e-commerce system
 * 
 * Key Features:
 * - User authentication and session management
 * - Real-time data loading and display
 * - CRUD operations for users, shoes, orders, payments
 * - Interactive modals for data editing
 * - Dashboard statistics and analytics
 * - Responsive design with dynamic content
 * 
 * Architecture:
 * - Vanilla JavaScript for lightweight performance
 * - Modular function design for maintainability
 * - Event-driven programming for user interactions
 * - RESTful API integration with backend
 * 
 * Security:
 * - JWT token-based authentication
 * - Role-based access control (ADMIN only)
 * - Secure token storage and management
 * - Automatic session handling
 * 
 * Advantages:
 * - No framework dependencies (lightweight)
 * - Fast loading and execution
 * - Easy to maintain and extend
 * - Complete admin functionality
 * - Real-time data synchronization
 */

// Dbrand Admin Dashboard JavaScript

/**
 * API Configuration
 * 
 * Purpose: Centralized API endpoint configuration
 * Advantage: Easy environment switching and maintenance
 */
const API_BASE_URL = window.location.hostname === 'localhost' 
    ? 'http://localhost:8080/api' 
    : `${window.location.protocol}//${window.location.hostname}:8080/api`;

/**
 * State Management
 * 
 * Purpose: Global application state
 * Advantage: Centralized state for consistent behavior
 */
let authToken = localStorage.getItem('adminToken');
let currentUser = null;

/**
 * DOM Element References
 * 
 * Purpose: Cached DOM elements for performance
 * Advantage: Avoids repeated DOM queries
 */
const loginScreen = document.getElementById('loginScreen');
const dashboardScreen = document.getElementById('dashboardScreen');
const loginForm = document.getElementById('loginForm');
const loginError = document.getElementById('loginError');
const loadingOverlay = document.getElementById('loadingOverlay');

// Navigation elements
const navLinks = document.querySelectorAll('.nav-link');
const contentSections = document.querySelectorAll('.content-section');

/**
 * Application Initialization
 * 
 * Purpose: Sets up event listeners and checks authentication
 * Advantage: Ensures proper application startup
 */
document.addEventListener('DOMContentLoaded', function() {
    initializeEventListeners();
    checkAuthentication();
});

/**
 * Event Listener Setup
 * 
 * Purpose: Binds all UI interactions to their handlers
 * Advantage: Centralized event management
 */
function initializeEventListeners() {
    // Authentication events
    loginForm.addEventListener('submit', handleLogin);
    document.getElementById('logoutBtn').addEventListener('click', handleLogout);
    
    // Navigation events
    navLinks.forEach(link => {
        link.addEventListener('click', handleNavigation);
    });
    
    // Data refresh events
    document.getElementById('refreshUsers').addEventListener('click', loadUsers);
    document.getElementById('refreshOrders').addEventListener('click', loadOrders);
    document.getElementById('refreshPayments').addEventListener('click', loadPayments);
    
    // Modal events
    document.querySelectorAll('.close').forEach(closeBtn => {
        closeBtn.addEventListener('click', closeModal);
    });
    
    document.querySelectorAll('.cancel').forEach(cancelBtn => {
        cancelBtn.addEventListener('click', closeModal);
    });
    
    // Form submission events
    document.getElementById('userEditForm').addEventListener('submit', handleUserEdit);
    document.getElementById('orderEditForm').addEventListener('submit', handleOrderEdit);
    
    // Delivery days change event
    document.getElementById('deliveryDays').addEventListener('change', handleDeliveryDaysChange);
    
    // Modal close on outside click
    window.addEventListener('click', function(event) {
        if (event.target.classList.contains('modal')) {
            closeModal();
        }
    });
}

// Authentication
function checkAuthentication() {
    if (authToken) {
        showDashboard();
        loadDashboardData();
    } else {
        showLogin();
    }
}

async function handleLogin(event) {
    event.preventDefault();
    showLoading();
    
    const formData = new FormData(loginForm);
    const loginData = {
        email: formData.get('email'),
        password: formData.get('password')
    };
    
    try {
        const response = await fetch(`${API_BASE_URL}/auth/login`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify(loginData)
        });
        
        const data = await response.json();
        
        if (response.ok) {
            if (data.role === 'ADMIN') {
                authToken = data.token;
                currentUser = data;
                localStorage.setItem('adminToken', authToken);
                showDashboard();
                loadDashboardData();
                loginError.textContent = '';
            } else {
                loginError.textContent = 'Access denied. Admin role required.';
            }
        } else {
            loginError.textContent = data.message || 'Login failed';
        }
    } catch (error) {
        loginError.textContent = 'Network error. Please try again.';
    } finally {
        hideLoading();
    }
}

function handleLogout() {
    authToken = null;
    currentUser = null;
    localStorage.removeItem('adminToken');
    showLogin();
}

function showLogin() {
    loginScreen.classList.remove('hidden');
    dashboardScreen.classList.add('hidden');
    document.getElementById('adminName').textContent = 'Admin';
}

function showDashboard() {
    loginScreen.classList.add('hidden');
    dashboardScreen.classList.remove('hidden');
    document.getElementById('adminName').textContent = currentUser?.name || 'Admin';
}

// Navigation
function handleNavigation(event) {
    event.preventDefault();
    const targetSection = event.target.dataset.section;
    
    // Update active nav link
    navLinks.forEach(link => link.classList.remove('active'));
    event.target.classList.add('active');
    
    // Show target section
    contentSections.forEach(section => section.classList.remove('active'));
    document.getElementById(targetSection).classList.add('active');
    
    // Load data for the section
    loadSectionData(targetSection);
}

// Data Loading
async function loadSectionData(section) {
    switch(section) {
        case 'dashboard':
            await loadDashboardData();
            break;
        case 'users':
            await loadUsers();
            break;
        case 'shoes':
            await loadShoes();
            break;
        case 'orders':
            await loadOrders();
            break;
        case 'payments':
            await loadPayments();
            break;
    }
}

async function loadDashboardData() {
    try {
        const [usersData, shoesData, ordersData, paymentsData] = await Promise.all([
            fetchWithAuth('/admin/users/count'),
            fetchWithAuth('/admin/shoes/count'),
            fetchWithAuth('/admin/orders/count'),
            fetchWithAuth('/admin/payments/total')
        ]);
        
        document.getElementById('totalUsers').textContent = usersData.count || 0;
        document.getElementById('totalShoes').textContent = shoesData.count || 0;
        document.getElementById('totalOrders').textContent = ordersData.count || 0;
        document.getElementById('totalRevenue').textContent = `$${(paymentsData.total || 0).toFixed(2)}`;
    } catch (error) {
        console.error('Error loading dashboard data:', error);
    }
}

async function loadUsers() {
    try {
        const users = await fetchWithAuth('/admin/users');
        const tbody = document.querySelector('#usersTable tbody');
        tbody.innerHTML = '';
        
        users.forEach(user => {
            const row = createUserRow(user);
            tbody.appendChild(row);
        });
    } catch (error) {
        console.error('Error loading users:', error);
    }
}

function createUserRow(user) {
    const row = document.createElement('tr');
    row.innerHTML = `
        <td>${user.id.substring(0, 8)}...</td>
        <td>${user.name}</td>
        <td>${user.email}</td>
        <td><span class="status-badge ${user.role === 'ADMIN' ? 'status-active' : 'status-inactive'}">${user.role}</span></td>
        <td><span class="status-badge ${user.isEnabled ? 'status-active' : 'status-inactive'}">${user.isEnabled ? 'Enabled' : 'Disabled'}</span></td>
        <td>
            <button class="btn btn-sm btn-secondary" onclick="editUser('${user.id}')">Edit</button>
            <button class="btn btn-sm btn-danger" onclick="deleteUser('${user.id}')">Delete</button>
        </td>
    `;
    return row;
}

async function loadShoes() {
    try {
        const shoes = await fetchWithAuth('/admin/shoes');
        const tbody = document.querySelector('#shoesTable tbody');
        tbody.innerHTML = '';
        
        shoes.forEach(shoe => {
            const row = createShoeRow(shoe);
            tbody.appendChild(row);
        });
    } catch (error) {
        console.error('Error loading shoes:', error);
    }
}

function createShoeRow(shoe) {
    const row = document.createElement('tr');
    row.innerHTML = `
        <td>${shoe.id.substring(0, 8)}...</td>
        <td>${shoe.name}</td>
        <td>${shoe.brand}</td>
        <td>$${shoe.price.toFixed(2)}</td>
        <td><span class="status-badge ${shoe.isActive ? 'status-active' : 'status-inactive'}">${shoe.isActive ? 'Active' : 'Inactive'}</span></td>
        <td>
            <button class="btn btn-sm btn-secondary" onclick="editShoe('${shoe.id}')">Edit</button>
            <button class="btn btn-sm btn-danger" onclick="deleteShoe('${shoe.id}')">Delete</button>
        </td>
    `;
    return row;
}

async function loadOrders() {
    try {
        const orders = await fetchWithAuth('/admin/orders');
        const tbody = document.querySelector('#ordersTable tbody');
        tbody.innerHTML = '';
        
        orders.forEach(order => {
            const row = createOrderRow(order);
            tbody.appendChild(row);
        });
    } catch (error) {
        console.error('Error loading orders:', error);
    }
}

function createOrderRow(order) {
    const row = document.createElement('tr');
    row.innerHTML = `
        <td>${order.orderNumber || 'N/A'}</td>
        <td>${order.userName || 'N/A'}</td>
        <td>$${order.totalPrice.toFixed(2)}</td>
        <td><span class="status-badge status-${order.status.toLowerCase()}">${order.status}</span></td>
        <td>${order.deliveryDate ? new Date(order.deliveryDate).toLocaleDateString() : 'N/A'}</td>
        <td>
            <button class="btn btn-sm btn-secondary" onclick="editOrder('${order.id}')">Edit</button>
        </td>
    `;
    return row;
}

async function loadPayments() {
    try {
        const payments = await fetchWithAuth('/admin/payments');
        const tbody = document.querySelector('#paymentsTable tbody');
        tbody.innerHTML = '';
        
        payments.forEach(payment => {
            const row = createPaymentRow(payment);
            tbody.appendChild(row);
        });
    } catch (error) {
        console.error('Error loading payments:', error);
    }
}

function createPaymentRow(payment) {
    const row = document.createElement('tr');
    row.innerHTML = `
        <td>${payment.id.substring(0, 8)}...</td>
        <td>${payment.orderNumber || 'N/A'}</td>
        <td>$${payment.amount.toFixed(2)}</td>
        <td><span class="status-badge status-${payment.status.toLowerCase()}">${payment.status}</span></td>
        <td>${payment.paymentDate ? new Date(payment.paymentDate).toLocaleDateString() : 'N/A'}</td>
        <td>
            <button class="btn btn-sm btn-secondary" onclick="editPayment('${payment.id}')">Edit</button>
        </td>
    `;
    return row;
}

// User Management
async function editUser(userId) {
    try {
        const user = await fetchWithAuth(`/admin/users/${userId}`);
        document.getElementById('userId').value = user.id;
        document.getElementById('userName').value = user.name;
        document.getElementById('userEmail').value = user.email;
        document.getElementById('userRole').value = user.role;
        document.getElementById('userEnabled').value = user.isEnabled.toString();
        
        document.getElementById('userModal').style.display = 'block';
    } catch (error) {
        console.error('Error loading user:', error);
    }
}

async function handleUserEdit(event) {
    event.preventDefault();
    showLoading();
    
    const userId = document.getElementById('userId').value;
    const userData = {
        name: document.getElementById('userName').value,
        email: document.getElementById('userEmail').value,
        role: document.getElementById('userRole').value,
        isEnabled: document.getElementById('userEnabled').value === 'true'
    };
    
    try {
        await fetchWithAuth(`/admin/users/${userId}`, {
            method: 'PUT',
            body: JSON.stringify(userData)
        });
        
        closeModal();
        loadUsers();
        showMessage('User updated successfully', 'success');
    } catch (error) {
        showMessage('Error updating user', 'error');
    } finally {
        hideLoading();
    }
}

async function deleteUser(userId) {
    if (!confirm('Are you sure you want to delete this user?')) return;
    
    showLoading();
    try {
        await fetchWithAuth(`/admin/users/${userId}`, {
            method: 'DELETE'
        });
        
        loadUsers();
        showMessage('User deleted successfully', 'success');
    } catch (error) {
        showMessage('Error deleting user', 'error');
    } finally {
        hideLoading();
    }
}

// Order Management
async function editOrder(orderId) {
    try {
        const order = await fetchWithAuth(`/admin/orders/${orderId}`);
        document.getElementById('orderId').value = order.id;
        document.getElementById('orderStatus').value = order.status;
        document.getElementById('deliveryDays').value = order.deliveryDays.toString();
        document.getElementById('trackingNumber').value = order.trackingNumber || '';
        
        document.getElementById('orderModal').style.display = 'block';
    } catch (error) {
        console.error('Error loading order:', error);
    }
}

async function handleOrderEdit(event) {
    event.preventDefault();
    showLoading();
    
    const orderId = document.getElementById('orderId').value;
    const deliveryDaysSelect = document.getElementById('deliveryDays');
    const deliveryDays = deliveryDaysSelect.value === 'custom' 
        ? parseInt(document.getElementById('customDays').value)
        : parseInt(deliveryDaysSelect.value);
    
    const orderData = {
        status: document.getElementById('orderStatus').value,
        deliveryDays: deliveryDays,
        trackingNumber: document.getElementById('trackingNumber').value
    };
    
    try {
        await fetchWithAuth(`/admin/orders/${orderId}/status`, {
            method: 'PUT',
            body: JSON.stringify(orderData)
        });
        
        closeModal();
        loadOrders();
        showMessage('Order updated successfully', 'success');
    } catch (error) {
        showMessage('Error updating order', 'error');
    } finally {
        hideLoading();
    }
}

function handleDeliveryDaysChange() {
    const deliveryDaysSelect = document.getElementById('deliveryDays');
    const customDaysGroup = document.getElementById('customDaysGroup');
    
    if (deliveryDaysSelect.value === 'custom') {
        customDaysGroup.style.display = 'block';
    } else {
        customDaysGroup.style.display = 'none';
    }
}

// Utility Functions
async function fetchWithAuth(endpoint, options = {}) {
    const url = `${API_BASE_URL}${endpoint}`;
    const config = {
        headers: {
            'Content-Type': 'application/json',
            'Authorization': `Bearer ${authToken}`,
            ...options.headers
        },
        ...options
    };
    
    const response = await fetch(url, config);
    
    if (!response.ok) {
        if (response.status === 401) {
            handleLogout();
            throw new Error('Authentication failed');
        }
        throw new Error(`HTTP error! status: ${response.status}`);
    }
    
    return await response.json();
}

function showLoading() {
    loadingOverlay.classList.remove('hidden');
}

function hideLoading() {
    loadingOverlay.classList.add('hidden');
}

function closeModal() {
    document.querySelectorAll('.modal').forEach(modal => {
        modal.style.display = 'none';
    });
}

function showMessage(message, type) {
    // Create toast notification
    const toast = document.createElement('div');
    toast.className = `toast ${type === 'success' ? 'success-message' : 'error-message'}`;
    toast.textContent = message;
    toast.style.position = 'fixed';
    toast.style.top = '20px';
    toast.style.right = '20px';
    toast.style.zIndex = '10000';
    toast.style.padding = '12px 20px';
    toast.style.borderRadius = '6px';
    toast.style.boxShadow = '0 4px 6px rgba(0, 0, 0, 0.1)';
    
    document.body.appendChild(toast);
    
    setTimeout(() => {
        document.body.removeChild(toast);
    }, 3000);
}

// Shoe Management
async function editShoe(shoeId) {
    try {
        const shoe = await fetchWithAuth(`/admin/shoes/${shoeId}`);
        document.getElementById('shoeId').value = shoe.id;
        document.getElementById('shoeName').value = shoe.name;
        document.getElementById('shoeBrand').value = shoe.brand;
        document.getElementById('shoePrice').value = shoe.price;
        document.getElementById('shoeActive').value = shoe.isActive.toString();
        
        document.getElementById('shoeModal').style.display = 'block';
    } catch (error) {
        console.error('Error loading shoe:', error);
    }
}

async function deleteShoe(shoeId) {
    if (!confirm('Are you sure you want to delete this shoe?')) return;
    
    showLoading();
    try {
        await fetchWithAuth(`/admin/shoes/${shoeId}`, {
            method: 'DELETE'
        });
        
        loadShoes();
        showMessage('Shoe deleted successfully', 'success');
    } catch (error) {
        showMessage('Error deleting shoe', 'error');
    } finally {
        hideLoading();
    }
}

// Payment Management
async function editPayment(paymentId) {
    try {
        const payment = await fetchWithAuth(`/admin/payments/${paymentId}`);
        document.getElementById('paymentId').value = payment.id;
        document.getElementById('paymentStatus').value = payment.status;
        
        document.getElementById('paymentModal').style.display = 'block';
    } catch (error) {
        console.error('Error loading payment:', error);
    }
}
