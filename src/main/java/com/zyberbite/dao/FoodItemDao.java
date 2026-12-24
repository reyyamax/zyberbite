package com.zyberbite.dao;

import com.zyberbite.model.FoodItem;
import com.zyberbite.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.math.BigDecimal;
import java.util.List;

public class FoodItemDao {

    public void save(FoodItem f) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = s.beginTransaction();
            s.save(f);
            tx.commit();
        }
    }

    public void update(FoodItem f) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = s.beginTransaction();
            s.update(f);
            tx.commit();
        }
    }

    public void delete(Long id) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = s.beginTransaction();
            FoodItem f = s.get(FoodItem.class, id);
            if (f != null) s.delete(f);
            tx.commit();
        }
    }

    public FoodItem findById(Long id) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            return s.get(FoodItem.class, id);
        }
    }

    public List<FoodItem> findAll() {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            return s.createQuery("FROM FoodItem ORDER BY id DESC", FoodItem.class).list();
        }
    }

    /** Basic search by keyword with pagination (Home / Basic Search / Pagination). */
    public List<FoodItem> search(String keyword, int page, int size) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM FoodItem WHERE available = true";
            if (keyword != null && !keyword.isBlank()) {
                hql += " AND (lower(name) LIKE :kw OR lower(description) LIKE :kw)";
            }
            hql += " ORDER BY id DESC";
            Query<FoodItem> q = s.createQuery(hql, FoodItem.class);
            if (keyword != null && !keyword.isBlank()) {
                q.setParameter("kw", "%" + keyword.toLowerCase() + "%");
            }
            q.setFirstResult((page - 1) * size);
            q.setMaxResults(size);
            List<FoodItem> list = q.list();
            fillCategoryNames(s, list);
            return list;
        }
    }

    public long countSearch(String keyword) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "SELECT COUNT(f) FROM FoodItem f WHERE f.available = true";
            if (keyword != null && !keyword.isBlank()) {
                hql += " AND (lower(f.name) LIKE :kw OR lower(f.description) LIKE :kw)";
            }
            Query<Long> q = s.createQuery(hql, Long.class);
            if (keyword != null && !keyword.isBlank()) {
                q.setParameter("kw", "%" + keyword.toLowerCase() + "%");
            }
            return q.uniqueResult();
        }
    }

    /** Advanced search: keyword + category + price range + sort, with pagination. */
    public List<FoodItem> advancedSearch(String keyword, Long categoryId,
                                         BigDecimal minPrice, BigDecimal maxPrice,
                                         String sort, int page, int size) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            StringBuilder hql = new StringBuilder("FROM FoodItem WHERE available = true");
            if (keyword != null && !keyword.isBlank())
                hql.append(" AND lower(name) LIKE :kw");
            if (categoryId != null) hql.append(" AND categoryId = :cat");
            if (minPrice != null) hql.append(" AND price >= :min");
            if (maxPrice != null) hql.append(" AND price <= :max");
            hql.append(" ORDER BY ").append("price_asc".equals(sort) ? "price ASC"
                    : "price_desc".equals(sort) ? "price DESC" : "id DESC");

            Query<FoodItem> q = s.createQuery(hql.toString(), FoodItem.class);
            if (keyword != null && !keyword.isBlank()) q.setParameter("kw", "%" + keyword.toLowerCase() + "%");
            if (categoryId != null) q.setParameter("cat", categoryId);
            if (minPrice != null) q.setParameter("min", minPrice);
            if (maxPrice != null) q.setParameter("max", maxPrice);
            q.setFirstResult((page - 1) * size);
            q.setMaxResults(size);
            List<FoodItem> list = q.list();
            fillCategoryNames(s, list);
            return list;
        }
    }

    /** Populate the transient categoryName on each item so the UI can show a badge. */
    private void fillCategoryNames(Session s, List<FoodItem> list) {
        for (FoodItem f : list) {
            if (f.getCategoryId() != null) {
                com.zyberbite.model.Category c = s.get(com.zyberbite.model.Category.class, f.getCategoryId());
                if (c != null) f.setCategoryName(c.getName());
            }
        }
    }

    public long count() {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            return s.createQuery("SELECT COUNT(f) FROM FoodItem f", Long.class).uniqueResult();
        }
    }
}
