package com.veghub.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.veghub.dao.RestaurantDAO;
import com.veghub.dto.Restaurant;
import com.veghub.util.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO {

    @Override
    public boolean addRestaurant(Restaurant restaurant) {

        String sql = "INSERT INTO Restaurant(Name,Address,Phone,CuisineType,DeliveryTime,AdminUserID,Rating,IsActive,ImagePath) VALUES(?,?,?,?,?,?,?,?,?)";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, restaurant.getName());
            ps.setString(2, restaurant.getAddress());
            ps.setString(3, restaurant.getPhone());
            ps.setString(4, restaurant.getCuisineType());
            ps.setString(5, restaurant.getDeliveryTime());
            ps.setInt(6, restaurant.getAdminUserID());
            ps.setDouble(7, restaurant.getRating());
            ps.setBoolean(8, restaurant.isActive());
            ps.setString(9, restaurant.getImagePath());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public Restaurant getRestaurantById(int id) {

        Restaurant restaurant = null;

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM Restaurant WHERE RestaurantID=?");

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {

                restaurant = new Restaurant();

                restaurant.setRestaurantId(rs.getInt("RestaurantID"));
                restaurant.setName(rs.getString("Name"));
                restaurant.setAddress(rs.getString("Address"));
                restaurant.setPhone(rs.getString("Phone"));
                restaurant.setCuisineType(rs.getString("CuisineType"));
                restaurant.setDeliveryTime(rs.getString("DeliveryTime"));
                restaurant.setAdminUserID(rs.getInt("AdminUserID"));
                restaurant.setRating(rs.getDouble("Rating"));
                restaurant.setActive(rs.getBoolean("IsActive"));
                restaurant.setImagePath(rs.getString("ImagePath"));

            }

        } catch(Exception e) {

            e.printStackTrace();

        }

        return restaurant;
    }
    @Override
    public List<Restaurant> getAllRestaurants() {

        List<Restaurant> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            System.out.println("Connected Successfully...");

            PreparedStatement ps =
                    con.prepareStatement("SELECT * FROM Restaurant");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                System.out.println("Restaurant Found: " + rs.getString("Name"));

                Restaurant r = new Restaurant();

                r.setRestaurantId(rs.getInt("RestaurantID"));
                r.setName(rs.getString("Name"));
                r.setAddress(rs.getString("Address"));
                r.setPhone(rs.getString("Phone"));
                r.setCuisineType(rs.getString("CuisineType"));
                r.setDeliveryTime(rs.getString("DeliveryTime"));
                r.setAdminUserID(rs.getInt("AdminUserID"));
                r.setRating(rs.getDouble("Rating"));
                r.setActive(rs.getBoolean("IsActive"));
                r.setImagePath(rs.getString("ImagePath"));

                list.add(r);
            }

            System.out.println("Total Restaurants = " + list.size());

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public boolean updateRestaurant(Restaurant restaurant) {
        String sql = "UPDATE Restaurant SET Name=?, Address=?, Phone=?, CuisineType=?, DeliveryTime=?, AdminUserID=?, Rating=?, IsActive=?, ImagePath=? WHERE RestaurantID=?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, restaurant.getName());
            ps.setString(2, restaurant.getAddress());
            ps.setString(3, restaurant.getPhone());
            ps.setString(4, restaurant.getCuisineType());
            ps.setString(5, restaurant.getDeliveryTime());
            ps.setInt(6, restaurant.getAdminUserID());
            ps.setDouble(7, restaurant.getRating());
            ps.setBoolean(8, restaurant.isActive());
            ps.setString(9, restaurant.getImagePath());
            ps.setInt(10, restaurant.getRestaurantId());

            int rows = ps.executeUpdate();
            ps.close();
            con.close();
            return rows > 0;
        } catch(Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public boolean deleteRestaurant(int restaurantId) {
        String sql = "DELETE FROM Restaurant WHERE RestaurantID=?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, restaurantId);

            int rows = ps.executeUpdate();
            ps.close();
            con.close();
            return rows > 0;
        } catch(Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}