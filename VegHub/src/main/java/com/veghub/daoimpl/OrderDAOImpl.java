package com.veghub.daoimpl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.veghub.dao.OrderDAO;
import com.veghub.dao.OrderItemDAO;
import com.veghub.dto.OrderTable;
import com.veghub.util.DBConnection;

public class OrderDAOImpl implements OrderDAO {


    @Override
    public int addOrder(OrderTable order) {

        String sql = "INSERT INTO Orders(UserID, TotalAmount, DeliveryAddress, PaymentMethod, OrderStatus) VALUES(?,?,?,?,?)";

        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        int orderId = -1;

        try {

            con = DBConnection.getConnection();

            pstmt = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);

            pstmt.setInt(1, order.getUserId());
            pstmt.setDouble(2, order.getTotalAmount());
            pstmt.setString(3, order.getDeliveryAddress());
            pstmt.setString(4, order.getPaymentMethod());
            pstmt.setString(5,
                    order.getOrderStatus() != null 
                    ? order.getOrderStatus() 
                    : "Pending"
            );

            int rows = pstmt.executeUpdate();


            if(rows > 0){

                rs = pstmt.getGeneratedKeys();

                if(rs.next()){
                    orderId = rs.getInt(1);
                }
            }


        } catch(SQLException e){

            e.printStackTrace();

        } finally {

            closeResources(con,pstmt,rs);
        }


        return orderId;
    }



    @Override
    public OrderTable getOrderById(int orderId) {


        String sql = "SELECT * FROM Orders WHERE OrderID=?";


        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;


        OrderTable order = null;


        try{


            con = DBConnection.getConnection();

            pstmt = con.prepareStatement(sql);

            pstmt.setInt(1, orderId);


            rs = pstmt.executeQuery();



            if(rs.next()){


                order = new OrderTable();


                order.setOrderId(rs.getInt("OrderID"));

                order.setUserId(rs.getInt("UserID"));

                order.setTotalAmount(rs.getDouble("TotalAmount"));

                order.setDeliveryAddress(
                        rs.getString("DeliveryAddress")
                );

                order.setPaymentMethod(
                        rs.getString("PaymentMethod")
                );


                order.setOrderStatus(
                        rs.getString("OrderStatus")
                );


                order.setOrderDate(
                        rs.getTimestamp("OrderDate")
                );


                // Fetch items
                OrderItemDAO itemDAO = new OrderItemDAOImpl();

                order.setOrderItems(
                        itemDAO.getOrderItemsByOrderId(orderId)
                );

            }



        }catch(SQLException e){

            e.printStackTrace();

        }finally{

            closeResources(con,pstmt,rs);
        }


        return order;

    }




    @Override
    public List<OrderTable> getOrdersByUserId(int userId) {


        String sql =
        "SELECT * FROM Orders WHERE UserID=? ORDER BY OrderDate DESC";


        Connection con=null;
        PreparedStatement pstmt=null;
        ResultSet rs=null;


        List<OrderTable> list = new ArrayList<>();



        try{


            con = DBConnection.getConnection();


            pstmt = con.prepareStatement(sql);


            pstmt.setInt(1,userId);


            rs = pstmt.executeQuery();



            while(rs.next()){


                OrderTable order = new OrderTable();



                order.setOrderId(
                        rs.getInt("OrderID")
                );


                order.setUserId(
                        rs.getInt("UserID")
                );


                order.setTotalAmount(
                        rs.getDouble("TotalAmount")
                );


                order.setDeliveryAddress(
                        rs.getString("DeliveryAddress")
                );


                order.setPaymentMethod(
                        rs.getString("PaymentMethod")
                );


                order.setOrderStatus(
                        rs.getString("OrderStatus")
                );


                order.setOrderDate(
                        rs.getTimestamp("OrderDate")
                );



                // IMPORTANT PART
                // Fetch ordered items

                OrderItemDAO itemDAO = new OrderItemDAOImpl();


                order.setOrderItems(
                        itemDAO.getOrderItemsByOrderId(
                                order.getOrderId()
                        )
                );



                list.add(order);

            }



        }catch(SQLException e){

            e.printStackTrace();

        }finally{

            closeResources(con,pstmt,rs);
        }


        return list;

    }




    @Override
    public List<OrderTable> getAllOrders() {


        String sql =
        "SELECT * FROM Orders ORDER BY OrderDate DESC";


        Connection con=null;
        PreparedStatement pstmt=null;
        ResultSet rs=null;


        List<OrderTable> list=new ArrayList<>();


        try{


            con=DBConnection.getConnection();

            pstmt=con.prepareStatement(sql);

            rs=pstmt.executeQuery();



            while(rs.next()){


                OrderTable order=new OrderTable();


                order.setOrderId(rs.getInt("OrderID"));

                order.setUserId(rs.getInt("UserID"));

                order.setTotalAmount(
                        rs.getDouble("TotalAmount")
                );


                order.setDeliveryAddress(
                        rs.getString("DeliveryAddress")
                );


                order.setPaymentMethod(
                        rs.getString("PaymentMethod")
                );


                order.setOrderStatus(
                        rs.getString("OrderStatus")
                );


                order.setOrderDate(
                        rs.getTimestamp("OrderDate")
                );


                OrderItemDAO itemDAO = new OrderItemDAOImpl();

                order.setOrderItems(
                        itemDAO.getOrderItemsByOrderId(
                                order.getOrderId()
                        )
                );


                list.add(order);

            }



        }catch(SQLException e){

            e.printStackTrace();

        }finally{

            closeResources(con,pstmt,rs);

        }


        return list;

    }





    @Override
    public boolean updateOrderStatus(int orderId,String status){


        String sql =
        "UPDATE Orders SET OrderStatus=? WHERE OrderID=?";


        Connection con=null;
        PreparedStatement pstmt=null;


        try{


            con=DBConnection.getConnection();


            pstmt=con.prepareStatement(sql);


            pstmt.setString(1,status);

            pstmt.setInt(2,orderId);



            return pstmt.executeUpdate()>0;



        }catch(SQLException e){

            e.printStackTrace();

        }finally{

            closeResources(con,pstmt,null);

        }


        return false;

    }





    private void closeResources(Connection con,
                                PreparedStatement pstmt,
                                ResultSet rs){


        try{


            if(rs!=null)
                rs.close();


            if(pstmt!=null)
                pstmt.close();


            if(con!=null)
                con.close();



        }catch(SQLException e){

            e.printStackTrace();

        }

    }

}