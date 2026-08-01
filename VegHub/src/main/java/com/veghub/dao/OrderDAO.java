package com.veghub.dao;
import java.util.List;
import com.veghub.dto.OrderTable;
public interface OrderDAO {
    int addOrder(OrderTable order);
    OrderTable getOrderById(int orderId);
    List<OrderTable> getOrdersByUserId(int userId);
    List<OrderTable> getAllOrders();
    boolean updateOrderStatus(int orderId, String status);
}
