package com.zyberbite.servlet;

import com.zyberbite.dao.FoodItemDao;
import com.zyberbite.model.FoodItem;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

/** Single Item View - /item?id=N */
@WebServlet("/item")
public class ItemServlet extends HttpServlet {

    private final FoodItemDao foodDao = new FoodItemDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Long id;
        try { id = Long.valueOf(req.getParameter("id")); }
        catch (Exception e) { resp.sendRedirect(req.getContextPath() + "/home"); return; }

        FoodItem item = foodDao.findById(id);
        if (item == null) { resp.sendRedirect(req.getContextPath() + "/home"); return; }

        req.setAttribute("item", item);
        req.getRequestDispatcher("/WEB-INF/views/item.jsp").forward(req, resp);
    }
}
