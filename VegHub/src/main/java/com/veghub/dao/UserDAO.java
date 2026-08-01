package com.veghub.dao;

import com.veghub.dto.User;

public interface UserDAO {

    boolean addUser(User user);

    User getUserByEmail(String email);

    boolean updateUser(User user);

    boolean deleteUser(int userId);

}