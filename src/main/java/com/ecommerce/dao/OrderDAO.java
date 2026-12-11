
package com.ecommerce.dao;

import com.ecommerce.entity.Order;

public interface OrderDAO {

    // Save a new order into the database
    void saveOrder(Order order);

    // Find an order using its Order ID
    Order getOrderById(String orderId);
}
