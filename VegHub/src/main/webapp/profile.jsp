<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.veghub.dto.User"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>VegHub - My Profile</title>
<link rel="stylesheet" href="css/restaurants.css">
<style>
    /* Profile styles overrides */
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
    .profile-card {
        max-width: 500px;
        margin: 40px auto;
        background: white;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        padding: 40px;
        text-align: center;
    }
    .profile-img {
        width: 130px;
        height: 130px;
        border-radius: 50%;
        object-fit: cover;
        border: 4px solid #2E7D32;
        margin-bottom: 20px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.15);
    }
    h2 {
        color: #2E7D32;
        margin-bottom: 20px;
    }
    .info {
        text-align: left;
        margin-top: 20px;
        border-top: 1px solid #eee;
        padding-top: 20px;
    }
    .info p {
        font-size: 17px;
        margin: 12px 0;
        color: #555;
        display: flex;
        justify-content: space-between;
    }
    .info strong {
        color: #2E7D32;
    }
    button, .btn-link {
        width: 100%;
        padding: 12px;
        margin-top: 15px;
        border: none;
        border-radius: 5px;
        font-size: 16px;
        cursor: pointer;
        font-weight: bold;
        display: inline-block;
        box-sizing: border-box;
        text-align: center;
        text-decoration: none;
    }
    .edit-btn {
        background: #4CAF50;
        color: white;
    }
    .edit-btn:hover {
        background: #2E7D32;
    }
    .logout-btn {
        background: #E53935;
        color: white;
    }
    .logout-btn:hover {
        background: #C62828;
    }
    /* Edit mode styling */
    .edit-form-container {
        display: none;
        text-align: left;
        margin-top: 20px;
        border-top: 1px solid #eee;
        padding-top: 20px;
    }
    .form-group {
        margin-bottom: 15px;
    }
    .form-group label {
        display: block;
        font-weight: bold;
        margin-bottom: 5px;
        color: #333;
    }
    .form-group input, .form-group textarea {
        width: 100%;
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 5px;
        font-size: 15px;
        box-sizing: border-box;
    }
    .alert-success {
        background-color: #E8F5E9;
        color: #2E7D32;
        padding: 10px;
        border-radius: 5px;
        margin-bottom: 20px;
        font-weight: bold;
    }
    .alert-error {
        background-color: #FFEBEE;
        color: #C62828;
        padding: 10px;
        border-radius: 5px;
        margin-bottom: 20px;
        font-weight: bold;
    }
</style>
</head>
<body>

<%
User user = (User) session.getAttribute("user");
if (user == null) {
    response.sendRedirect("login.html");
    return;
}
String success = request.getParameter("success");
String error = request.getParameter("error");
%>

<nav>
    <a href="index.jsp" class="logo">🍀 VegHub</a>
    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="restaurants">Restaurants</a>
        <a href="cart">Cart</a>
        <a href="orders">My Orders</a>
        <a href="profile" style="color: #81C784; font-weight: bold;">Profile (<%= user.getUsername() %>)</a>
        <a href="logout">Logout</a>
    </div>
</nav>

<div class="container">
    <div class="profile-card">
        <img src="images/profile.png" class="profile-img" alt="Profile Image">
        <h2 id="profile-name-title"><%= user.getUsername() %></h2>

        <% if ("true".equals(success)) { %>
            <div class="alert-success">Profile updated successfully!</div>
        <% } else if (error != null) { %>
            <div class="alert-error">Failed to update profile. Please try again.</div>
        <% } %>

        <!-- Profile Detail Mode -->
        <div class="info" id="profile-info-section">
            <p><strong>Email:</strong> <span><%= user.getEmail() %></span></p>
            <p><strong>Phone:</strong> <span><%= user.getPhone() != null ? user.getPhone() : "Not Provided" %></span></p>
            <p><strong>Address:</strong> <span><%= user.getAddress() != null ? user.getAddress() : "Not Provided" %></span></p>
            <p><strong>Role:</strong> <span><%= user.getRole() %></span></p>
            
            <button class="edit-btn" onclick="toggleEditMode(true)">Edit Profile</button>
            <a href="logout" class="logout-btn btn-link">Logout</a>
        </div>

        <!-- Profile Edit Form Mode -->
        <div class="edit-form-container" id="profile-edit-section">
            <form action="profile" method="post">
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="username" value="<%= user.getUsername() %>" required>
                </div>
                <div class="form-group">
                    <label>Phone Number</label>
                    <input type="tel" name="phone" value="<%= user.getPhone() != null ? user.getPhone() : "" %>">
                </div>
                <div class="form-group">
                    <label>Address</label>
                    <textarea name="address" rows="3"><%= user.getAddress() != null ? user.getAddress() : "" %></textarea>
                </div>
                <div class="form-group">
                    <label>New Password (leave blank to keep current)</label>
                    <input type="password" name="password" placeholder="Enter new password">
                </div>
                
                <button type="submit" class="edit-btn">Save Changes</button>
                <button type="button" style="background: #9e9e9e; color: white;" onclick="toggleEditMode(false)">Cancel</button>
            </form>
        </div>
    </div>
</div>

<script>
    function toggleEditMode(showEdit) {
        var infoSec = document.getElementById("profile-info-section");
        var editSec = document.getElementById("profile-edit-section");
        
        if (showEdit) {
            infoSec.style.display = "none";
            editSec.style.display = "block";
        } else {
            infoSec.style.display = "block";
            editSec.style.display = "none";
        }
    }
</script>

<footer>
    <h3>© 2026 VegHub | Pure Vegetarian Food Delivery</h3>
</footer>

<script src="js/script.js"></script>

</body>
</html>
