package com.zyberbite.servlet;

import com.zyberbite.dao.CartDao;
import com.zyberbite.dao.FoodItemDao;
import com.zyberbite.model.CartItem;
import com.zyberbite.model.FoodItem;
import com.zyberbite.util.JsonUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.*;

/**
 * Cart controller supporting BOTH:
 *  - Session cart  (guest users, stored in HttpSession)
 *  - DB cart       (logged-in users, stored in cart_items table)
 *
 * JSON endpoints (called by Fetch API):
 *   POST /cart/add?foodId=&qty=    -> {success, count}
 *   GET  /cart/count               -> {count}
 *   POST /cart/update?cartId=&qty= (db) or ?foodId=&qty= (session)
 *   POST /cart/remove?cartId= or ?foodId=
 * Page:
 *   GET  /cart                     -> cart.jsp
 */
@WebServlet({"/cart", "/cart/*"})
public class CartServlet extends HttpServlet {

    private final CartDao cartDao = new CartDao();
    private final FoodItemDao foodDao = new FoodItemDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getPathInfo();   // null for /cart
        Long userId = (Long) req.getSession().getAttribute("userId");

        if ("/count".equals(path)) {
            JsonUtil.write(resp, Collections.singletonMap("count", cartCount(req, userId)));
            return;
        }

        // render the cart page
        List<CartItem> items = loadCart(req, userId);
        BigDecimal total = items.stream().map(CartItem::getLineTotal)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        req.setAttribute("cartItems", items);
        req.setAttribute("cartTotal", total);
        req.getRequestDispatcher("/WEB-INF/views/cart.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getPathInfo();
        Long userId = (Long) req.getSession().getAttribute("userId");

        switch (path == null ? "" : path) {
            case "/add":    addToCart(req, resp, userId);    break;
            case "/update": updateCart(req, resp, userId);   break;
            case "/remove": removeFromCart(req, resp, userId); break;
            default: JsonUtil.error(resp, 404, "Unknown cart action");
        }
    }

    // ---------- actions ----------
    private void addToCart(HttpServletRequest req, HttpServletResponse resp, Long userId)
            throws IOException {
        Long foodId = Long.valueOf(req.getParameter("foodId"));
        int qty = parse(req.getParameter("qty"), 1);

        if (userId != null) {
            cartDao.addOrIncrement(userId, foodId, qty);
        } else {
            Map<Long,Integer> sc = sessionCart(req);
            sc.merge(foodId, qty, Integer::sum);
        }
        Map<String,Object> r = new HashMap<>();
        r.put("success", true);
        r.put("count", cartCount(req, userId));
        JsonUtil.write(resp, r);
    }

    private void updateCart(HttpServletRequest req, HttpServletResponse resp, Long userId)
            throws IOException {
        int qty = parse(req.getParameter("qty"), 1);
        if (userId != null) {
            cartDao.updateQuantity(Long.valueOf(req.getParameter("cartId")), qty);
        } else {
            Long foodId = Long.valueOf(req.getParameter("foodId"));
            Map<Long,Integer> sc = sessionCart(req);
            if (qty <= 0) sc.remove(foodId); else sc.put(foodId, qty);
        }
        JsonUtil.write(resp, Collections.singletonMap("success", true));
    }

    private void removeFromCart(HttpServletRequest req, HttpServletResponse resp, Long userId)
            throws IOException {
        if (userId != null) {
            cartDao.remove(Long.valueOf(req.getParameter("cartId")));
        } else {
            sessionCart(req).remove(Long.valueOf(req.getParameter("foodId")));
        }
        JsonUtil.write(resp, Collections.singletonMap("success", true));
    }

    // ---------- helpers ----------
    @SuppressWarnings("unchecked")
    private Map<Long,Integer> sessionCart(HttpServletRequest req) {
        HttpSession s = req.getSession(true);
        Map<Long,Integer> sc = (Map<Long,Integer>) s.getAttribute("sessionCart");
        if (sc == null) { sc = new LinkedHashMap<>(); s.setAttribute("sessionCart", sc); }
        return sc;
    }

    private List<CartItem> loadCart(HttpServletRequest req, Long userId) {
        if (userId != null) return cartDao.findByUser(userId);
        // build CartItem list from session map
        List<CartItem> list = new ArrayList<>();
        for (Map.Entry<Long,Integer> e : sessionCart(req).entrySet()) {
            FoodItem f = foodDao.findById(e.getKey());
            if (f == null) continue;
            CartItem ci = new CartItem();
            ci.setFoodItemId(f.getId());
            ci.setQuantity(e.getValue());
            ci.setItemName(f.getName());
            ci.setUnitPrice(f.getPrice());
            ci.setImagePath(f.getImagePath());
            list.add(ci);
        }
        return list;
    }

    private int cartCount(HttpServletRequest req, Long userId) {
        if (userId != null)
            return cartDao.findByUser(userId).stream().mapToInt(CartItem::getQuantity).sum();
        return sessionCart(req).values().stream().mapToInt(Integer::intValue).sum();
    }

    private int parse(String s, int def) {
        try { return Integer.parseInt(s); } catch (Exception e) { return def; }
    }
}
