package com.zyberbite.dao;

import com.zyberbite.model.Order;
import com.zyberbite.model.OrderItem;
import com.zyberbite.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

public class OrderDao {

    /** Saves order + its items in one transaction (cascade). Returns generated id. */
    public Long save(Order o) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = s.beginTransaction();
            s.save(o);                 // generates order id
            o.getItems().forEach(it -> { it.setOrderId(o.getId()); s.save(it); });
            tx.commit();
            return o.getId();
        }
    }

    public void update(Order o) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = s.beginTransaction();
            s.update(o);
            tx.commit();
        }
    }

    public Order findById(Long id) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Order o = s.get(Order.class, id);
            if (o != null) { autoProgress(s, o); o.setItems(loadItems(s, o.getId())); }
            return o;
        }
    }

    public List<Order> findByCustomer(Long customerId) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Query<Order> q = s.createQuery(
                    "FROM Order WHERE customerId = :c ORDER BY id DESC", Order.class);
            q.setParameter("c", customerId);
            List<Order> list = q.list();
            for (Order o : list) { autoProgress(s, o); o.setItems(loadItems(s, o.getId())); }
            return list;
        }
    }

    public List<Order> findAll() {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            List<Order> list = s.createQuery("FROM Order ORDER BY id DESC", Order.class).list();
            for (Order o : list) { autoProgress(s, o); o.setItems(loadItems(s, o.getId())); }
            return list;
        }
    }

    /**
     * DEMO: auto-advance an order's status based on time since it was placed,
     * so it reaches DELIVERED within ~2 minutes.
     *   0-40s   -> PREPARING
     *   40-80s  -> OUT_FOR_DELIVERY
     *   80s+    -> DELIVERED
     * Only applies to active (paid/preparing/out) orders, never PENDING or CANCELLED.
     */
    private void autoProgress(Session s, Order o) {
        if (o == null || o.getCreatedAt() == null) return;
        Order.Status st = o.getStatus();
        if (st == Order.Status.PENDING || st == Order.Status.CANCELLED || st == Order.Status.DELIVERED) return;

        long secs = java.time.Duration.between(o.getCreatedAt(), LocalDateTime.now()).getSeconds();
        Order.Status target;
        if (secs >= 80)      target = Order.Status.DELIVERED;
        else if (secs >= 40) target = Order.Status.OUT_FOR_DELIVERY;
        else                 target = Order.Status.PREPARING;

        if (target != st) {
            o.setStatus(target);
            Transaction tx = s.beginTransaction();
            s.update(o);
            tx.commit();
        }
    }

    /** Load the line items for an order (items are not a Hibernate relationship). */
    private List<OrderItem> loadItems(Session s, Long orderId) {
        Query<OrderItem> q = s.createQuery(
                "FROM OrderItem WHERE orderId = :oid", OrderItem.class);
        q.setParameter("oid", orderId);
        return q.list();
    }

    // ----- Report helpers (SRS: Generate Reports) -----
    public BigDecimal totalRevenue() {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            BigDecimal r = s.createQuery(
                    "SELECT COALESCE(SUM(o.total),0) FROM Order o WHERE o.status <> 'CANCELLED'",
                    BigDecimal.class).uniqueResult();
            return r == null ? BigDecimal.ZERO : r;
        }
    }

    public long countOrders() {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            return s.createQuery("SELECT COUNT(o) FROM Order o", Long.class).uniqueResult();
        }
    }

    public List<Order> findBetween(LocalDateTime from, LocalDateTime to) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Query<Order> q = s.createQuery(
                    "FROM Order WHERE createdAt BETWEEN :f AND :t ORDER BY createdAt DESC", Order.class);
            q.setParameter("f", from);
            q.setParameter("t", to);
            return q.list();
        }
    }
}
