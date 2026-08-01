<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.veghub.dto.Restaurant"%>
<%@ page import="com.veghub.dto.User"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>VegHub - Restaurants</title>
<link rel="stylesheet" href="css/restaurants.css">
<style>
    /* Navigation styling to match home page and other JSPs */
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
    }
    nav .nav-links a:hover {
        color: #81C784;
    }
</style>
</head>
<body>

<%
User user = (User) session.getAttribute("user");
List<Restaurant> restaurants = (List<Restaurant>) request.getAttribute("restaurants");
%>

<nav>
    <a href="index.jsp" class="logo">🍀 VegHub</a>
    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="restaurants" style="color: #81C784; font-weight: bold;">Restaurants</a>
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
    <h2>Choose Your Favorite Restaurant</h2>

    <div class="restaurant-container">
        <%
        if (restaurants != null && !restaurants.isEmpty()) {
            for (Restaurant r : restaurants) {
        %>
            <div class="card">
                <img src="<%= r.getImagePath() %>" alt="<%= r.getName() %>">
                <div class="card-body">
                    <h3><%= r.getName() %></h3>
                    <p><strong>📍 Address:</strong> <%= r.getAddress() %></p>
                    <p><strong>🍽 Cuisine:</strong> <%= r.getCuisineType() %></p>
                    <p><strong>⭐ Rating:</strong> <%= r.getRating() %></p>
                    <p><strong>🚚 Delivery:</strong> <%= r.getDeliveryTime() %></p>
                    <a href="menu?restaurantId=<%= r.getRestaurantId() %>">
                        <button>View Menu</button>
                    </a>
                </div>
            </div>
        <%
            }
        } else {
        %>
            <div style="width: 100%; text-align: center; padding: 40px;">
                <h2>No Restaurants Available</h2>
                <p>Please insert restaurant records into the database.</p>
            </div>
        <%
        }
        %>
    </div>
</div>

<footer>
    <h3>© 2026 VegHub | Pure Vegetarian Food Delivery</h3>
</footer>

</body>
</html>