package com.veghub.test;

import com.veghub.dao.UserDAO;
import com.veghub.daoimpl.UserDAOImpl;
import com.veghub.dto.User;

public class UserTest {

    public static void main(String[] args) {

        User user = new User();

        user.setUsername("Sreevidya");
        user.setPassword("12345");
        user.setEmail("sreevidya@gmail.com");
        user.setAddress("Kadapa");
        user.setRole("CUSTOMER");

        UserDAO dao = new UserDAOImpl();

        boolean result = dao.addUser(user);

        if (result) {
            System.out.println("User Registered Successfully!");
        } else {
            System.out.println("Registration Failed!");
        }
    }
}