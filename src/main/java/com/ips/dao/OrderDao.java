package com.ips.dao;

import java.util.List;
import com.ips.pojo.Order;

public interface OrderDao {
    boolean saveOrder(Order order);
    List<Order> getOrdersByUsername(String username);
    List<Order> getAllOrders();
}
