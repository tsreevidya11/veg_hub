package com.veghub.servlet;
import java.io.IOException;
import java.util.List;
import com.veghub.dao.OrderDAO;
import com.veghub.daoimpl.OrderDAOImpl;
import com.veghub.dto.OrderTable;
import com.veghub.dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/orders")
public class OrderServlet extends HttpServlet {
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
        OrderDAO orderDAO = new OrderDAOImpl();
        List<OrderTable> orderList = orderDAO.getOrdersByUserId(user.getUserId());
        request.setAttribute("orderList", orderList);
        request.getRequestDispatcher("orders.jsp").forward(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
