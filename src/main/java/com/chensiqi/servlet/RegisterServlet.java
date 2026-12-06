package com.chensiqi.servlet;

import com.chensiqi.dao.UserDao;
import com.chensiqi.vo.User;
import com.chensiqi.utils.MD5Utils;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * 用户注册控制器
 */
@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    private final UserDao userDao = new UserDao();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String email = req.getParameter("email");

        try {
            // 对密码进行MD5加密处理
            String encryptedPwd = MD5Utils.encrypt(password);

            // 封装用户数据
            User user = new User();
            user.setUsername(username);
            user.setPassword(encryptedPwd);
            user.setEmail(email);

            // 执行注册操作
            boolean isSuccess = userDao.register(user);

            if (isSuccess) {
                // 注册成功跳转至登录页
                resp.sendRedirect(req.getContextPath() + "/login.jsp");
            } else {
                // 注册失败返回错误提示
                req.setAttribute("errorMsg", "注册失败，请检查输入并重试！");
                req.getRequestDispatcher("/register.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("errorMsg", "服务器注册异常，请稍后重试！");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req, resp);
    }
}