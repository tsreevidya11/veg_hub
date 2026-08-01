package com.veghub.test;

import com.veghub.dao.UserDAO;
import com.veghub.daoimpl.UserDAOImpl;
import com.veghub.dto.User;

public class GetUserTest {

    public static void main(String[] args) {

        UserDAO dao = new UserDAOImpl();

        User user = dao.getUserByEmail("sreevidya@gmail.com");

        if (user != null) {

            System.out.println("User Found");
            System.out.println(user.getUsername());
            System.out.println(user.getEmail());
            System.out.println(user.getAddress());

        } else {

            System.out.println("User Not Found");

        }
    }
}