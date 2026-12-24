package com.zyberbite.servlet;

import com.zyberbite.dao.CartDao;
import com.zyberbite.dao.OrderDao;
import com.zyberbite.model.Order;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

/** Stripe success / COD success callback. Marks STRIPE orders as PAID and clears cart. */
@WebServlet("/order/success")
public class OrderSuccessServlet extends HttpServlet {

    private final OrderDao orderDao = new OrderDao();
    private final CartDao cartDao = new CartDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Long userId = (Long) req.getSession().getAttribute("userId");
        if (userId == null) { resp.sendRedirect(req.getContextPath() + "/login"); return; }

        Long orderId;
        try { orderId = Long.valueOf(req.getParameter("orderId")); }
        catch (Exception e) { resp.sendRedirect(req.getContextPath() + "/home"); return; }

        Order order = orderDao.findById(orderId);
        if (order == null || !order.getCustomerId().equals(userId)) {
            resp.sendRedirect(req.getContextPath() + "/home"); return;
        }

        // If it was a Stripe payment and Stripe returned us here, mark as paid.
        if (order.getPaymentMethod() == Order.PaymentMethod.STRIPE
                && order.getStatus() == Order.Status.PENDING
                && req.getParameter("session_id") != null) {
            order.setStatus(Order.Status.PAID);
            orderDao.update(order);
            cartDao.clear(userId);   // empty the db cart after successful payment
        }

        req.setAttribute("order", order);
        req.getRequestDispatcher("/WEB-INF/views/success.jsp").forward(req, resp);
    }
}
