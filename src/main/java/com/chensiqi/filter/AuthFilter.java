package com.chensiqi.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * 权限控制过滤器：拦截未登录请求，保护系统资源
 */
@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        String path = req.getRequestURI();

        // 配置白名单：放行登录、注册页面及静态资源
        if (path.contains("login.jsp") ||
                path.contains("register.jsp") ||
                path.contains("LoginServlet") ||
                path.contains("RegisterServlet") ||
                path.contains(".css") ||
                path.contains(".js")) {

            chain.doFilter(req, resp);
            return;
        }

        // 身份校验：检查Session中是否存在登录用户标识
        Object user = req.getSession().getAttribute("currentUser");
        if (user == null) {
            // 未登录则重定向至登录页
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        chain.doFilter(req, resp);
    }

    @Override
    public void destroy() {
    }
}