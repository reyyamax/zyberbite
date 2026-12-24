package com.zyberbite.servlet;

import com.zyberbite.dao.OrderDao;
import com.zyberbite.dao.UserDao;
import com.zyberbite.model.Order;
import com.zyberbite.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * Printable order receipt / bill.
 *   GET /receipt?orderId=N
 * A customer can only view their own receipt; an admin can view any.
 */
@WebServlet("/receipt")
public class ReceiptServlet extends HttpServlet {

    private final OrderDao orderDao = new OrderDao();
    private final UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Long userId = (Long) req.getSession().getAttribute("userId");
        if (userId == null) { resp.sendRedirect(req.getContextPath() + "/login"); return; }
        boolean isAdmin = "ADMIN".equals(req.getSession().getAttribute("userRole"));

        Long orderId;
        try { orderId = Long.valueOf(req.getParameter("orderId")); }
        catch (Exception e) { resp.sendRedirect(req.getContextPath() + "/orders"); return; }

        Order order = orderDao.findById(orderId);
        if (order == null || (!isAdmin && !order.getCustomerId().equals(userId))) {
            resp.sendRedirect(req.getContextPath() + "/orders"); return;
        }

        User customer = userDao.findById(order.getCustomerId());
        req.setAttribute("order", order);
        req.setAttribute("customer", customer);
        req.getRequestDispatcher("/WEB-INF/views/receipt.jsp").forward(req, resp);
    }
}
