package com.zyberbite.servlet;

import com.zyberbite.dao.CartDao;
import com.zyberbite.dao.OrderDao;
import com.zyberbite.model.Order;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * FAKE / DEMO card payment (no real money, no Stripe).
 *   GET  /payment?orderId=N  -> shows the fake card form (payment.jsp)
 *   POST /payment            -> "processes" the payment, marks order PAID, clears cart -> success
 *
 * Use ANY card number for the demo (e.g. 4242 4242 4242 4242).
 */
@WebServlet("/payment")
public class PaymentServlet extends HttpServlet {

    private final OrderDao orderDao = new OrderDao();
    private final CartDao cartDao = new CartDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Long userId = (Long) req.getSession().getAttribute("userId");
        if (userId == null) { resp.sendRedirect(req.getContextPath() + "/login"); return; }

        Long orderId = parse(req.getParameter("orderId"));
        Order order = (orderId == null) ? null : orderDao.findById(orderId);
        if (order == null || !order.getCustomerId().equals(userId)) {
            resp.sendRedirect(req.getContextPath() + "/home"); return;
        }
        // already paid? go straight to success
        if (order.getStatus() != Order.Status.PENDING) {
            resp.sendRedirect(req.getContextPath() + "/order/success?orderId=" + orderId); return;
        }

        req.setAttribute("order", order);
        req.getRequestDispatcher("/WEB-INF/views/payment.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Long userId = (Long) req.getSession().getAttribute("userId");
        if (userId == null) { resp.sendRedirect(req.getContextPath() + "/login"); return; }

        Long orderId = parse(req.getParameter("orderId"));
        Order order = (orderId == null) ? null : orderDao.findById(orderId);
        if (order == null || !order.getCustomerId().equals(userId)) {
            resp.sendRedirect(req.getContextPath() + "/home"); return;
        }

        // ---- "process" the fake payment ----
        String cardNo = req.getParameter("cardNumber");
        String ref = "PAY-" + System.currentTimeMillis();   // fake transaction reference
        if (cardNo != null && cardNo.length() >= 4) {
            ref = ref + "-" + cardNo.replaceAll("\\s", "")
                    .substring(Math.max(0, cardNo.replaceAll("\\s", "").length() - 4));
        }

        order.setPaymentMethod(Order.PaymentMethod.STRIPE);  // "card" in this schema
        order.setStatus(Order.Status.PAID);
        order.setPaymentRef(ref);
        orderDao.update(order);

        cartDao.clear(userId);   // empty the cart after successful payment
        resp.sendRedirect(req.getContextPath() + "/order/success?orderId=" + orderId + "&paid=1");
    }

    private Long parse(String s) {
        try { return Long.valueOf(s); } catch (Exception e) { return null; }
    }
}
