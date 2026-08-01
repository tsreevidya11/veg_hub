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
@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        if (email == null || password == null || email.trim().isEmpty() || password.trim().isEmpty()) {
            response.sendRedirect("login.html?error=missing_credentials");
            return;
        }
        UserDAO dao = new UserDAOImpl();
        User user = dao.getUserByEmail(email);
        if(user != null && user.getPassword().equals(password)) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            response.sendRedirect("restaurants");
        } else {
            response.sendRedirect("login.html?error=invalid_credentials");
        }
    }
}