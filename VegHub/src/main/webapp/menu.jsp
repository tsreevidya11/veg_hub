<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.veghub.dto.Menu"%>
<%@ page import="com.veghub.dto.Restaurant"%>
<%@ page import="com.veghub.dto.User"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>VegHub - Menu</title>
<link rel="stylesheet" href="css/restaurants.css">
<style>
    /* Swiggy/Zomato Style Menu Page Design System */
    .menu-container {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(420px, 1fr));
        gap: 24px;
        margin-top: 30px;
    }
    
    .restaurant-banner {
        background: linear-gradient(135deg, #1B5E20, #2E7D32);
        color: white;
        padding: 32px 40px;
        border-radius: 20px;
        margin-bottom: 40px;
        box-shadow: 0 10px 25px rgba(27, 94, 32, 0.18);
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 20px;
    }
    
    .restaurant-banner h2 {
        font-size: 2.2rem;
        margin-bottom: 8px;
        color: white;
        font-weight: 800;
    }
    
    .restaurant-banner p {
        font-size: 1rem;
        margin: 4px 0;
        opacity: 0.95;
    }
    .banner-rating-badge {
        background: rgba(255, 255, 255, 0.2);
        backdrop-filter: blur(10px);
        padding: 10px 20px;
        border-radius: 16px;
        text-align: center;
        border: 1px solid rgba(255, 255, 255, 0.3);
    }
    
    .banner-rating-badge .score {
        font-size: 24px;
        font-weight: 800;
        color: #FFE082;
    }
    /* Swiggy/Zomato Structured Dish Card Component */
    .swiggy-card {
        background: #FFFFFF;
        border-radius: 18px;
        padding: 20px;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
        border: 1px solid #E2E8F0;
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        gap: 16px;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        position: relative;
    }
    .swiggy-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 12px 30px rgba(46, 125, 50, 0.12);
        border-color: #A5D6A7;
    }
    /* Left Info Column */
    .swiggy-info {
        flex: 1;
        display: flex;
        flex-direction: column;
    }
    /* Green Pure-Veg Dot Badge */
    .veg-symbol {
        width: 18px;
        height: 18px;
        border: 2px solid #2E7D32;
        padding: 2px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border-radius: 4px;
        margin-bottom: 8px;
    }
    .veg-symbol::after {
        content: '';
        width: 8px;
        height: 8px;
        background-color: #2E7D32;
        border-radius: 50%;
    }
    .swiggy-title {
        font-size: 18px;
        font-weight: 700;
        color: #1E293B;
        margin-bottom: 4px;
    }
    .swiggy-price {
        font-size: 17px;
        font-weight: 800;
        color: #2E7D32;
        margin-bottom: 6px;
    }
    .swiggy-rating-row {
        display: flex;
        align-items: center;
        gap: 8px;
        margin-bottom: 8px;
        font-size: 13px;
    }
    .star-pill {
        background-color: #E8F5E9;
        color: #1B5E20;
        padding: 2px 8px;
        border-radius: 12px;
        font-weight: 700;
    }
    .badge-status {
        display: inline-block;
        padding: 3px 10px;
        font-size: 12px;
        font-weight: 700;
        border-radius: 12px;
    }
    .badge-available {
        background-color: #E8F5E9;
        color: #2E7D32;
    }
    .badge-unavailable {
        background-color: #FFEBEE;
        color: #C62828;
    }
    .swiggy-desc {
        font-size: 13px;
        color: #64748B;
        line-height: 1.5;
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }
    /* Right Media & Action Column */
    .swiggy-media {
        position: relative;
        width: 130px;
        display: flex;
        flex-direction: column;
        align-items: center;
        flex-shrink: 0;
    }
    .swiggy-media img {
        width: 130px;
        height: 120px;
        object-fit: cover;
        border-radius: 14px;
        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
    }
    /* Swiggy ADD Button Overlay */
    .btn-swiggy-add {
        position: absolute;
        bottom: -12px;
        background: #FFFFFF;
        color: #2E7D32;
        border: 2px solid #2E7D32;
        padding: 8px 24px;
        border-radius: 25px;
        font-size: 14px;
        font-weight: 800;
        text-decoration: none;
        text-transform: uppercase;
        box-shadow: 0 4px 12px rgba(46, 125, 50, 0.25);
        transition: all 0.2s ease;
    }
    .btn-swiggy-add:hover {
        background: #2E7D32;
        color: #FFFFFF;
        transform: scale(1.05);
    }
    .btn-swiggy-disabled {
        position: absolute;
        bottom: -12px;
        background: #F1F5F9;
        color: #94A3B8;
        border: 1px solid #CBD5E1;
        padding: 6px 16px;
        border-radius: 25px;
        font-size: 12px;
        font-weight: 700;
        cursor: not-allowed;
    }
    /* Nav Styling */
    nav {
        background: #1B5E20;
        padding: 15px 50px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }
    nav .logo {
        color: white;
        font-size: 24px;
        font-weight: bold;
        text-decoration: none;
    }
    nav .nav-links a {
        color: white;
        text-decoration: none;
        margin-left: 20px;
        font-size: 16px;
        transition: color 0.3s;
    }
    nav .nav-links a:hover {
        color: #81C784;
    }
    /* Responsive adjustment for small screens */
    @media (max-width: 500px) {
        .menu-container {
            grid-template-columns: 1fr;
        }
        .swiggy-card {
            flex-direction: column-reverse;
            align-items: stretch;
        }
        .swiggy-media {
            width: 100%;
        }
        .swiggy-media img {
            width: 100%;
            height: 160px;
        }
        .btn-swiggy-add, .btn-swiggy-disabled {
            position: relative;
            bottom: 0;
            margin-top: 10px;
            text-align: center;
        }
    }
</style>
</head>
<body>
<%
User user = (User) session.getAttribute("user");
Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
List<Menu> menuList = (List<Menu>) request.getAttribute("menuList");
%>
<nav>
    <a href="index.jsp" class="logo">🍀 VegHub</a>
    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="restaurants">Restaurants</a>
        <% if (user != null) { %>
            <a href="cart">Cart</a>
            <a href="orders">My Orders</a>
            <a href="profile">Profile (<%= user.getUsername() %>)</a>
            <a href="logout">Logout</a>
        <% } else { %>
            <a href="login.html">Login</a>
            <a href="register.html">Register</a>
        <% } %>
    </div>
</nav>
<div class="container">
    <% if (restaurant != null) { %>
        <div class="restaurant-banner">
            <div>
                <h2><%= restaurant.getName() %></h2>
                <p>📍 <strong>Address:</strong> <%= restaurant.getAddress() %></p>
                <p>📞 <strong>Phone:</strong> <%= restaurant.getPhone() != null ? restaurant.getPhone() : "N/A" %></p>
                <p>🍽 <strong>Cuisine:</strong> <%= restaurant.getCuisineType() %></p>
            </div>
            <div class="banner-rating-badge">
                <div class="score">⭐ <%= restaurant.getRating() %></div>
                <div style="font-size: 12px; opacity: 0.9;">Out of 5.0</div>
            </div>
        </div>
    <% } %>
    <h2 style="color: #2E7D32; font-size: 26px; font-weight: 800; margin-bottom: 10px;">Recommended Pure-Veg Dishes</h2>
    <p style="color: #64748B; margin-bottom: 20px;">Freshly prepared vegetarian meals delivered straight from the kitchen</p>
    <div class="menu-container">
        <%
        if (menuList != null && !menuList.isEmpty()) {
            for (Menu item : menuList) {
        %>
            <!-- Swiggy / Zomato Structured Menu Card -->
            <div class="swiggy-card">
                <div class="swiggy-info">
                    <div class="veg-symbol" title="100% Pure Vegetarian"></div>
                    <h3 class="swiggy-title"><%= item.getItemName() %></h3>
                    <div class="swiggy-price">₹<%= (int)item.getPrice() %></div>
                    
                    <div class="swiggy-rating-row">
                        <span class="star-pill">⭐ <%= item.getRating() %></span>
                        <% if (item.isAvailable()) { %>
                            <span class="badge-status badge-available">In Stock</span>
                        <% } else { %>
                            <span class="badge-status badge-unavailable">Out of Stock</span>
                        <% } %>
                    </div>
                    
                    <p class="swiggy-desc"><%= item.getDescription() %></p>
                </div>
                <div class="swiggy-media">
                    <img src="<%= item.getImagePath() %>" alt="<%= item.getItemName() %>">
                    <% if (item.isAvailable()) { %>
                        <a href="cart?action=add&menuId=<%= item.getMenuId() %>&restaurantId=<%= item.getRestaurantId() %>" class="btn-swiggy-add">
                            ADD +
                        </a>
                    <% } else { %>
                        <button class="btn-swiggy-disabled" disabled>Sold Out</button>
                    <% } %>
                </div>
            </div>
        <%
            }
        } else {
        %>
            <div style="grid-column: 1/-1; text-align: center; padding: 50px;">
                <h3>No menu items found.</h3>
            </div>
        <% } %>
    </div>
</div>
<footer>
    <h3>© 2026 VegHub | Pure Vegetarian Food Delivery</h3>
</footer>
</body>
</html>
