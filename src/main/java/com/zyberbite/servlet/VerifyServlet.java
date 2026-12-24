package com.zyberbite.servlet;

import com.zyberbite.dao.UserDao;
import com.zyberbite.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/verify")
public class VerifyServlet extends HttpServlet {

    private final UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String token = req.getParameter("token");
        if (token == null || token.isBlank()) {
            req.setAttribute("error", "Invalid verification link.");
        } else {
            User u = userDao.findByVerifyToken(token);
            if (u == null) {
                req.setAttribute("error", "Verification link is invalid or already used.");
            } else {
                u.setEnabled(true);
                u.setVerifyToken(null);
                userDao.update(u);
                req.setAttribute("message", "Your account is verified! You can now sign in.");
            }
        }
        req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
    }
}
