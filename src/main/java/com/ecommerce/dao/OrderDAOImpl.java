
package com.ecommerce.dao;

import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.ecommerce.entity.Order;

@Repository
public class OrderDAOImpl implements OrderDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void saveOrder(Order order) {

        sessionFactory
                .getCurrentSession()
                .persist(order);
    }

    @Override
    public Order getOrderById(String orderId) {

        return sessionFactory
                .getCurrentSession()
                .get(Order.class, orderId);
    }
}
