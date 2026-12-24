package com.zyberbite.servlet;

import com.zyberbite.dao.CategoryDao;
import com.zyberbite.dao.FoodItemDao;
import com.zyberbite.model.FoodItem;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

/**
 * Home page + Basic Search + Advanced Search + Pagination.
 */
@WebServlet({"/home", "/search"})
public class HomeServlet extends HttpServlet {

    private final FoodItemDao foodDao = new FoodItemDao();
    private final CategoryDao categoryDao = new CategoryDao();
    private static final int PAGE_SIZE = 8;   // shows 8 foods per page

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String keyword = req.getParameter("q");
        String catParam = req.getParameter("category");
        String minParam = req.getParameter("min");
        String maxParam = req.getParameter("max");
        String sort = req.getParameter("sort");

        int page = parseInt(req.getParameter("page"), 1);
        if (page < 1) page = 1;

        List<FoodItem> items;
        long totalCount;
        boolean advanced = (catParam != null && !catParam.isBlank())
                || (minParam != null && !minParam.isBlank())
                || (maxParam != null && !maxParam.isBlank())
                || (sort != null && !sort.isBlank());

        if (advanced) {
            Long catId = (catParam != null && !catParam.isBlank()) ? Long.valueOf(catParam) : null;
            BigDecimal min = (minParam != null && !minParam.isBlank()) ? new BigDecimal(minParam) : null;
            BigDecimal max = (maxParam != null && !maxParam.isBlank()) ? new BigDecimal(maxParam) : null;
            items = foodDao.advancedSearch(keyword, catId, min, max, sort, page, PAGE_SIZE);
            totalCount = foodDao.countSearch(keyword);
        } else {
            items = foodDao.search(keyword, page, PAGE_SIZE);
            totalCount = foodDao.countSearch(keyword);
        }

        int totalPages = (int) Math.ceil((double) totalCount / PAGE_SIZE);
        if (totalPages == 0) totalPages = 1;

        req.setAttribute("items", items);
        req.setAttribute("categories", categoryDao.findAll());
        req.setAttribute("keyword", keyword);
        req.setAttribute("page", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("selectedCategory", catParam);
        req.setAttribute("min", minParam);
        req.setAttribute("max", maxParam);
        req.setAttribute("sort", sort);

        req.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(req, resp);
    }

    private int parseInt(String s, int def) {
        try { return Integer.parseInt(s); } catch (Exception e) { return def; }
    }
}