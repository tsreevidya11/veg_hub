<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.veghub.dto.Cart"%>
<%@ page import="com.veghub.dto.User"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>VegHub - Checkout</title>
<link rel="stylesheet" href="css/restaurants.css">
<style>
    /* Styling overrides for Checkout Page */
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
    .container {
        width: 90%;
        margin: 30px auto;
        display: flex;
        gap: 30px;
        flex-wrap: wrap;
    }
    .form-box {
        flex: 2;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        min-width: 320px;
    }
    .summary {
        flex: 1;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        height: fit-content;
        min-width: 280px;
    }
    h2 {
        color: #2E7D32;
        margin-bottom: 20px;
    }
    label {
        display: block;
        margin-top: 15px;
        font-weight: bold;
        color: #333;
    }
    input, textarea, select {
        width: 100%;
        padding: 12px;
        margin-top: 5px;
        border: 1px solid #ccc;
        border-radius: 5px;
        font-size: 16px;
        box-sizing: border-box;
    }
    textarea {
        resize: none;
    }
    button {
        width: 100%;
        padding: 14px;
        margin-top: 25px;
        background: #2E7D32;
        color: white;
        border: none;
        border-radius: 5px;
        font-size: 18px;
        cursor: pointer;
        font-weight: bold;
        transition: background 0.3s;
    }
    button:hover {
        background: #1B5E20;
    }
    .summary p {
        margin: 12px 0;
        font-size: 17px;
        display: flex;
        justify-content: space-between;
    }
    /* Order Success Modal */
.modal {
    display: none;
    position: fixed;
    z-index: 1000;
    left: 0;
    top: 0;
    width: 100%;
    height: 100%;
    background: rgba(0, 0, 0, 0.5);
    justify-content: center;
    align-items: center;
}

.modal-content {
    background: white;
    width: 90%;
    max-width: 420px;
    padding: 30px;
    border-radius: 20px;
    text-align: center;
    animation: popup 0.3s ease;
    box-shadow: 0 8px 25px rgba(0,0,0,0.2);
}

.success-icon {
    width: 70px;
    height: 70px;
    background: #2E7D32;
    color: white;
    font-size: 40px;
    font-weight: bold;
    border-radius: 50%;
    margin: 0 auto 15px;
    display: flex;
    justify-content: center;
    align-items: center;
}

.order-details {
    background: #f9f9f9;
    padding: 15px;
    border-radius: 12px;
    margin: 15px 0;
    text-align: left;
}

.modal-buttons {
    display: flex;
    gap: 10px;
    justify-content: center;
}

.track-btn, .continue-btn {
    padding: 10px 18px;
    border: none;
    border-radius: 10px;
    cursor: pointer;
    font-weight: bold;
}

.track-btn {
    background: #2E7D32;
    color: white;
}

.continue-btn {
    background: #f1f1f1;
    color: #333;
}

@keyframes popup {
    from {
        transform: scale(0.8);
        opacity: 0;
    }
    to {
        transform: scale(1);
        opacity: 1;
    }
}
</style>
</head>
<body>

<%
User user = (User) session.getAttribute("user");
List<Cart> cartItems = (List<Cart>) request.getAttribute("cartItems");
Double subtotal = (Double) request.getAttribute("subtotal");
Double deliveryCharge = (Double) request.getAttribute("deliveryCharge");
Double total = (Double) request.getAttribute("total");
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
    <div class="form-box">
        <h2>Delivery Details</h2>
        <form action="checkout" method="post">
            <label>Full Name</label>
            <input type="text" value="<%= user != null ? user.getUsername() : "" %>" readonly style="background: #f9f9f9; color: #555;">

            <label>Mobile Number</label>
            <input type="tel" value="<%= user != null && user.getPhone() != null ? user.getPhone() : "" %>" placeholder="Enter mobile number" required name="phone">

            <label>Email</label>
            <input type="email" value="<%= user != null ? user.getEmail() : "" %>" readonly style="background: #f9f9f9; color: #555;">

            <label>Delivery Address</label>
            <textarea rows="4" placeholder="Enter delivery address" required name="address"><%= user != null && user.getAddress() != null ? user.getAddress() : "" %></textarea>

            <label>Payment Method</label>
            <select name="paymentMethod">
                <option value="UPI">UPI</option>
                <option value="Credit Card">Credit Card</option>
                <option value="Debit Card">Debit Card</option>
                <option value="Cash On Delivery">Cash On Delivery</option>
            </select>

            <button type="submit">Place Order</button>
        </form>
    </div>

    <div class="summary">
        <h2>Order Summary</h2>
        <div style="max-height: 250px; overflow-y: auto; margin-bottom: 20px; border-bottom: 1px solid #ddd; padding-bottom: 10px;">
            <%
            if (cartItems != null) {
                for (Cart item : cartItems) {
            %>
                <p>
                    <span><%= item.getItemName() %> × <%= item.getQuantity() %></span>
                    <strong>₹<%= (int)(item.getPrice() * item.getQuantity()) %></strong>
                </p>
            <%
                }
            }
            %>
        </div>

        <p><span>Subtotal:</span> <strong>₹<%= subtotal != null ? subtotal.intValue() : 0 %></strong></p>
        <p><span>Delivery Charge:</span> <strong>₹<%= deliveryCharge != null ? deliveryCharge.intValue() : 40 %></strong></p>
        <hr style="border: 0; border-top: 1px solid #ddd; margin: 15px 0;">
        <p style="font-size: 20px; color: #2E7D32;"><span>Total:</span> <strong>₹<%= total != null ? total.intValue() : 0 %></strong></p>
    </div>
</div>

<footer>
    <h3>© 2026 VegHub | Pure Vegetarian Food Delivery</h3>
</footer>
<!-- Order Success Popup -->
<div id="successModal" class="modal">
    <div class="modal-content">
        <div class="success-icon">✔</div>

        <h2>Order Placed Successfully!</h2>

        <p>
            Thank you for ordering with VegHub.
            Your food is being prepared and will be delivered soon.
        </p>

        <div class="order-details">
            <p><strong>Order ID:</strong> ${orderId}</p>
            <p><strong>Total Amount:</strong> ₹${totalAmount}</p>
            <p><strong>Estimated Delivery:</strong> 30 mins</p>
            <p><strong>Delivery Address:</strong> ${deliveryAddress}</p>
        </div>

        <div class="modal-buttons">
            <button class="track-btn"
                    onclick="window.location.href='orders'">
                Track Order
            </button>

            <button class="continue-btn"
                    onclick="window.location.href='restaurants'">
                Continue Shopping
            </button>
        </div>
    </div>
</div>
<script>
function showSuccessModal() {
    document.getElementById("successModal").style.display = "flex";
}

<% if(request.getAttribute("orderSuccess") != null) { %>
    showSuccessModal();
<% } %>
</script>

</body>
</html>
