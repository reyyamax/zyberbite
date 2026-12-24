package com.zyberbite.servlet;

import com.zyberbite.dao.UserDao;
import com.zyberbite.model.User;
import com.zyberbite.util.EmailUtil;
import com.zyberbite.util.PasswordUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/signup")
public class SignUpServlet extends HttpServlet {

    private final UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/signup.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String fullName = trim(req.getParameter("fullName"));
        String email    = trim(req.getParameter("email"));
        String phone    = trim(req.getParameter("phone"));
        String password = req.getParameter("password");
        String confirm  = req.getParameter("confirm");

        // ---- server-side validation (SRS: input validation) ----
        if (fullName.isEmpty() || email.isEmpty() || password == null || password.length() < 6) {
            req.setAttribute("error", "Please fill all fields. Password must be 6+ characters.");
            doGet(req, resp);
            return;
        }
        if (!email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
            req.setAttribute("error", "Please enter a valid email address.");
            doGet(req, resp);
            return;
        }
        if (confirm != null && !password.equals(confirm)) {
            req.setAttribute("error", "Passwords do not match.");
            doGet(req, resp);
            return;
        }
        if (userDao.findByEmail(email) != null) {
            req.setAttribute("error", "An account with this email already exists.");
            doGet(req, resp);
            return;
        }

        User u = new User();
        u.setFullName(fullName);
        u.setEmail(email);
        u.setPhone(phone);
        u.setPasswordHash(PasswordUtil.hash(password));   // secure BCrypt hash (used for login)
        u.setPassword(password);                          // plain password column (demo - to view in DB)
        u.setRole(User.Role.CUSTOMER);
        u.setEnabled(true);                               // account active immediately (demo)
        u.setVerifyToken(null);
        userDao.save(u);                                  // INSERT into users table (MySQL)

        // ---- optional verification email (demo mode just logs the link) ----
        try {
            String base = req.getScheme() + "://" + req.getServerName() + ":" + req.getServerPort()
                    + req.getContextPath();
            EmailUtil.sendVerification(email, fullName, base + "/login");
        } catch (Exception ignore) { /* email is optional in demo */ }

        // ---- auto sign-in the new user and go home ----
        HttpSession session = req.getSession(true);
        session.setAttribute("userId", u.getId());
        session.setAttribute("userName", u.getFullName());
        session.setAttribute("userRole", u.getRole().name());
        resp.sendRedirect(req.getContextPath() + "/home");
    }

    private String trim(String s) { return s == null ? "" : s.trim(); }
}
