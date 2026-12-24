package com.zyberbite.servlet;

import com.zyberbite.dao.UserDao;
import com.zyberbite.model.User;
import com.zyberbite.util.PasswordUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.time.LocalDateTime;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final UserDao userDao = new UserDao();
    private static final int MAX_ATTEMPTS = 5;          // SRS: account lockout
    private static final int LOCK_MINUTES = 30;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email    = trim(req.getParameter("email"));
        String password = req.getParameter("password");

        // basic input check
        if (email.isEmpty() || password == null || password.isEmpty()) {
            req.setAttribute("error", "Please enter your email and password.");
            doGet(req, resp);
            return;
        }

        // look the user up in the database (by email)
        User u = userDao.findByEmail(email);
        if (u == null) {
            req.setAttribute("error", "Invalid email or password.");
            doGet(req, resp);
            return;
        }

        // ---- account lockout check ----
        if (u.getLockedUntil() != null && u.getLockedUntil().isAfter(LocalDateTime.now())) {
            req.setAttribute("error", "Account locked. Try again after " + u.getLockedUntil());
            doGet(req, resp);
            return;
        }

        // ---- password check ----
        // 1) secure BCrypt hash (primary)   2) plain password column (fallback for demo data)
        boolean ok = PasswordUtil.verify(password, u.getPasswordHash());
        if (!ok && u.getPassword() != null && !u.getPassword().isEmpty()) {
            ok = password.equals(u.getPassword());
        }

        if (!ok) {
            u.setFailedAttempts(u.getFailedAttempts() + 1);
            if (u.getFailedAttempts() >= MAX_ATTEMPTS) {
                u.setLockedUntil(LocalDateTime.now().plusMinutes(LOCK_MINUTES));
                u.setFailedAttempts(0);
                req.setAttribute("error",
                        "Too many failed attempts. Account locked for " + LOCK_MINUTES + " minutes.");
            } else {
                req.setAttribute("error", "Invalid email or password.");
            }
            userDao.update(u);
            doGet(req, resp);
            return;
        }

        // (Email verification disabled for demo - accounts are active on signup.)

        // ---- success: reset counters, create session ----
        u.setFailedAttempts(0);
        u.setLockedUntil(null);
        userDao.update(u);

        HttpSession session = req.getSession(true);
        session.setAttribute("userId", u.getId());
        session.setAttribute("userName", u.getFullName());
        session.setAttribute("userRole", u.getRole().name());

        if (u.getRole() == User.Role.ADMIN) {
            resp.sendRedirect(req.getContextPath() + "/admin");
        } else {
            resp.sendRedirect(req.getContextPath() + "/home");
        }
    }

    private String trim(String s) { return s == null ? "" : s.trim(); }
}