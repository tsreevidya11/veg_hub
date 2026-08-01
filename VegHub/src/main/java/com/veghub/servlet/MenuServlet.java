package com.veghub.servlet;
import java.io.IOException;
import java.util.List;
import com.veghub.dao.MenuDAO;
import com.veghub.dao.RestaurantDAO;
import com.veghub.daoimpl.MenuDAOImpl;
import com.veghub.daoimpl.RestaurantDAOImpl;
import com.veghub.dto.Menu;
import com.veghub.dto.Restaurant;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/menu")
public class MenuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String restaurantIdStr = request.getParameter("restaurantId");
        
        if (restaurantIdStr == null || restaurantIdStr.trim().isEmpty()) {
            response.sendRedirect("restaurants");
            return;
        }
        try {
            int restaurantId = Integer.parseInt(restaurantIdStr);
            RestaurantDAO restaurantDAO = new RestaurantDAOImpl();
            Restaurant restaurant = restaurantDAO.getRestaurantById(restaurantId);
            if (restaurant == null) {
                response.sendRedirect("restaurants");
                return;
            }
            MenuDAO menuDAO = new MenuDAOImpl();
            List<Menu> menuList = menuDAO.getMenusByRestaurantId(restaurantId);
            request.setAttribute("restaurant", restaurant);
            request.setAttribute("menuList", menuList);
            request.getRequestDispatcher("menu.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("restaurants");
        }
    }
}
