<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>社团列表 - 校园社团活动管理系统</title>

  <style>
    /* 薄荷绿主题色定义 */
    body {
      font-family: -apple-system, BlinkMacSystemFont, sans-serif;
      margin: 0;
      background-color: #BAE5E5;
      color: #1A7878;
    }

    .container {
      width: 85%;
      max-width: 960px;
      margin: 40px auto;
      background: #ffffff;
      padding: 32px;
      border-radius: 24px;
      border: 1px solid #8AD0D0;
      box-shadow: 0 12px 40px rgba(26,120,120,0.08);
    }

    .header-title {
      font-size: 22px;
      font-weight: 700;
      margin: 0 0 24px 0;
      color: #1A7878;
    }

    /* 筛选与搜索区域 */
    .filter-row {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 24px;
    }

    .input-text {
      padding: 10px 14px;
      width: 260px;
      border: 1px solid #8AD0D0;
      border-radius: 6px;
      font-size: 13px;
      outline: none;
      transition: border-color 0.2s;
      color: #1A7878;
    }

    .input-text:focus {
      border-color: #3A9898;
      box-shadow: 0 0 0 3px rgba(58,152,152,0.1);
    }

    .btn-search {
      padding: 10px 20px;
      background: #1A7878;
      color: white;
      border: none;
      border-radius: 6px;
      cursor: pointer;
      font-size: 13px;
      font-weight: 500;
      transition: background 0.2s;
    }

    .btn-search:hover { background: #3A9898; }

    .btn-create {
      padding: 10px 20px;
      background: #3A9898;
      color: white;
      text-decoration: none;
      border-radius: 6px;
      font-size: 13px;
      font-weight: 600;
      transition: background 0.2s;
      box-shadow: 0 4px 10px rgba(58,152,152,0.2);
    }

    .btn-create:hover { background: #1A7878; }

    /* 表格样式 */
    table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 10px;
      background: #ffffff;
    }

    th, td {
      padding: 14px 16px;
      border-bottom: 1px solid #BAE5E5;
      text-align: left;
      font-size: 14px;
    }

    th {
      background: #BAE5E5;
      color: #1A7878;
      font-weight: 600;
    }

    tr:hover td { background-color: rgba(186,229,229,0.25); }

    .action-a {
      text-decoration: none;
      font-size: 13px;
      font-weight: 600;
      margin-right: 18px;
    }

    .a-modify { color: #3A9898; }
    .a-modify:hover { color: #1A7878; }

    .a-remove { color: #888888; }
    .a-remove:hover { color: #ff6b6b; }

    /* 分页器样式 */
    .pager-area {
      text-align: center;
      margin-top: 28px;
      display: flex;
      justify-content: center;
      gap: 6px;
    }

    .pager-box {
      padding: 6px 14px;
      border: 1px solid #8AD0D0;
      text-decoration: none;
      color: #1A7878;
      border-radius: 4px;
      font-size: 13px;
      background: #ffffff;
      transition: all 0.2s;
    }

    .pager-box:hover { background: #BAE5E5; }

    .pager-box.active {
      background: #3A9898;
      color: white;
      border-color: #3A9898;
      font-weight: 600;
    }
  </style>
</head>

<body>

<%-- 引入导航栏 --%>
<jsp:include page="navbar.jsp">
  <jsp:param name="activePage" value="club" />
</jsp:include>

<div class="container">
  <div class="header-title">全校社团列表</div>

  <div class="filter-row">
    <%-- 搜索表单 --%>
    <form action="${pageContext.request.contextPath}/ClubServlet" method="get"
          style="margin: 0; display: flex; gap: 8px;">
      <input type="hidden" name="action" value="list">
      <input type="hidden" name="method" value="list">
      <input type="text" name="searchName" value="${searchName}" class="input-text"
             placeholder="搜索社团名称关键字...">
      <button type="submit" class="btn-search">筛选</button>
    </form>

    <%-- 创建链接 --%>
    <a href="club_add.jsp" class="btn-create">创建新社团</a >
  </div>

  <table>
    <thead>
    <tr>
      <th style="width: 160px;">社团序号</th>
      <th>社团名称</th>
      <th style="width: 180px;">管理控制</th>
    </tr>
    </thead>

    <tbody>
    <%-- 社团列表遍历 --%>
    <c:forEach items="${clubList}" var="club" varStatus="status">
      <tr>
        <td># ${(currentPage - 1) * 5 + status.count}</td>
        <td><strong>${club.cname}</strong></td>
        <td>
          <a href="${pageContext.request.contextPath}/ClubServlet?action=edit&method=edit&cid=${club.cid}"
             class="action-a a-modify">更名</a >
          <a href="${pageContext.request.contextPath}/ClubServlet?action=delete&method=delete&cid=${club.cid}"
             class="action-a a-remove"
             onclick="return confirm('确定解散此社团？关联活动将同步下架。')">解散</a >
        </td>
      </tr>
    </c:forEach>
    </tbody>
  </table>

  <%-- 分页逻辑 --%>
  <div class="pager-area">
    <c:forEach begin="1" end="${totalPage}" var="pageIndex">
      <a href="${pageContext.request.contextPath}/ClubServlet?action=list&method=list&page=${pageIndex}&searchName=${searchName}"
         class="pager-box ${currentPage == pageIndex ? 'active' : ''}">${pageIndex}</a >
    </c:forEach>
  </div>
</div>

</body>
</html>