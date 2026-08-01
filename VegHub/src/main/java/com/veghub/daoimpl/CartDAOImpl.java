package com.veghub.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.veghub.dao.CartDAO;
import com.veghub.dto.Cart;
import com.veghub.util.DBConnection;

public class CartDAOImpl implements CartDAO {

    @Override
    public boolean addToCart(Cart cart) {
        String sql = "INSERT INTO Cart (UserID, MenuID, Quantity) VALUES (?, ?, ?)";
        Connection con = null;
        PreparedStatement pstmt = null;

        try {
            con = DBConnection.getConnection();
            pstmt = con.prepareStatement(sql);
            pstmt.setInt(1, cart.getUserId());
            pstmt.setInt(2, cart.getMenuId());
            pstmt.setInt(3, cart.getQuantity());

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeResources(con, pstmt, null);
        }
        return false;
    }

    @Override
    public boolean updateQuantity(int cartId, int quantity) {
        String sql = "UPDATE Cart SET Quantity=? WHERE CartID=?";
        Connection con = null;
        PreparedStatement pstmt = null;

        try {
            con = DBConnection.getConnection();
            pstmt = con.prepareStatement(sql);
            pstmt.setInt(1, quantity);
            pstmt.setInt(2, cartId);

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeResources(con, pstmt, null);
        }
        return false;
    }

    @Override
    public boolean updateQuantityByMenuAndUser(int userId, int menuId, int quantity) {
        String sql = "UPDATE Cart SET Quantity=? WHERE UserID=? AND MenuID=?";
        Connection con = null;
        PreparedStatement pstmt = null;

        try {
            con = DBConnection.getConnection();
            pstmt = con.prepareStatement(sql);
            pstmt.setInt(1, quantity);
            pstmt.setInt(2, userId);
            pstmt.setInt(3, menuId);

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeResources(con, pstmt, null);
        }
        return false;
    }

    @Override
    public boolean removeFromCart(int cartId) {
        String sql = "DELETE FROM Cart WHERE CartID=?";
        Connection con = null;
        PreparedStatement pstmt = null;

        try {
            con = DBConnection.getConnection();
            pstmt = con.prepareStatement(sql);
            pstmt.setInt(1, cartId);

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeResources(con, pstmt, null);
        }
        return false;
    }

    @Override
    public boolean clearCart(int userId) {
        String sql = "DELETE FROM Cart WHERE UserID=?";
        Connection con = null;
        PreparedStatement pstmt = null;

        try {
            con = DBConnection.getConnection();
            pstmt = con.prepareStatement(sql);
            pstmt.setInt(1, userId);

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeResources(con, pstmt, null);
        }
        return false;
    }

    @Override
    public List<Cart> getCartByUserId(int userId) {
        String sql = "SELECT c.CartID, c.UserID, c.MenuID, c.Quantity, c.DateAdded, m.ItemName, m.Price, m.ImagePath " +
                     "FROM Cart c JOIN Menu m ON c.MenuID = m.MenuID " +
                     "WHERE c.UserID = ?";
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Cart> list = new ArrayList<>();

        try {
            con = DBConnection.getConnection();
            pstmt = con.prepareStatement(sql);
            pstmt.setInt(1, userId);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                Cart cart = new Cart();
                cart.setCartId(rs.getInt("CartID"));
                cart.setUserId(rs.getInt("UserID"));
                cart.setMenuId(rs.getInt("MenuID"));
                cart.setQuantity(rs.getInt("Quantity"));
                cart.setDateAdded(rs.getTimestamp("DateAdded"));
                cart.setItemName(rs.getString("ItemName"));
                cart.setPrice(rs.getDouble("Price"));
                cart.setImagePath(rs.getString("ImagePath"));
                list.add(cart);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeResources(con, pstmt, rs);
        }
        return list;
    }

    @Override
    public Cart getCartItem(int userId, int menuId) {
        String sql = "SELECT * FROM Cart WHERE UserID=? AND MenuID=?";
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        Cart cart = null;

        try {
            con = DBConnection.getConnection();
            pstmt = con.prepareStatement(sql);
            pstmt.setInt(1, userId);
            pstmt.setInt(2, menuId);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                cart = new Cart();
                cart.setCartId(rs.getInt("CartID"));
                cart.setUserId(rs.getInt("UserID"));
                cart.setMenuId(rs.getInt("MenuID"));
                cart.setQuantity(rs.getInt("Quantity"));
                cart.setDateAdded(rs.getTimestamp("DateAdded"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeResources(con, pstmt, rs);
        }
        return cart;
    }

    private void closeResources(Connection con, PreparedStatement pstmt, ResultSet rs) {
        try {
            if (rs != null) rs.close();
            if (pstmt != null) pstmt.close();
            if (con != null) con.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
