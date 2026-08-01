package com.veghub.servlet;

import java.io.IOException;
import java.util.List;

import com.veghub.dao.CartDAO;
import com.veghub.dao.OrderDAO;
import com.veghub.dao.OrderItemDAO;
import com.veghub.daoimpl.CartDAOImpl;
import com.veghub.daoimpl.OrderDAOImpl;
import com.veghub.daoimpl.OrderItemDAOImpl;
import com.veghub.dto.Cart;
import com.veghub.dto.OrderItem;
import com.veghub.dto.OrderTable;
import com.veghub.dto.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.html");
            return;
        }

        CartDAO cartDAO = new CartDAOImpl();
        List<Cart> cartItems = cartDAO.getCartByUserId(user.getUserId());

        if (cartItems.isEmpty()) {
            response.sendRedirect("cart");
            return;
        }

        double subtotal = 0;
        for (Cart item : cartItems) {
            subtotal += item.getPrice() * item.getQuantity();
        }

        double deliveryCharge = 40.0;
        double total = subtotal + deliveryCharge;

        request.setAttribute("cartItems", cartItems);
        request.setAttribute("subtotal", subtotal);
        request.setAttribute("deliveryCharge", deliveryCharge);
        request.setAttribute("total", total);

        request.getRequestDispatcher("checkout.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.html");
            return;
        }

        String deliveryAddress = request.getParameter("address");
        String paymentMethod = request.getParameter("paymentMethod");

        if (deliveryAddress == null || deliveryAddress.trim().isEmpty()
                || paymentMethod == null) {
            response.sendRedirect("checkout?error=missing_fields");
            return;
        }

        CartDAO cartDAO = new CartDAOImpl();
        List<Cart> cartItems = cartDAO.getCartByUserId(user.getUserId());

        if (cartItems.isEmpty()) {
            response.sendRedirect("cart");
            return;
        }

        double subtotal = 0;
        for (Cart item : cartItems) {
            subtotal += item.getPrice() * item.getQuantity();
        }

        double deliveryCharge = 40.0;
        double totalAmount = subtotal + deliveryCharge;

        // Create Order
        OrderTable order = new OrderTable();
        order.setUserId(user.getUserId());
        order.setTotalAmount(totalAmount);
        order.setDeliveryAddress(deliveryAddress);
        order.setPaymentMethod(paymentMethod);
        order.setOrderStatus("Preparing");

        OrderDAO orderDAO = new OrderDAOImpl();
        int orderId = orderDAO.addOrder(order);

        if (orderId > 0) {

            // Save Order Items
            OrderItemDAO orderItemDAO = new OrderItemDAOImpl();

            for (Cart cart : cartItems) {

                OrderItem item = new OrderItem();

                item.setOrderId(orderId);
                item.setMenuId(cart.getMenuId());
                item.setQuantity(cart.getQuantity());
                item.setItemTotal(cart.getPrice() * cart.getQuantity());

                orderItemDAO.addOrderItem(item);
            }

            // Clear Cart
            cartDAO.clearCart(user.getUserId());

            // Send data back to checkout.jsp for popup
            request.setAttribute("orderSuccess", true);
            request.setAttribute("orderId", orderId);
            request.setAttribute("totalAmount", (int) totalAmount);
            request.setAttribute("deliveryAddress", deliveryAddress);

            request.getRequestDispatcher("checkout.jsp")
                   .forward(request, response);

        } else {
            response.sendRedirect("checkout?error=order_failed");
        }
    }
}