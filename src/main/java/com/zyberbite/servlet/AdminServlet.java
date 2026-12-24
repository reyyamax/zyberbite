package com.zyberbite.servlet;

import com.zyberbite.dao.*;
import com.zyberbite.model.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.HashMap;
import java.util.Map;

/**
 * Admin dashboard:
 *   GET  /admin               -> dashboard + product list + report figures
 *   POST /admin/add-item      -> product upload WITH image upload (multipart)
 *   POST /admin/delete-item   -> delete product
 *   GET  /admin/report        -> report page
 *   GET  /admin/users         -> manage users
 */
@WebServlet({"/admin", "/admin/*"})
@MultipartConfig(maxFileSize = 5 * 1024 * 1024)   // 5MB image limit
public class AdminServlet extends HttpServlet {

    private final FoodItemDao foodDao = new FoodItemDao();
    private final CategoryDao categoryDao = new CategoryDao();
    private final OrderDao orderDao = new OrderDao();
    private final UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (notAdmin(req, resp)) return;
        String path = req.getPathInfo() == null ? "" : req.getPathInfo();

        switch (path) {
            case "/report":
                req.setAttribute("totalRevenue", orderDao.totalRevenue());
                req.setAttribute("totalOrders", orderDao.countOrders());
                req.setAttribute("totalCustomers", userDao.countByRole(User.Role.CUSTOMER));
                req.setAttribute("totalProducts", foodDao.count());
                req.setAttribute("orders", orderDao.findAll());
                req.getRequestDispatcher("/WEB-INF/views/admin_report.jsp").forward(req, resp);
                break;
            case "/users":
                req.setAttribute("users", userDao.findAll());
                req.getRequestDispatcher("/WEB-INF/views/admin_users.jsp").forward(req, resp);
                break;
            default:
                req.setAttribute("items", foodDao.findAll());
                req.setAttribute("categories", categoryDao.findAll());
                req.setAttribute("totalRevenue", orderDao.totalRevenue());
                req.setAttribute("totalOrders", orderDao.countOrders());
                req.setAttribute("totalProducts", foodDao.count());
                req.getRequestDispatcher("/WEB-INF/views/admin.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (notAdmin(req, resp)) return;
        String path = req.getPathInfo() == null ? "" : req.getPathInfo();

        switch (path) {
            case "/add-item":        addItem(req, resp); break;
            case "/delete-item":     deleteItem(req, resp); break;
            case "/delete-user":     deleteUser(req, resp); break;
            case "/add-category":    addCategory(req, resp); break;
            case "/delete-category": deleteCategory(req, resp); break;
            default: resp.sendRedirect(req.getContextPath() + "/admin");
        }
    }

    // ----- category management -----
    private void addCategory(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String name = req.getParameter("name");
        if (name != null && !name.trim().isEmpty()) {
            com.zyberbite.model.Category c = new com.zyberbite.model.Category();
            c.setName(name.trim());
            try { categoryDao.save(c); } catch (Exception ignore) { /* duplicate name */ }
        }
        resp.sendRedirect(req.getContextPath() + "/admin#categories");
    }

    private void deleteCategory(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try { categoryDao.delete(Long.valueOf(req.getParameter("id"))); } catch (Exception ignore) {}
        resp.sendRedirect(req.getContextPath() + "/admin#categories");
    }

    // ----- product + image upload -----
    private void addItem(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        FoodItem f = new FoodItem();
        f.setName(req.getParameter("name"));
        f.setDescription(req.getParameter("description"));
        f.setPrice(new BigDecimal(req.getParameter("price")));
        String cat = req.getParameter("categoryId");
        if (cat != null && !cat.isBlank()) f.setCategoryId(Long.valueOf(cat));
        f.setRestaurantId(1L); // demo restaurant
        f.setAvailable(true);

        // ---- image upload ----
        Part filePart = req.getPart("image");
        if (filePart != null && filePart.getSize() > 0) {
            String submitted = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String ext = submitted.contains(".") ? submitted.substring(submitted.lastIndexOf('.')) : ".png";
            String fileName = "food_" + System.currentTimeMillis() + ext;

            String uploadDir = getServletContext().getRealPath("/assets/uploads");
            File dir = new File(uploadDir);
            if (!dir.exists()) dir.mkdirs();
            try (var in = filePart.getInputStream()) {
                Files.copy(in, Paths.get(uploadDir, fileName));
            }
            f.setImagePath("assets/uploads/" + fileName);
        } else {
            f.setImagePath("assets/uploads/sample.jpg");
        }

        foodDao.save(f);
        resp.sendRedirect(req.getContextPath() + "/admin");
    }

    private void deleteItem(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        foodDao.delete(Long.valueOf(req.getParameter("id")));
        resp.sendRedirect(req.getContextPath() + "/admin");
    }

    private void deleteUser(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        userDao.delete(Long.valueOf(req.getParameter("id")));
        resp.sendRedirect(req.getContextPath() + "/admin/users");
    }

    private boolean notAdmin(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Object role = req.getSession().getAttribute("userRole");
        if (!"ADMIN".equals(role)) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return true;
        }
        return false;
    }
}
