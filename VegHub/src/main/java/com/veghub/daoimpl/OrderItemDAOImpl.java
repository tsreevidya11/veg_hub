package com.veghub.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.veghub.dao.OrderItemDAO;
import com.veghub.dto.OrderItem;
import com.veghub.util.DBConnection;

public class OrderItemDAOImpl implements OrderItemDAO {


    @Override
    public boolean addOrderItem(OrderItem orderItem) {

        String sql = 
        "INSERT INTO OrderItems(OrderID, MenuID, Quantity, ItemTotal) VALUES(?,?,?,?)";


        Connection con = null;
        PreparedStatement pstmt = null;


        try {

            con = DBConnection.getConnection();

            pstmt = con.prepareStatement(sql);


            pstmt.setInt(1, orderItem.getOrderId());
            pstmt.setInt(2, orderItem.getMenuId());
            pstmt.setInt(3, orderItem.getQuantity());
            pstmt.setDouble(4, orderItem.getItemTotal());


            return pstmt.executeUpdate() > 0;


        } catch(SQLException e) {

            e.printStackTrace();

        } finally {

            closeResources(con,pstmt,null);
        }


        return false;
    }



    @Override
    public List<OrderItem> getOrderItemsByOrderId(int orderId) {


        String sql =
        "SELECT oi.OrderItemID, oi.OrderID, oi.MenuID, " +
        "oi.Quantity, oi.ItemTotal, m.ItemName " +
        "FROM OrderItems oi " +
        "JOIN Menu m ON oi.MenuID = m.MenuID " +
        "WHERE oi.OrderID=?";


        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;


        List<OrderItem> list = new ArrayList<>();


        try {


            con = DBConnection.getConnection();


            pstmt = con.prepareStatement(sql);


            pstmt.setInt(1, orderId);


            rs = pstmt.executeQuery();



            while(rs.next()) {


                OrderItem item = new OrderItem();


                item.setOrderItemId(
                    rs.getInt("OrderItemID")
                );


                item.setOrderId(
                    rs.getInt("OrderID")
                );


                item.setMenuId(
                    rs.getInt("MenuID")
                );


                item.setQuantity(
                    rs.getInt("Quantity")
                );


                item.setItemTotal(
                    rs.getDouble("ItemTotal")
                );


                // Fetch item name
                item.setItemName(
                    rs.getString("ItemName")
                );


                list.add(item);

            }



        } catch(SQLException e) {

            e.printStackTrace();

        } finally {

            closeResources(con,pstmt,rs);

        }


        return list;
    }



    private void closeResources(Connection con,
                                PreparedStatement pstmt,
                                ResultSet rs) {

        try {

            if(rs != null)
                rs.close();

            if(pstmt != null)
                pstmt.close();

            if(con != null)
                con.close();


        } catch(SQLException e) {

            e.printStackTrace();
        }
    }

}