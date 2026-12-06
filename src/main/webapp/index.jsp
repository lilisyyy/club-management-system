<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<%-- 访客计数器逻辑：利用 application 作用域进行全局计数 --%>
<%
  synchronized(application) {
    Integer totalVisits = (Integer) application.getAttribute("totalVisits");
    if (totalVisits == null) {
      totalVisits = 1;
    } else {
      totalVisits++;
    }
    application.setAttribute("totalVisits", totalVisits);
  }
%>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>首页 - 校园社团活动管理系统</title>
  <style>
    body {
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
      margin: 0;
      background-color: #BAE5E5;
      color: #1A7878;
    }

    /* 首页核心展示面板 */
    .hero-box {
      max-width: 720px;
      margin: 80px auto;
      text-align: center;
      background: #ffffff;
      padding: 60px 40px;
      border-radius: 24px;
      border: 1px solid #8AD0D0;
      box-shadow: 0 12px 40px rgba(26,120,120,0.08);
    }

    .hero-box h1 { font-size: 34px; color: #1A7878; margin-top: 0; font-weight: 700; }

    .hero-box p {
      color: #5AB8B8;
      font-size: 15px;
      line-height: 1.7;
      margin: 20px auto 40px;
      max-width: 520px;
    }

    /* 功能引导按钮样式 */
    .btn-hero {
      display: inline-block;
      padding: 14px 32px;
      text-decoration: none;
      border-radius: 25px;
      font-weight: 600;
      transition: all 0.2s;
      color: white;
    }

    .btn-hero:hover {
      transform: translateY(-4px);
      box-shadow: 0 6px 15px rgba(0,0,0,0.15);
    }

    .btn-club { background: #3A9898; }
    .btn-activity { background: #1A7878; }

    /* 计数器标签 */
    .counter-tag {
      display: inline-block;
      background: #3A9898;
      color: #ffffff;
      padding: 8px 24px;
      border-radius: 20px;
      font-size: 13px;
      font-weight: 600;
      margin-top: 40px;
    }
  </style>
</head>

<body>

<%-- 导航栏组件：传递 activePage 参数以实现首页高亮 --%>
<jsp:include page="navbar.jsp">
  <jsp:param name="activePage" value="index" />
</jsp:include>

<div class="hero-box">
  <h1>让校园社团活动更有序</h1>
  <p>专注于极简交互与高颜值视觉的校园数据中心，实现社团信息化追踪、活动项目全周期轻量级处理。</p >

  <%-- 核心功能入口 --%>
  <div style="display: flex; justify-content: center; gap: 20px; margin-top: 20px;">
    <a href="${pageContext.request.contextPath}/ClubServlet?action=list&method=list" class="btn-hero btn-club">
      <i class="fa-solid fa-users-line"></i> 管理社团
    </a >
    <a href="${pageContext.request.contextPath}/ActivityServlet?action=list&method=list" class="btn-hero btn-activity">
      <i class="fa-solid fa-calendar-check"></i> 管理活动
    </a >
  </div>

  <br>
  <%-- 安全访问量展示 --%>
  <div class="counter-tag">平台累积安全运行访问量：${applicationScope.totalVisits} 次</div>
</div>

</body>
</html>