<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.veghub.dto.Cart"%>
<%@ page import="com.veghub.dto.User"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>VegHub - Cart</title>
<link rel="stylesheet" href="css/restaurants.css">
<style>
    /* Styling overrides for Cart Page */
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
    table {
        width: 100%;
        border-collapse: collapse;
        background: white;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        margin-top: 20px;
        border-radius: 8px;
        overflow: hidden;
    }
    th {
        background: #2E7D32;
        color: white;
        padding: 15px;
    }
    td {
        padding: 15px;
        text-align: center;
        border-bottom: 1px solid #ddd;
    }
    img {
        width: 80px;
        height: 80px;
        border-radius: 10px;
        object-fit: cover;
    }
    .quantity {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
    }
    .quantity-btn {
        width: 30px;
        height: 30px;
        font-size: 18px;
        cursor: pointer;
        border: none;
        background: #4CAF50;
        color: white;
        border-radius: 5px;
        display: flex;
        align-items: center;
        justify-content: center;
        text-decoration: none;
        font-weight: bold;
    }
    .quantity-btn:hover {
        background: #2E7D32;
    }
    .remove-btn {
        background: #E53935;
        color: white;
        border: none;
        padding: 8px 15px;
        border-radius: 5px;
        cursor: pointer;
        text-decoration: none;
        font-size: 14px;
        display: inline-block;
    }
    .remove-btn:hover {
        background: #C62828;
    }
    .summary {
        width: 350px;
        margin-left: auto;
        margin-top: 30px;
        background: white;
        padding: 25px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        border-radius: 8px;
    }
    .summary h3 {
        margin-bottom: 15px;
        color: #2E7D32;
    }
    .summary p {
        margin: 10px 0;
        font-size: 18px;
        display: flex;
        justify-content: space-between;
    }
    .checkout-btn {
        display: block;
        text-align: center;
        width: 100%;
        padding: 12px;
        background: #2E7D32;
        color: white;
        border: none;
        border-radius: 5px;
        font-size: 18px;
        cursor: pointer;
        text-decoration: none;
        font-weight: bold;
        margin-top: 20px;
        box-sizing: border-box;
    }
    .checkout-btn:hover {
        background: #1B5E20;
    }
</style>
</head>
<body>

<%
User user = (User) session.getAttribute("user");
List<Cart> cartItems = (List<Cart>) request.getAttribute("cartItems");
%>

<nav>
    <a href="index.jsp" class="logo">🍀 VegHub</a>
    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="restaurants">Restaurants</a>
        <% if (user != null) { %>
            <a href="cart" style="color: #81C784; font-weight: bold;">Cart</a>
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
    <h2>Your Shopping Cart</h2>

    <% if (cartItems != null && !cartItems.isEmpty()) { %>
        <table>
            <tr>
                <th>Image</th>
                <th>Food Item</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Total</th>
                <th>Action</th>
            </tr>
            <%
            double subtotal = 0;
            for (Cart item : cartItems) {
                double total = item.getPrice() * item.getQuantity();
                subtotal += total;
            %>
                <tr>
                    <td><img src="<%= item.getImagePath() %>" alt="<%= item.getItemName() %>"></td>
                    <td style="font-weight: bold; color: #2E7D32;"><%= item.getItemName() %></td>
                    <td>₹<%= (int)item.getPrice() %></td>
                    <td>
                        <div class="quantity">
                            <a href="cart?action=update&cartId=<%= item.getCartId() %>&quantity=<%= item.getQuantity() - 1 %>" class="quantity-btn">-</a>
                            <span style="font-size: 18px; font-weight: bold; min-width: 20px; display: inline-block;"><%= item.getQuantity() %></span>
                            <a href="cart?action=update&cartId=<%= item.getCartId() %>&quantity=<%= item.getQuantity() + 1 %>" class="quantity-btn">+</a>
                        </div>
                    </td>
                    <td style="font-weight: bold;">₹<%= (int)total %></td>
                    <td>
                        <a href="cart?action=remove&cartId=<%= item.getCartId() %>" class="remove-btn">Remove</a>
                    </td>
                </tr>
            <% } 
               double deliveryCharge = 40.0;
               double totalToPay = subtotal + deliveryCharge;
            %>
        </table>

        <div class="summary">
            <h3>Cart Summary</h3>
            <p><span>Subtotal:</span> <strong>₹<%= (int)subtotal %></strong></p>
            <p><span>Delivery Charge:</span> <strong>₹<%= (int)deliveryCharge %></strong></p>
            <hr style="border: 0; border-top: 1px solid #ddd; margin: 15px 0;">
            <p style="font-size: 20px; color: #2E7D32;"><span>Total:</span> <strong>₹<%= (int)totalToPay %></strong></p>
            
            <a href="checkout" class="checkout-btn">
                Proceed to Checkout
            </a>
        </div>
    <% } else { %>
        <div style="text-align: center; padding: 50px; background: white; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1);">
            <h3 style="color: #555; margin-bottom: 20px;">Your cart is currently empty!</h3>
            <p>Add fresh, tasty vegetarian food from your favorite restaurants.</p>
            <a href="restaurants" class="checkout-btn" style="display: inline-block; width: auto; padding: 12px 30px; margin-top: 15px;">
                Explore Restaurants
            </a>
        </div>
    <% } %>
</div>

<footer>
    <h3>© 2026 VegHub | Pure Vegetarian Food Delivery</h3>
</footer>

</body>
</html>
