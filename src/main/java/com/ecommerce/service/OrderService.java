
package com.ecommerce.service;

import com.ecommerce.entity.Order;

public interface OrderService {

    // Place a new order
    void placeOrder(Order order);

    // Track order using Order ID
    Order trackOrder(String orderId);
}
