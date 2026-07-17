package com.ips.daoimpl;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.ips.dao.OrderDao;
import com.ips.pojo.Order;

@Repository
public class OrderDaoImpl implements OrderDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public boolean saveOrder(Order order) {
        Session session = sessionFactory.openSession();
        try {
            session.beginTransaction();
            session.save(order);
            session.getTransaction().commit();
            return true;
        } catch (Exception e) {
            session.getTransaction().rollback();
            e.printStackTrace();
            return false;
        } finally {
            session.close();
        }
    }

    @Override
    public List<Order> getOrdersByUsername(String username) {
        Session session = sessionFactory.openSession();
        List<Order> list = session.createQuery(
                "from Order where username = :u", Order.class)
                .setParameter("u", username)
                .getResultList();
        session.close();
        return list;
    }

    @Override
    public List<Order> getAllOrders() {
        Session session = sessionFactory.openSession();
        List<Order> list = session.createQuery("from Order", Order.class)
                .getResultList();
        session.close();
        return list;
    }
}