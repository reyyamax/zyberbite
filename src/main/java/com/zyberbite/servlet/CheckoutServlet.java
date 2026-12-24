package com.zyberbite.servlet;

import com.zyberbite.dao.CartDao;
import com.zyberbite.dao.OrderDao;
import com.zyberbite.model.CartItem;
import com.zyberbite.model.Order;
import com.zyberbite.model.OrderItem;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

/**
 * Checkout: shows summary (GET) and creates the order (POST).
 *   - COD  -> save as PREPARING, clear cart, go to success
 *   - Card -> save as PENDING, go to the fake /payment page
 * Requires login.
 */
@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    private final CartDao cartDao = new CartDao();
    private final OrderDao orderDao = new OrderDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Long userId = (Long) req.getSession().getAttribute("userId");
        if (userId == null) { resp.sendRedirect(req.getContextPath() + "/login"); return; }

        List<CartItem> items = cartDao.findByUser(userId);
        if (items.isEmpty()) { resp.sendRedirect(req.getContextPath() + "/cart"); return; }

        BigDecimal total = items.stream().map(CartItem::getLineTotal)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        req.setAttribute("cartItems", items);
        req.setAttribute("cartTotal", total);
        req.getRequestDispatcher("/WEB-INF/views/checkout.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Long userId = (Long) req.getSession().getAttribute("userId");
        if (userId == null) { resp.sendRedirect(req.getContextPath() + "/login"); return; }

        List<CartItem> items = cartDao.findByUser(userId);
        if (items.isEmpty()) { resp.sendRedirect(req.getContextPath() + "/cart"); return; }

        String address = req.getParameter("address");
        String method  = req.getParameter("paymentMethod"); // STRIPE (card) or COD
        BigDecimal total = items.stream().map(CartItem::getLineTotal)
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        // ---- build the order + items ----
        Order order = new Order();
        order.setCustomerId(userId);
        order.setTotal(total);
        order.setAddress(address);
        for (CartItem ci : items) {
            OrderItem oi = new OrderItem();
            oi.setFoodItemId(ci.getFoodItemId());
            oi.setItemName(ci.getItemName());
            oi.setUnitPrice(ci.getUnitPrice());
            oi.setQuantity(ci.getQuantity());
            order.getItems().add(oi);
        }

        try {
            if ("STRIPE".equals(method)) {
                // CARD: create PENDING order, then go to the fake payment page
                order.setPaymentMethod(Order.PaymentMethod.STRIPE);
                order.setStatus(Order.Status.PENDING);
                Long orderId = orderDao.save(order);
                resp.sendRedirect(req.getContextPath() + "/payment?orderId=" + orderId);
            } else {
                // COD: confirm immediately
                order.setPaymentMethod(Order.PaymentMethod.COD);
                order.setStatus(Order.Status.PREPARING);
                Long orderId = orderDao.save(order);
                cartDao.clear(userId);
                resp.sendRedirect(req.getContextPath() + "/order/success?orderId=" + orderId);
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Could not place order: " + e.getMessage());
            doGet(req, resp);
        }
    }
}
