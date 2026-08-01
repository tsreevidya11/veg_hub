package com.veghub.servlet;
import java.io.IOException;
import com.veghub.dao.UserDAO;
import com.veghub.daoimpl.UserDAOImpl;
import com.veghub.dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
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
        request.getRequestDispatcher("profile.jsp").forward(request, response);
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
        String username = request.getParameter("username");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String password = request.getParameter("password");
        if (username == null || username.trim().isEmpty()) {
            response.sendRedirect("profile?error=invalid_username");
            return;
        }
        user.setUsername(username);
        user.setPhone(phone);
        user.setAddress(address);
        if (password != null && !password.trim().isEmpty()) {
            user.setPassword(password);
        }
        UserDAO userDAO = new UserDAOImpl();
        boolean success = userDAO.updateUser(user);
        if (success) {
            session.setAttribute("user", user);
            response.sendRedirect("profile?success=true");
        } else {
            response.sendRedirect("profile?error=update_failed");
        }
    }
}

