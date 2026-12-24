package com.zyberbite.dao;

import com.zyberbite.model.CartItem;
import com.zyberbite.model.FoodItem;
import com.zyberbite.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.List;

/** Database cart operations (SRS: db cart). */
public class CartDao {

    public List<CartItem> findByUser(Long userId) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Query<CartItem> q = s.createQuery(
                    "FROM CartItem WHERE userId = :u", CartItem.class);
            q.setParameter("u", userId);
            List<CartItem> items = q.list();
            // enrich with food details
            for (CartItem ci : items) {
                FoodItem f = s.get(FoodItem.class, ci.getFoodItemId());
                if (f != null) {
                    ci.setItemName(f.getName());
                    ci.setUnitPrice(f.getPrice());
                    ci.setImagePath(f.getImagePath());
                }
            }
            return items;
        }
    }

    /** Add to cart or increment quantity if it already exists. */
    public void addOrIncrement(Long userId, Long foodId, int qty) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = s.beginTransaction();
            Query<CartItem> q = s.createQuery(
                    "FROM CartItem WHERE userId = :u AND foodItemId = :f", CartItem.class);
            q.setParameter("u", userId);
            q.setParameter("f", foodId);
            CartItem existing = q.uniqueResult();
            if (existing != null) {
                existing.setQuantity(existing.getQuantity() + qty);
                s.update(existing);
            } else {
                CartItem ci = new CartItem();
                ci.setUserId(userId);
                ci.setFoodItemId(foodId);
                ci.setQuantity(qty);
                s.save(ci);
            }
            tx.commit();
        }
    }

    public void updateQuantity(Long cartId, int qty) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = s.beginTransaction();
            CartItem ci = s.get(CartItem.class, cartId);
            if (ci != null) {
                if (qty <= 0) s.delete(ci);
                else { ci.setQuantity(qty); s.update(ci); }
            }
            tx.commit();
        }
    }

    public void remove(Long cartId) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = s.beginTransaction();
            CartItem ci = s.get(CartItem.class, cartId);
            if (ci != null) s.delete(ci);
            tx.commit();
        }
    }

    public void clear(Long userId) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = s.beginTransaction();
            s.createQuery("DELETE FROM CartItem WHERE userId = :u")
                    .setParameter("u", userId).executeUpdate();
            tx.commit();
        }
    }
}
