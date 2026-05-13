<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>餐桌管理 - 餐厅智能点餐管理系统</title>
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
                <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/index">餐厅点餐系统 - 后台管理</a>
            </div>
            <div class="collapse navbar-collapse">
                <ul class="nav navbar-nav">
                    <li><a href="${pageContext.request.contextPath}/dish/admin/list">菜品管理</a></li>
                    <li class="active"><a href="${pageContext.request.contextPath}/table/admin/list">餐桌管理</a></li>
                    <li><a href="${pageContext.request.contextPath}/order/admin/list">订单管理</a></li>
                    <li><a href="${pageContext.request.contextPath}/admin/statistics">数据统计</a></li>
                </ul>
                <ul class="nav navbar-nav navbar-right">
                    <li><a href="${pageContext.request.contextPath}/index">返回前台</a></li>
                    <li><a href="${pageContext.request.contextPath}/user/logout">退出</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <div class="panel panel-primary">
                    <div class="panel-heading">
                        餐桌管理
                        <a href="${pageContext.request.contextPath}/table/admin/add" class="btn btn-success btn-xs pull-right">添加餐桌</a>
                    </div>
                    <div class="panel-body">
                        <c:if test="${not empty msg}">
                            <div class="alert alert-success">${msg}</div>
                        </c:if>
                        <table class="table table-striped">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>桌号</th>
                                    <th>容量(人)</th>
                                    <th>状态</th>
                                    <th>描述</th>
                                    <th>操作</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${tables}" var="table">
                                    <tr>
                                        <td>${table.tableId}</td>
                                        <td>${table.tableNo}</td>
                                        <td>${table.capacity}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${table.status == 0}">
                                                    <span class="status-free"><i class="fa fa-circle"></i> 空闲</span>
                                                </c:when>
                                                <c:when test="${table.status == 1}">
                                                    <span class="status-occupied"><i class="fa fa-circle"></i> 占用</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="status-reserved"><i class="fa fa-circle"></i> 预订</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>${table.description}</td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/table/admin/edit?id=${table.tableId}" class="btn btn-primary btn-xs">编辑</a>
                                            <a href="${pageContext.request.contextPath}/table/admin/delete?id=${table.tableId}" class="btn btn-danger btn-xs" onclick="return confirm('确定删除吗？')">删除</a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.bootcss.com/jquery/3.2.1/jquery.min.js"></script>
    <script src="https://cdn.bootcss.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
</body>
</html>