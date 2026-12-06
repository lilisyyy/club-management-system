package com.chensiqi.servlet;

import com.chensiqi.dao.UserDao;
import com.chensiqi.vo.User;
import com.chensiqi.utils.MD5Utils;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * 用户个人信息管理控制器
 */
@WebServlet("/UserServlet")
public class UserServlet extends HttpServlet {

    private final UserDao userDao = new UserDao();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String method = req.getParameter("method");
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        // 校验用户是否登录
        if (currentUser == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        try {
            // 根据 method 参数执行对应操作
            if ("updateName".equals(method)) {
                updateName(req, resp, currentUser, session);
            } else if ("updatePass".equals(method)) {
                updatePass(req, resp, currentUser, session);
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("profile.jsp?error=system_error");
        }
    }

    /**
     * 更新用户名
     */
    private void updateName(HttpServletRequest req, HttpServletResponse resp, User currentUser, HttpSession session) throws Exception {
        String newName = req.getParameter("newName");
        if (newName != null && !newName.trim().isEmpty()) {
            if (userDao.updateName(currentUser.getId(), newName)) {
                currentUser.setUsername(newName);
                session.setAttribute("currentUser", currentUser);
                resp.sendRedirect("profile.jsp?msg=name_success");
                return;
            }
        }
        resp.sendRedirect("profile.jsp?error=name_failed");
    }

    /**
     * 更新密码
     */
    private void updatePass(HttpServletRequest req, HttpServletResponse resp, User currentUser, HttpSession session) throws Exception {
        String oldPass = req.getParameter("oldPass");
        String newPass = req.getParameter("newPass");

        // 对比旧密码（需加密后对比）
        String oldPassMD5 = MD5Utils.encrypt(oldPass);
        if (currentUser.getPassword() != null && currentUser.getPassword().equals(oldPassMD5)) {
            String newPassMD5 = MD5Utils.encrypt(newPass);
            if (userDao.updatePassword(currentUser.getId(), newPassMD5)) {
                currentUser.setPassword(newPassMD5);
                session.setAttribute("currentUser", currentUser);
                resp.sendRedirect("profile.jsp?msg=pass_success");
                return;
            }
        }
        resp.sendRedirect("profile.jsp?error=old_pass_wrong");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.sendRedirect("profile.jsp");
    }
}