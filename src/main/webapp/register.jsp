<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>用户注册 - 校园社团活动管理系统</title>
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
        .register-container {
            width: 380px;
            background: #ffffff;
            padding: 40px;
            border-radius: 16px;
            border: 1px solid #BAE5E5;
            box-shadow: 0 10px 30px rgba(26,120,120,0.06);
        }
        .register-title {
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

        /* 👁️ 注册页小眼睛样式 - 完美对齐登录页 */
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

        .error-msg {
            color: #d9534f;
            font-size: 13px;
            margin-bottom: 16px;
            text-align: center;
            line-height: 1.4;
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

<div class="register-container">
    <div class="register-title">新用户注册</div>

    <form action="RegisterServlet" method="post" id="registerForm" onsubmit="return validateForm()">
        <div class="form-group">
            <label class="form-label">设置用户名称</label>
            <input type="text" id="username" name="username" class="input-control" placeholder="请输入 3 至 12 位用户名称" required>
        </div>

        <div class="form-group">
            <label class="form-label">设置用户密码</label>
            <div class="password-wrapper">
                <input type="password" id="password" name="password" class="input-control" placeholder="请输入 6 至 18 位用户密码" required>
                <i id="toggleEye" class="fa-solid fa-eye-slash eye-toggle-btn" title="显示/隐藏密码"></i>
            </div>
        </div>

        <div class="form-group">
            <label class="form-label">设置电子邮箱</label>
            <input type="email" id="email" name="email" class="input-control" placeholder="例如：yourname@qq.com" required>
        </div>

        <c:if test="${not empty errorMsg}">
            <div class="error-msg">
                <c:choose>
                    <c:when test="${errorMsg.contains('Duplicate entry')}">
                        该用户名已被注册，请更换一个重试！
                    </c:when>
                    <c:otherwise>
                        ${errorMsg}
                    </c:otherwise>
                </c:choose>
            </div>
        </c:if>

        <button type="submit" class="btn-submit">提交注册</button>
    </form>

    <div class="footer-links">
        ← <a href="login.jsp">返回已有账号登录</a >
    </div>
</div>

<script>
    // 1. 控制小眼睛睁眼/闭眼的交互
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

    // 2. 对应试卷要求：使用 JavaScript 进行必要的数据合法性检查
    function validateForm() {
        const username = document.getElementById('username').value.trim();
        const password = passwordInput.value;

        if (username.length < 3 || username.length > 12) {
            alert("用户名称长度必须在 3 至 12 位之间！");
            return false;
        }
        if (password.length < 6 || password.length > 18) {
            alert("用户密码长度必须在 6 至 18 位之间！");
            return false;
        }
        return true;
    }
</script>

</body>
</html>