package com.zyberbite.dao;

import com.zyberbite.model.Category;
import com.zyberbite.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.util.List;

public class CategoryDao {

    public List<Category> findAll() {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            return s.createQuery("FROM Category ORDER BY name", Category.class).list();
        }
    }

    public Category findById(Long id) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            return s.get(Category.class, id);
        }
    }

    public void save(Category c) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = s.beginTransaction();
            s.save(c);
            tx.commit();
        }
    }

    public void delete(Long id) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = s.beginTransaction();
            Category c = s.get(Category.class, id);
            if (c != null) s.delete(c);
            tx.commit();
        }
    }

    public long count() {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            return s.createQuery("SELECT COUNT(c) FROM Category c", Long.class).uniqueResult();
        }
    }
}
