<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>个人中心 - 校园社团活动管理系统</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; margin: 0; background-color: #BAE5E5; color: #1A7878; }
        .profile-container { max-width: 600px; margin: 60px auto; background: #ffffff; border-radius: 24px; border: 1px solid #8AD0D0; box-shadow: 0 12px 40px rgba(26,120,120,0.08); overflow: hidden; }
        .profile-header { background: linear-gradient(135deg, #1A7878 0%, #3A9898 100%); padding: 40px 20px; text-align: center; color: #ffffff; }
        .big-avatar { width: 90px; height: 90px; border-radius: 50%; background: #8AD0D0; color: #1A7878; font-size: 36px; font-weight: 800; display: flex; justify-content: center; align-items: center; margin: 0 auto 15px; border: 4px solid #ffffff; box-shadow: 0 4px 10px rgba(0,0,0,0.15); }
        .profile-body { padding: 30px 40px; }
        .info-group { display: flex; justify-content: space-between; padding: 18px 0; border-bottom: 1px solid #BAE5E5; font-size: 15px; }
        .info-label { color: #5AB8B8; font-weight: 600; }
        .info-value { color: #1A7878; font-weight: 700; }
        .profile-footer { padding: 20px 40px 40px; text-align: center; display: flex; gap: 15px; justify-content: center; }
        .btn { padding: 10px 20px; text-decoration: none; border-radius: 20px; font-weight: 600; font-size: 13px; transition: all 0.2s; cursor: pointer; border: none; }
        .btn-primary { background: #3A9898; color: #ffffff; }
        .btn-outline { border: 1px solid #3A9898; color: #3A9898; background: transparent; }
        .modal-overlay { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(26,120,120,0.4); z-index: 1000; justify-content: center; align-items: center; }
        .modal-content { background: white; padding: 30px; border-radius: 20px; width: 320px; text-align: center; border: 1px solid #8AD0D0; }
        .modal-content input { width: 100%; padding: 12px; margin: 10px 0; border: 1px solid #BAE5E5; border-radius: 8px; box-sizing: border-box; }
        .err-msg { color: #ff4d4f; font-size: 12px; margin-bottom: 10px; display: block; }
    </style>
</head>
<body>

<jsp:include page="navbar.jsp"><jsp:param name="activePage" value="profile" /></jsp:include>

<div class="profile-container">
    <div class="profile-header">
        <div class="big-avatar">${fn:toUpperCase(fn:substring(sessionScope.currentUser.username, 0, 1))}</div>
        <h2>${sessionScope.currentUser.username}</h2>
    </div>
    <div class="profile-body">
        <div class="info-group">
            <span class="info-label">用户名称</span>
            <span class="info-value">${sessionScope.currentUser.username}</span>
        </div>
        <div class="info-group">
            <span class="info-label">电子邮箱</span>
            <span class="info-value">${not empty sessionScope.currentUser.email ? sessionScope.currentUser.email : '未绑定邮箱'}</span>
        </div>
        <div class="info-group">
            <span class="info-label">身份角色</span>
            <span class="info-value">社团干事</span>
        </div>
    </div>
    <div class="profile-footer">
        <button onclick="openModal('nameModal')" class="btn btn-outline">修改名称</button>
        <button onclick="openModal('passwordModal')" class="btn btn-primary">修改密码</button>
    </div>
</div>

<div id="nameModal" class="modal-overlay"><div class="modal-content"><h3>修改名称</h3><form action="UserServlet?method=updateName" method="post"><input type="text" name="newName" placeholder="新昵称" required><div style="display:flex; gap:10px;"><button type="button" class="btn btn-outline" onclick="closeModal('nameModal')" style="flex:1;">取消</button><button type="submit" class="btn btn-primary" style="flex:1;">保存</button></div></form></div></div>

<div id="passwordModal" class="modal-overlay">
    <div class="modal-content">
        <h3>修改密码</h3>
        <form action="UserServlet?method=updatePass" method="post">
            <%-- 如果发生错误，直接在模态框里显示 --%>
            <c:if test="${param.error == 'old_pass_wrong'}">
                <span class="err-msg"><i class="fa-solid fa-circle-exclamation"></i> 原密码错误，请重新输入</span>
            </c:if>
            <div style="position:relative; margin-bottom: 10px;">
                <input type="password" id="oldPass" name="oldPass" placeholder="原密码" required>
                <i class="fa-solid fa-eye-slash" id="toggleOld" style="position:absolute; right:15px; top:50%; transform:translateY(-50%); cursor:pointer; color:#8AD0D0;" onclick="togglePwd('oldPass', 'toggleOld')"></i>
            </div>
            <div style="position:relative; margin-bottom: 10px;">
                <input type="password" id="newPass" name="newPass" placeholder="新密码" required>
                <i class="fa-solid fa-eye-slash" id="toggleNew" style="position:absolute; right:15px; top:50%; transform:translateY(-50%); cursor:pointer; color:#8AD0D0;" onclick="togglePwd('newPass', 'toggleNew')"></i>
            </div>
            <div style="display:flex; gap:10px;">
                <button type="button" class="btn btn-outline" onclick="closeModal('passwordModal')" style="flex:1;">取消</button>
                <button type="submit" class="btn btn-primary" style="flex:1;">确认</button>
            </div>
        </form>
    </div>
</div>

<script>
    // 自动弹窗逻辑：如果检测到 error 参数，页面加载后直接弹出修改密码框
    window.onload = function() {
        if ("${param.error}" === "old_pass_wrong") {
            openModal('passwordModal');
        }
    };

    function togglePwd(inputId, iconId) {
        const input = document.getElementById(inputId);
        const icon = document.getElementById(iconId);
        if (input.type === "password") {
            input.type = "text";
            icon.className = "fa-solid fa-eye";
        } else {
            input.type = "password";
            icon.className = "fa-solid fa-eye-slash";
        }
    }
    function openModal(id) { document.getElementById(id).style.display = 'flex'; }
    function closeModal(id) { document.getElementById(id).style.display = 'none'; }
</script>
</body>
</html>