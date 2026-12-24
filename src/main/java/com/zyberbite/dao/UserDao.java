package com.zyberbite.dao;

import com.zyberbite.model.User;
import com.zyberbite.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.List;

public class UserDao {

    public void save(User u) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = s.beginTransaction();
            s.save(u);
            tx.commit();
        }
    }

    public void update(User u) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = s.beginTransaction();
            s.update(u);
            tx.commit();
        }
    }

    public User findById(Long id) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            return s.get(User.class, id);
        }
    }

    public User findByEmail(String email) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Query<User> q = s.createQuery("FROM User WHERE email = :e", User.class);
            q.setParameter("e", email);
            return q.uniqueResult();
        }
    }

    public User findByVerifyToken(String token) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Query<User> q = s.createQuery("FROM User WHERE verifyToken = :t", User.class);
            q.setParameter("t", token);
            return q.uniqueResult();
        }
    }

    public List<User> findAll() {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            return s.createQuery("FROM User ORDER BY id DESC", User.class).list();
        }
    }

    public long countByRole(User.Role role) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> q = s.createQuery("SELECT COUNT(u) FROM User u WHERE u.role = :r", Long.class);
            q.setParameter("r", role);
            return q.uniqueResult();
        }
    }

    public void delete(Long id) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = s.beginTransaction();
            User u = s.get(User.class, id);
            if (u != null) s.delete(u);
            tx.commit();
        }
    }
}
