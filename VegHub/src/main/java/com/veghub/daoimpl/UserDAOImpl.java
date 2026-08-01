package com.veghub.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.veghub.dao.UserDAO;
import com.veghub.dto.User;
import com.veghub.util.DBConnection;

public class UserDAOImpl implements UserDAO {

    private static final String INSERT_USER =
            "INSERT INTO Users (Username, Password, Email, Phone, Address, Role) VALUES (?, ?, ?, ?, ?, ?)";

    @Override
    public boolean addUser(User user) {

        Connection con = null;
        PreparedStatement pstmt = null;

        try {

            con = DBConnection.getConnection();

            pstmt = con.prepareStatement(INSERT_USER);

            pstmt.setString(1, user.getUsername());
            pstmt.setString(2, user.getPassword());
            pstmt.setString(3, user.getEmail());
            pstmt.setString(4, user.getPhone());
            pstmt.setString(5, user.getAddress());
            pstmt.setString(6, user.getRole());

            int rows = pstmt.executeUpdate();

            return rows > 0;

        } catch (SQLException e) {

            e.printStackTrace();

        } finally {

            try {
                if (pstmt != null)
                    pstmt.close();

                if (con != null)
                    con.close();

            } catch (SQLException e) {

                e.printStackTrace();
            }
        }

        return false;
    }

    @Override
    public User getUserByEmail(String email) {

        User user = null;

        String SELECT_USER = "SELECT * FROM Users WHERE Email = ?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(SELECT_USER);

            pstmt.setString(1, email);

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {

                user = new User();

                user.setUserId(rs.getInt("UserID"));
                user.setUsername(rs.getString("Username"));
                user.setPassword(rs.getString("Password"));
                user.setEmail(rs.getString("Email"));
                user.setPhone(rs.getString("Phone"));
                user.setAddress(rs.getString("Address"));
                user.setRole(rs.getString("Role"));
                user.setCreatedDate(rs.getTimestamp("CreatedDate"));
                user.setLastLoginDate(rs.getTimestamp("LastLoginDate"));

            }

            rs.close();
            pstmt.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return user;
    }

    @Override
    public boolean updateUser(User user) {

        String UPDATE_USER =
                "UPDATE Users SET Username=?, Password=?, Phone=?, Address=?, Role=? WHERE Email=?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(UPDATE_USER);

            pstmt.setString(1, user.getUsername());
            pstmt.setString(2, user.getPassword());
            pstmt.setString(3, user.getPhone());
            pstmt.setString(4, user.getAddress());
            pstmt.setString(5, user.getRole());
            pstmt.setString(6, user.getEmail());

            int rows = pstmt.executeUpdate();

            pstmt.close();
            con.close();

            return rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public boolean deleteUser(int userId) {

        String DELETE_USER =
                "DELETE FROM Users WHERE UserID=?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(DELETE_USER);

            pstmt.setInt(1, userId);

            int rows = pstmt.executeUpdate();

            pstmt.close();
            con.close();

            return rows > 0;

        } catch (Exception e) {

            e.printStackTrace();
        }

        return false;
    }
}