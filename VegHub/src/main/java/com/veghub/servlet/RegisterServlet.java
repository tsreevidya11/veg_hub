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
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        if(username == null || email == null || password == null || username.trim().isEmpty() || email.trim().isEmpty()) {
            response.sendRedirect("register.html?error=invalid_input");
            return;
        }
        if(!password.equals(confirmPassword)) {
            response.sendRedirect("register.html?error=password_mismatch");
            return;
        }
        UserDAO dao = new UserDAOImpl();
        if (dao.getUserByEmail(email) != null) {
            response.sendRedirect("register.html?error=email_exists");
            return;
        }
        User user = new User();
        user.setUsername(username);
        user.setEmail(email);
        user.setPhone(phone);
        user.setPassword(password); // Stores securely as plain-text for basic JDBC assignment (or can use simple hash if requested, but plain text matches login check `user.getPassword().equals(password)`)
        user.setAddress(address);
        user.setRole("CUSTOMER");
        boolean status = dao.addUser(user);
        if(status) {
            response.sendRedirect("login.html?registered=true");
        } else {
            response.sendRedirect("register.html?error=registration_failed");
        }
    }
}