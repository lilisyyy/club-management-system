<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>活动中心 - 校园社团活动管理系统</title>

    <style>
        /* 薄荷绿主题色定义 */
        body {
            font-family: -apple-system, BlinkMacSystemFont, sans-serif;
            margin: 0;
            background-color: #BAE5E5;
            color: #1A7878;
        }

        .container {
            width: 92%;
            max-width: 1140px;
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
            margin-bottom: 24px;
            color: #1A7878;
        }

        /* 检索区域样式 */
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

        .btn-search:hover {
            background: #3A9898;
        }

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

        .btn-create:hover {
            background: #1A7878;
        }

        /* 表格样式 */
        table {
            width: 100%;
            border-collapse: collapse;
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

        tr:hover td {
            background-color: rgba(186,229,229,0.25);
        }

        .club-tag {
            background: rgba(186,229,229,0.6);
            color: #1A7878;
            padding: 4px 10px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
            border: 1px solid #8AD0D0;
        }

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

        .pager-box:hover {
            background: #BAE5E5;
        }

        .pager-box.active {
            background: #3A9898;
            color: white;
            border-color: #3A9898;
            font-weight: 600;
        }
    </style>
</head>

<body>

<%-- 引入公共导航栏 --%>
<jsp:include page="navbar.jsp">
    <jsp:param name="activePage" value="activity" />
</jsp:include>

<div class="container">
    <div class="header-title">全校社团活动中心</div>

    <div class="filter-row">
        <%-- 搜索表单 --%>
        <form action="${pageContext.request.contextPath}/ActivityServlet" method="get" style="margin: 0; display: flex; gap: 8px;">
            <input type="hidden" name="action" value="list">
            <input type="text" name="searchName" value="${searchName}" class="input-text" placeholder="搜索社团活动关键字...">
            <button type="submit" class="btn-search">检索</button>
        </form>

        <%-- 跳转新增页面 --%>
        <a href="${pageContext.request.contextPath}/ActivityServlet?action=toAdd" class="btn-create">
            申报社团活动
        </a >
    </div>

    <table>
        <thead>
        <tr>
            <th style="width: 80px;">活动序号</th>
            <th>活动主题</th>
            <th style="width: 120px;">预算经费(元)</th>
            <th style="width: 180px;">主办社团</th>
            <th>活动内容</th>
            <th style="width: 140px;">管理控制</th>
        </tr>
        </thead>

        <tbody>
        <%-- 活动列表遍历 --%>
        <c:forEach items="${activityList}" var="act" varStatus="status">
            <tr>
                <td># ${(currentPage - 1) * 5 + status.count}</td>
                <td><strong>${act.aname}</strong></td>
                <td style="color: #3A9898; font-weight: 700;">￥${act.fee}</td>
                <td><span class="club-tag">${act.cname}</span></td>
                <td style="color: #666666;">
                        ${fn:substring(act.description, 0, 30)}${fn:length(act.description) > 30 ? '...' : ''}
                </td>
                <td>
                    <a href="${pageContext.request.contextPath}/ActivityServlet?action=toEdit&aid=${act.aid}" class="action-a a-modify">修订</a >
                    <a href="${pageContext.request.contextPath}/ActivityServlet?action=delete&aid=${act.aid}" class="action-a a-remove" onclick="return confirm('确定撤销该活动？')">下架</a >
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <%-- 分页逻辑 --%>
    <div class="pager-area">
        <c:forEach begin="1" end="${totalPage}" var="i">
            <a href="${pageContext.request.contextPath}/ActivityServlet?action=list&page=${i}&searchName=${searchName}"
               class="pager-box ${currentPage == i ? 'active' : ''}">${i}</a >
        </c:forEach>
    </div>
</div>

</body>
</html>