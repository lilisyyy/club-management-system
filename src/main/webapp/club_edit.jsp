<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>修订社团 - 校园社团活动管理系统</title>

    <style>
        /* 薄荷绿主题色定义 */
        body {
            font-family: -apple-system, BlinkMacSystemFont, sans-serif;
            margin: 0;
            background-color: #BAE5E5;
            color: #1A7878;
        }

        .container {
            width: 500px;
            margin: 40px auto 60px auto;
            background: #ffffff;
            padding: 40px;
            border-radius: 24px;
            border: 1px solid #8AD0D0;
            box-shadow: 0 12px 40px rgba(26,120,120,0.08);
            position: relative;
        }

        /* 返回列表链接样式 */
        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            color: #5AB8B8;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 20px;
            transition: color 0.2s, transform 0.2s;
        }

        .back-link:hover {
            color: #1A7878;
            transform: translateX(-4px);
        }

        .header-title {
            font-size: 20px;
            font-weight: 700;
            color: #1A7878;
            margin-bottom: 28px;
            border-left: 4px solid #3A9898;
            padding-left: 12px;
        }

        .form-group { margin-bottom: 24px; }
        .form-label { display: block; font-size: 14px; font-weight: 600; color: #1A7878; margin-bottom: 10px; }

        .input-control {
            width: 100%;
            padding: 12px;
            box-sizing: border-box;
            border: 1px solid #8AD0D0;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
            transition: all 0.2s;
            color: #1A7878;
        }

        .input-control:disabled {
            background-color: #f5f5f5;
            border-color: #e0e0e0;
            color: #999999;
            cursor: not-allowed;
        }

        .input-control:focus:not(:disabled) {
            border-color: #3A9898;
            box-shadow: 0 0 0 3px rgba(58,152,152,0.1);
        }

        .btn-group { display: flex; gap: 12px; margin-top: 32px; }

        .btn-submit {
            flex: 2;
            padding: 12px;
            background: #3A9898;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s;
            box-shadow: 0 4px 10px rgba(58,152,152,0.2);
        }

        .btn-submit:hover { background: #1A7878; }

        .btn-cancel {
            flex: 1;
            padding: 12px;
            background: #eeeeee;
            color: #666666;
            text-decoration: none;
            text-align: center;
            border-radius: 6px;
            font-size: 14px;
            transition: background 0.2s;
        }

        .btn-cancel:hover { background: #e0e0e0; }
    </style>
</head>

<body>

<%-- 导航栏引入 --%>
<jsp:include page="navbar.jsp">
    <jsp:param name="activePage" value="club" />
</jsp:include>

<div class="container">
    <%-- 返回链接 --%>
    <a href="${pageContext.request.contextPath}/ClubServlet?action=list&method=list" class="back-link">
        <i class="fa-solid fa-arrow-left"></i> 返回社团列表
    </a >

    <div class="header-title">修订社团信息</div>

    <%-- 修订社团表单 --%>
    <form action="${pageContext.request.contextPath}/ClubServlet?action=update" method="post">
        <input type="hidden" name="cid" value="${club.cid}">

        <div class="form-group">
            <label class="form-label">社团ID(不可变)</label>
            <input type="text" class="input-control" value="社团ID：${club.cid}" disabled>
        </div>

        <div class="form-group">
            <label class="form-label">更改社团名称</label>
            <input type="text" name="cname" class="input-control" value="${club.cname}" required>
        </div>

        <div class="btn-group">
            <button type="submit" class="btn-submit">确认并保存</button>
            <a href="${pageContext.request.contextPath}/ClubServlet?action=list&method=list"
               class="btn-cancel">取消</a >
        </div>
    </form>
</div>

</body>
</html>