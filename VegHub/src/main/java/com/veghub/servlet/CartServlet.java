package com.veghub.servlet;
import java.io.IOException;
import java.util.List;
import com.veghub.dao.CartDAO;
import com.veghub.daoimpl.CartDAOImpl;
import com.veghub.dto.Cart;
import com.veghub.dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/cart")
public class CartServlet extends HttpServlet {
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
        String action = request.getParameter("action");
        if (action == null) {
            action = "view";
        }
        try {
            if (action.equals("add")) {
                int menuId = Integer.parseInt(request.getParameter("menuId"));
                int quantity = 1;
                String qStr = request.getParameter("quantity");
                if (qStr != null) {
                    quantity = Integer.parseInt(qStr);
                }
                Cart existingItem = cartDAO.getCartItem(user.getUserId(), menuId);
                if (existingItem != null) {
                    cartDAO.updateQuantity(existingItem.getCartId(), existingItem.getQuantity() + quantity);
                } else {
                    Cart cart = new Cart();
                    cart.setUserId(user.getUserId());
                    cart.setMenuId(menuId);
                    cart.setQuantity(quantity);
                    cartDAO.addToCart(cart);
                }
                
                // Redirect to menu page or cart page
                String redirect = request.getParameter("redirect");
                if ("cart".equals(redirect)) {
                    response.sendRedirect("cart");
                } else {
                    response.sendRedirect("menu?restaurantId=" + request.getParameter("restaurantId"));
                }
                return;
            } else if (action.equals("update")) {
                int cartId = Integer.parseInt(request.getParameter("cartId"));
                int quantity = Integer.parseInt(request.getParameter("quantity"));
                if (quantity > 0) {
                    cartDAO.updateQuantity(cartId, quantity);
                } else {
                    cartDAO.removeFromCart(cartId);
                }
                response.sendRedirect("cart");
                return;
            } else if (action.equals("remove")) {
                int cartId = Integer.parseInt(request.getParameter("cartId"));
                cartDAO.removeFromCart(cartId);
                response.sendRedirect("cart");
                return;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        // View Cart
        List<Cart> cartItems = cartDAO.getCartByUserId(user.getUserId());
        request.setAttribute("cartItems", cartItems);
        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
