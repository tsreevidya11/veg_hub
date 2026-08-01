package com.veghub.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.veghub.util.DBConnection;

import com.veghub.dao.MenuDAO;
import com.veghub.dto.Menu;

public class MenuDAOImpl implements MenuDAO {

	@Override
	public boolean addMenu(Menu menu) {

	    String INSERT_MENU =
	    "INSERT INTO Menu(RestaurantID, ItemName, Description, Price, IsAvailable, Rating, ImagePath) VALUES(?,?,?,?,?,?,?)";

	    try {

	        Connection con = DBConnection.getConnection();

	        PreparedStatement pstmt = con.prepareStatement(INSERT_MENU);

	        pstmt.setInt(1, menu.getRestaurantId());
	        pstmt.setString(2, menu.getItemName());
	        pstmt.setString(3, menu.getDescription());
	        pstmt.setDouble(4, menu.getPrice());
	        pstmt.setBoolean(5, menu.isAvailable());
	        pstmt.setDouble(6, menu.getRating());
	        pstmt.setString(7, menu.getImagePath());

	        int rows = pstmt.executeUpdate();

	        pstmt.close();
	        con.close();

	        return rows > 0;

	    } catch(Exception e) {
	        e.printStackTrace();
	    }

	    return false;
	}

	@Override
	public Menu getMenuById(int menuId) {

	    Menu menu = null;

	    String SELECT = "SELECT * FROM Menu WHERE MenuID=?";

	    try {

	        Connection con = DBConnection.getConnection();

	        PreparedStatement pstmt = con.prepareStatement(SELECT);

	        pstmt.setInt(1, menuId);

	        ResultSet rs = pstmt.executeQuery();

	        if(rs.next()) {

	            menu = new Menu();

	            menu.setMenuId(rs.getInt("MenuID"));
	            menu.setRestaurantId(rs.getInt("RestaurantID"));
	            menu.setItemName(rs.getString("ItemName"));
	            menu.setDescription(rs.getString("Description"));
	            menu.setPrice(rs.getDouble("Price"));
	            menu.setAvailable(rs.getBoolean("IsAvailable"));
	            menu.setRating(rs.getDouble("Rating"));
	            menu.setImagePath(rs.getString("ImagePath"));
	        }

	        rs.close();
	        pstmt.close();
	        con.close();

	    } catch(Exception e) {
	        e.printStackTrace();
	    }

	    return menu;
	}

	@Override
	public List<Menu> getAllMenus() {

	    List<Menu> menuList = new ArrayList<>();

	    String SELECT_ALL = "SELECT * FROM Menu";

	    try {

	        Connection con = DBConnection.getConnection();

	        PreparedStatement pstmt = con.prepareStatement(SELECT_ALL);

	        ResultSet rs = pstmt.executeQuery();

	        while(rs.next()) {

	            Menu menu = new Menu();

	            menu.setMenuId(rs.getInt("MenuID"));
	            menu.setRestaurantId(rs.getInt("RestaurantID"));
	            menu.setItemName(rs.getString("ItemName"));
	            menu.setDescription(rs.getString("Description"));
	            menu.setPrice(rs.getDouble("Price"));
	            menu.setAvailable(rs.getBoolean("IsAvailable"));
	            menu.setRating(rs.getDouble("Rating"));
	            menu.setImagePath(rs.getString("ImagePath"));

	            menuList.add(menu);
	        }

	        rs.close();
	        pstmt.close();
	        con.close();

	    } catch(Exception e) {
	        e.printStackTrace();
	    }

	    return menuList;
	}

    @Override
    public List<Menu> getMenusByRestaurantId(int restaurantId) {

        List<Menu> menuList = new ArrayList<>();

        String SELECT_MENU =
                "SELECT * FROM Menu WHERE RestaurantID=?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(SELECT_MENU);

            pstmt.setInt(1, restaurantId);

            ResultSet rs = pstmt.executeQuery();

            while(rs.next()) {

                Menu menu = new Menu();

                menu.setMenuId(rs.getInt("MenuID"));
                menu.setRestaurantId(rs.getInt("RestaurantID"));
                menu.setItemName(rs.getString("ItemName"));
                menu.setDescription(rs.getString("Description"));
                menu.setPrice(rs.getDouble("Price"));
                menu.setAvailable(rs.getBoolean("IsAvailable"));
                menu.setRating(rs.getDouble("Rating"));
                menu.setImagePath(rs.getString("ImagePath"));

                menuList.add(menu);
            }

            rs.close();
            pstmt.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return menuList;
    }

    @Override
    public boolean updateMenu(Menu menu) {

        String UPDATE = "UPDATE Menu SET RestaurantID=?, ItemName=?, Description=?, Price=?, IsAvailable=?, Rating=?, ImagePath=? WHERE MenuID=?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(UPDATE);

            pstmt.setInt(1, menu.getRestaurantId());
            pstmt.setString(2, menu.getItemName());
            pstmt.setString(3, menu.getDescription());
            pstmt.setDouble(4, menu.getPrice());
            pstmt.setBoolean(5, menu.isAvailable());
            pstmt.setDouble(6, menu.getRating());
            pstmt.setString(7, menu.getImagePath());
            pstmt.setInt(8, menu.getMenuId());

            int rows = pstmt.executeUpdate();

            pstmt.close();
            con.close();

            return rows > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public boolean deleteMenu(int menuId) {

        String DELETE = "DELETE FROM Menu WHERE MenuID=?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(DELETE);

            pstmt.setInt(1, menuId);

            int rows = pstmt.executeUpdate();

            pstmt.close();
            con.close();

            return rows > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

}