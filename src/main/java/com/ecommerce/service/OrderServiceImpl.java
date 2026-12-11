
package com.ecommerce.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.ecommerce.dao.OrderDAO;
import com.ecommerce.entity.Order;

@Service
@Transactional
public class OrderServiceImpl implements OrderService {

    @Autowired
    private OrderDAO orderDAO;

    @Override
    public void placeOrder(Order order) {

        orderDAO.saveOrder(order);
    }

    @Override
    @Transactional(readOnly = true)
    public Order trackOrder(String orderId) {

        return orderDAO.getOrderById(orderId);
    }
}
