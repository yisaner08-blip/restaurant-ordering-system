<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>桌位选择 - 餐厅智能点餐管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcss.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { padding-top: 70px; }
        .table-card { margin-bottom: 25px; }
        .panel-footer .btn { transition: all 0.3s ease; }
        .panel-footer .btn:hover { transform: translateY(-2px); }
    </style>
</head>
<body>
    <!-- 导航栏 -->
    <nav class="navbar navbar-inverse navbar-fixed-top">
        <div class="container">
            <div class="navbar-header">
                <a class="navbar-brand" href="${pageContext.request.contextPath}/index">餐厅点餐系统</a>
            </div>
        </div>
    </nav>

    <div class="container">
        <h2>请选择桌位</h2>
        <p class="lead">选择合适的桌位开始点餐</p>
        
        <div class="row">
            <c:forEach items="${tables}" var="table">
                <div class="col-md-3 table-card">
                    <div class="panel panel-${table.status == 0 ? 'success' : table.status == 1 ? 'danger' : 'warning'}">
                        <div class="panel-heading">
                            <h3 class="panel-title">${table.tableNo}</h3>
                        </div>
                        <div class="panel-body text-center">
                            <p>容量：<strong>${table.capacity}人</strong></p>
                            <p>状态：
                                <c:choose>
                                    <c:when test="${table.status == 0}">
                                        <span class="label label-success">空闲</span>
                                    </c:when>
                                    <c:when test="${table.status == 1}">
                                        <span class="label label-danger">占用</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="label label-warning">预订</span>
                                    </c:otherwise>
                                </c:choose>
                            </p>
                            <p>${table.description}</p>
                        </div>
                        <div class="panel-footer">
                            <c:choose>
                                <c:when test="${table.status == 0}">
                                    <a href="${pageContext.request.contextPath}/order/create?tableId=${table.tableId}" class="btn btn-primary btn-block">选择此桌</a>
                                </c:when>
                                <c:otherwise>
                                    <button disabled class="btn btn-default btn-block">不可用</button>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
    
    <script src="https://cdn.bootcss.com/jquery/3.2.1/jquery.min.js"></script>
    <script src="https://cdn.bootcss.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
</body>
</html>