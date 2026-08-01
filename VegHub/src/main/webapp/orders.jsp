<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.veghub.dto.OrderTable"%>
<%@ page import="com.veghub.dto.OrderItem"%>
<%@ page import="com.veghub.dao.OrderItemDAO"%>
<%@ page import="com.veghub.daoimpl.OrderItemDAOImpl"%>
<%@ page import="com.veghub.dto.User"%>
<%@ page import="java.text.SimpleDateFormat"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>VegHub - My Orders</title>
<link rel="stylesheet" href="css/restaurants.css">
<style>
    /* Styling overrides for Orders Page */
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
    .order-card {
        background: white;
        padding: 25px;
        margin-bottom: 25px;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        transition: transform 0.3s;
    }
    .order-card:hover {
        transform: translateY(-2px);
    }
    .order-card h3 {
        color: #2E7D32;
        margin-bottom: 15px;
        display: flex;
        justify-content: space-between;
    }
    .order-card p {
        margin: 8px 0;
        font-size: 16px;
        color: #555;
    }
    .status {
        display: inline-block;
        background: #4CAF50;
        color: white;
        padding: 6px 15px;
        border-radius: 20px;
        margin-top: 10px;
        font-weight: bold;
        font-size: 14px;
    }
    .status-preparing {
        background-color: #FFB300;
        color: white;
    }
    .status-delivered {
        background-color: #4CAF50;
        color: white;
    }
    .btn-again {
        margin-top: 15px;
        padding: 10px 20px;
        background: #2E7D32;
        color: white;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-size: 16px;
        text-decoration: none;
        display: inline-block;
        font-weight: bold;
    }
    .btn-again:hover {
        background: #1B5E20;
    }
    .success-alert {
        background-color: #E8F5E9;
        color: #2E7D32;
        padding: 15px;
        border-radius: 8px;
        border: 1px solid #C8E6C9;
        margin-bottom: 30px;
        text-align: center;
        font-weight: bold;
    }
</style>
</head>
<body>

<%
User user = (User) session.getAttribute("user");
List<OrderTable> orderList = (List<OrderTable>) request.getAttribute("orderList");
String success = request.getParameter("success");
SimpleDateFormat sdf = new SimpleDateFormat("dd-MMM-yyyy HH:mm");
%>

<nav>
    <a href="index.jsp" class="logo">🍀 VegHub</a>
    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="restaurants">Restaurants</a>
        <% if (user != null) { %>
            <a href="cart">Cart</a>
            <a href="orders" style="color: #81C784; font-weight: bold;">My Orders</a>
            <a href="profile">Profile (<%= user.getUsername() %>)</a>
            <a href="logout">Logout</a>
        <% } else { %>
            <a href="login.html">Login</a>
            <a href="register.html">Register</a>
        <% } %>
    </div>
</nav>

<div class="container">
    <h2>Order History</h2>

    <% if ("true".equals(success)) { %>
        <div class="success-alert">
            🎉 Order Placed Successfully! Your delicious vegetarian meal is being prepared.
        </div>
    <% } %>

    <%
    if (orderList != null && !orderList.isEmpty()) {
        OrderItemDAO orderItemDAO = new OrderItemDAOImpl();
        for (OrderTable order : orderList) {
            List<OrderItem> items = orderItemDAO.getOrderItemsByOrderId(order.getOrderId());
            
            // Build item display string
            StringBuilder itemsStr = new StringBuilder();
            if (items != null) {
                for (int i = 0; i < items.size(); i++) {
                    OrderItem item = items.get(i);
                    itemsStr.append(item.getItemName()).append(" (x").append(item.getQuantity()).append(")");
                    if (i < items.size() - 1) {
                        itemsStr.append(", ");
                    }
                }
            }
    %>
        <div class="order-card">
            <h3>
                <span>Order #<%= order.getOrderId() %></span>
                <span class="status <%= "Preparing".equals(order.getOrderStatus()) ? "status-preparing" : "status-delivered" %>">
                    <%= order.getOrderStatus() %>
                </span>
            </h3>
            <p><strong>Items Ordered:</strong> <%= itemsStr.length() > 0 ? itemsStr.toString() : "No items" %></p>
            <p><strong>Delivery Address:</strong> <%= order.getDeliveryAddress() %></p>
            <p><strong>Payment Method:</strong> <%= order.getPaymentMethod() %></p>
            <p><strong>Order Date:</strong> <%= order.getOrderDate() != null ? sdf.format(order.getOrderDate()) : "N/A" %></p>
            <p><strong>Total Amount:</strong> <strong style="color: #2E7D32; font-size: 18px;">₹<%= (int)order.getTotalAmount() %></strong></p>
            
            <a href="restaurants" class="btn-again">Order Again</a>
        </div>
    <%
        }
    } else {
    %>
        <div style="text-align: center; padding: 50px; background: white; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1);">
            <h3 style="color: #555; margin-bottom: 20px;">You haven't placed any orders yet!</h3>
            <p>Ready to try some delicious vegetarian food?</p>
            <a href="restaurants" class="btn-again" style="margin-top: 15px;">Order Now</a>
        </div>
    <% } %>
</div>

<footer>
    <h3>© 2026 VegHub | Pure Vegetarian Food Delivery</h3>
</footer>

</body>
</html>
