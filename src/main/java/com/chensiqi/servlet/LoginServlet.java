package com.chensiqi.servlet;

import com.chensiqi.dao.UserDao;
import com.chensiqi.vo.User;
import com.chensiqi.utils.MD5Utils;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.net.URLEncoder;

/**
 * 用户登录控制器
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private final UserDao userDao = new UserDao();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String rememberMe = req.getParameter("rememberMe");

        try {
            // 登录校验：优先尝试明文，若未找到则进行MD5加密比对
            User user = userDao.login(username, password);
            if (user == null) {
                String encryptedPwd = MD5Utils.encrypt(password);
                user = userDao.login(username, encryptedPwd);
            }

            String contextPath = req.getContextPath();
            String path = (contextPath == null || contextPath.isEmpty()) ? "/" : contextPath;

            if (user != null) {
                // 登录成功：存入Session，设置免登录Cookie
                HttpSession session = req.getSession();
                session.setAttribute("currentUser", user);

                if ("true".equals(rememberMe)) {
                    Cookie userCookie = new Cookie("cookie_username", URLEncoder.encode(username, "UTF-8"));
                    Cookie pwdCookie = new Cookie("cookie_password", password);
                    userCookie.setMaxAge(86400); // 设置一天有效期
                    pwdCookie.setMaxAge(86400);
                    userCookie.setPath(path);
                    pwdCookie.setPath(path);
                    resp.addCookie(userCookie);
                    resp.addCookie(pwdCookie);
                }
                resp.sendRedirect(contextPath + "/index.jsp");
            } else {
                // 登录失败：清除Cookie并返回错误提示
                Cookie killUser = new Cookie("cookie_username", "");
                Cookie killPwd = new Cookie("cookie_password", "");
                killUser.setMaxAge(0);
                killPwd.setMaxAge(0);
                killUser.setPath(path);
                killPwd.setPath(path);
                resp.addCookie(killUser);
                resp.addCookie(killPwd);

                req.setAttribute("errorMsg", "用户名或密码错误，请重新核对！");
                req.getRequestDispatcher("/login.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("errorMsg", "服务器登录异常，请重试！");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req, resp);
    }
}