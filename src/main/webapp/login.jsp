<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ page import="java.net.URLDecoder" %>
<%
    String savedUsername = "";
    String savedPassword = "";
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie cookie : cookies) {
            if ("cookie_username".equals(cookie.getName())) {
                savedUsername = URLDecoder.decode(cookie.getValue(), "UTF-8");
            }
            if ("cookie_password".equals(cookie.getName())) {
                savedPassword = cookie.getValue();
            }
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>用户登录 - 校园社团活动管理系统</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
            margin: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #BAE5E5 0%, #fafafa 100%);
        }
        .login-container {
            width: 380px;
            background: #ffffff;
            padding: 40px;
            border-radius: 16px;
            border: 1px solid #BAE5E5;
            box-shadow: 0 10px 30px rgba(26,120,120,0.06);
        }
        .login-title {
            font-size: 24px;
            font-weight: 700;
            color: #1A7878;
            text-align: center;
            margin-bottom: 32px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #1A7878;
            margin-bottom: 8px;
        }
        .password-wrapper {
            position: relative;
            display: flex;
            align-items: center;
        }
        .input-control {
            width: 100%;
            padding: 12px;
            box-sizing: border-box;
            border: 1px solid #8AD0D0;
            border-radius: 8px;
            font-size: 14px;
            outline: none;
            transition: all 0.2s;
        }
        .input-control:focus {
            border-color: #3A9898;
            box-shadow: 0 0 0 3px rgba(58,152,152,0.15);
        }
        .password-wrapper .input-control {
            padding-right: 44px;
        }
        .eye-toggle-btn {
            position: absolute;
            right: 14px;
            color: #8AD0D0;
            cursor: pointer;
            font-size: 16px;
            padding: 4px;
            transition: color 0.2s, transform 0.1s;
            user-select: none;
        }
        .eye-toggle-btn:hover {
            color: #1A7878;
        }
        .eye-toggle-btn:active {
            transform: scale(0.9);
        }
        .remember-box {
            display: inline-flex;
            align-items: center;
            margin-bottom: 22px;
            font-size: 13px;
            color: #557777;
            cursor: pointer;
            user-select: none;
        }
        .remember-box input {
            margin: 0 8px 0 0;
            width: 15px;
            height: 15px;
            accent-color: #3A9898;
            cursor: pointer;
        }
        .error-msg {
            color: #d9534f;
            font-size: 13px;
            margin-bottom: 16px;
            text-align: center;
        }
        .btn-submit {
            width: 100%;
            padding: 12px;
            background: #3A9898;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s;
        }
        .btn-submit:hover {
            background: #1A7878;
        }
        .footer-links {
            text-align: center;
            margin-top: 24px;
            font-size: 13px;
            color: #666666;
        }
        .footer-links a {
            color: #3A9898;
            text-decoration: none;
            font-weight: 600;
        }
        .footer-links a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="login-container">
    <div class="login-title">校园社团管理活动系统</div>

    <form action="LoginServlet" method="post" id="loginForm">
        <div class="form-group">
            <label class="form-label">用户名称</label>
            <input type="text" name="username" class="input-control" placeholder="请输入用户名称"
                   value="<%=savedUsername%>" required>
        </div>
        <div class="form-group">
            <label class="form-label">用户密码</label>
            <div class="password-wrapper">
                <input type="password" id="password" name="password" class="input-control" placeholder="请输入用户密码"
                       value="<%=savedPassword%>" required>
                <i id="toggleEye" class="fa-solid fa-eye-slash eye-toggle-btn" title="显示/隐藏密码"></i>
            </div>
        </div>

        <label class="remember-box">
            <input type="checkbox" name="rememberMe" value="true" <%= !savedUsername.isEmpty() ? "checked" : "" %>>
            一天内免登录
        </label>

        <c:if test="${not empty errorMsg}">
            <div class="error-msg">${errorMsg}</div>
        </c:if>

        <button type="submit" class="btn-submit">验证并登录</button>
    </form>

    <div class="footer-links">
        还没有系统账号？ <a href="${pageContext.request.contextPath}/register.jsp">立即注册申请</a >
    </div>
</div>

<script>
    const passwordInput = document.getElementById('password');
    const toggleEye = document.getElementById('toggleEye');

    toggleEye.addEventListener('click', function () {
        if (passwordInput.type === 'password') {
            passwordInput.type = 'text';
            toggleEye.classList.remove('fa-eye-slash');
            toggleEye.classList.add('fa-eye');
        } else {
            passwordInput.type = 'password';
            toggleEye.classList.remove('fa-eye');
            toggleEye.classList.add('fa-eye-slash');
        }
    });

    window.onload = function() {
        var userVal = "<%=savedUsername%>".trim();
        var pwdVal = "<%=savedPassword%>".trim();

        if(userVal !== "") {
            document.getElementsByName("username")[0].value = userVal;
        }
        if(pwdVal !== "") {
            document.getElementById("password").value = pwdVal;
            document.getElementsByName("rememberMe")[0].checked = true;
        }
    }
</script>

</body>
</html>