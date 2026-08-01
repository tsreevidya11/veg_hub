package com.veghub.dao;
import java.util.List;
import com.veghub.dto.OrderItem;
public interface OrderItemDAO {
    boolean addOrderItem(OrderItem orderItem);
    List<OrderItem> getOrderItemsByOrderId(int orderId);
}