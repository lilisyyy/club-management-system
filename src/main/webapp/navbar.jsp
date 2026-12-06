<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
  /* 🌟 全局导航栏：左、中、右独立分布，绝不在右边扎堆 */
  .global-nav-wrapper {
    background: #ffffff;
    height: 72px;
    display: flex;
    justify-content: space-between; /* 💡 核心：让左Logo、中菜单、右头像三者拉开，均匀分布 */
    align-items: center;
    padding: 0 40px;
    border-bottom: 3px solid #8AD0D0;
    box-shadow: 0 4px 12px rgba(26,120,120,0.06);
    font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
  }

  /* 1. 左侧Logo */
  .global-nav-logo { font-size: 20px; font-weight: 700; color: #1A7878; display: flex; align-items: center; gap: 8px; flex: 1; }

  /* 2. 中间菜单区：让四大文字菜单在中间优美、均匀地平铺开 */
  .global-nav-items {
    display: flex;
    align-items: center;
    gap: 50px; /* 增大间距，让首页、社团、活动、个人中心分布得更均匀、更大气 */
    justify-content: center;
    flex: 2; /* 占据中间核心视觉区域 */
  }

  .global-nav-items a {
    color: #5AB8B8;
    text-decoration: none;
    font-size: 16px;
    font-weight: 600;
    transition: all 0.2s;
    padding: 24px 0;
    position: relative;
  }
  .global-nav-items a:hover { color: #1A7878; }

  /* 动态高亮下划线 */
  .global-nav-items a.active { color: #1A7878; font-weight: 700; }
  .global-nav-items a.active::after {
    content: '';
    position: absolute;
    bottom: 0;
    left: 0;
    width: 100%;
    height: 3px;
    background: #3A9898;
    border-radius: 3px;
  }

  /* 3. 右侧纯头像区：独立挂在最右边 */
  .global-user-zone {
    position: relative;
    display: flex;
    justify-content: flex-end;
    flex: 1;
  }

  .global-avatar-box { display: flex; align-items: center; cursor: pointer; padding: 2px; }

  /* 纯 CSS 名字首字母圆形头像 */
  .global-text-avatar {
    width: 38px;
    height: 38px;
    border-radius: 50%;
    background-color: #1A7878;
    color: #ffffff;
    display: flex;
    justify-content: center;
    align-items: center;
    font-weight: 700;
    font-size: 15px;
    box-shadow: 0 2px 6px rgba(26,120,120,0.2);
    border: 2px solid #ffffff;
    transition: transform 0.2s;
  }
  .global-avatar-box:hover .global-text-avatar { transform: scale(1.05); }

  /* 下拉菜单卡片 */
  .global-user-dropdown {
    position: absolute;
    top: 48px;
    right: 0;
    background: #ffffff;
    width: 150px;
    border-radius: 12px;
    box-shadow: 0 6px 20px rgba(26,120,120,0.15);
    padding: 8px 0;
    display: none;
    border: 1px solid #8AD0D0;
    animation: globalNavFadeIn 0.2s ease;
    z-index: 999;
  }
  .global-user-zone:hover .global-user-dropdown { display: block; }

  .global-user-dropdown a { display: flex; align-items: center; gap: 10px; padding: 10px 16px; color: #3A9898; text-decoration: none; font-size: 14px; font-weight: 500; }
  .global-user-dropdown a:hover { background: #BAE5E5; color: #1A7878; }
  .global-dropdown-divider { height: 1px; background: #8AD0D0; margin: 6px 0; opacity: 0.3; }
  .global-login-link { background: #3A9898; color: #ffffff !important; padding: 8px 18px; border-radius: 20px; font-size: 13px; font-weight: 500; text-decoration: none; }

  @keyframes globalNavFadeIn { from { opacity: 0; transform: translateY(-5px); } to { opacity: 1; transform: translateY(0); } }
</style>

<div class="global-nav-wrapper">
  <div class="global-nav-logo">
    <i class="fa-solid fa-graduation-cap" style="color:#1A7878;font-size:20px;"></i> 校园社团活动管理系统
  </div>

  <div class="global-nav-items">
    <a href="index.jsp" class="${param.activePage == 'index' ? 'active' : ''}">首页</a >
    <a href="${pageContext.request.contextPath}/ClubServlet?action=list&method=list" class="${param.activePage == 'club' ? 'active' : ''}">社团列表</a >
    <a href="${pageContext.request.contextPath}/ActivityServlet?action=list&method=list" class="${param.activePage == 'activity' ? 'active' : ''}">活动中心</a >
    <a href="${pageContext.request.contextPath}/profile.jsp" class="${param.activePage == 'profile' ? 'active' : ''}">个人中心</a >
  </div>

  <div class="global-user-zone">
    <c:choose>
      <c:when test="${not empty sessionScope.currentUser}">
        <div class="global-avatar-box">
          <div class="global-text-avatar">
            <c:if test="${not empty sessionScope.currentUser.username}">
              ${fn:toUpperCase(fn:substring(sessionScope.currentUser.username, 0, 1))}
            </c:if>
            <c:if test="${empty sessionScope.currentUser.username}">
            </c:if>
          </div>
        </div>

        <div class="global-user-dropdown">
          <a href="${pageContext.request.contextPath}/profile.jsp">
            <i class="fa-solid fa-user-circle"></i> 用户中心
          </a >
          <div class="global-dropdown-divider"></div>
          <a href="${pageContext.request.contextPath}/LogoutServlet" style="color: #ff6b6b;">
            <i class="fa-solid fa-power-off"></i> 安全退出
          </a >
        </div>
      </c:when>
      <c:otherwise>
        <a href="${pageContext.request.contextPath}/login.jsp" class="global-login-link">去登录</a >
      </c:otherwise>
    </c:choose>
  </div>
</div>