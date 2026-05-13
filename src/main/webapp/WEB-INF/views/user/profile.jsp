<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>个人中心 - 餐厅智能点餐管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcss.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { padding-top: 70px; }
        .list-group-item { transition: all 0.3s ease; }
        .list-group-item:hover { background-color: #f8f9fa; }
        .panel { animation: fadeIn 0.6s ease; }
    </style>
</head>
<body>
    <!-- 导航栏 -->
    <nav class="navbar navbar-inverse navbar-fixed-top">
        <div class="container">
            <div class="navbar-header">
                <a class="navbar-brand" href="${pageContext.request.contextPath}/index">餐厅点餐系统</a>
            </div>
            <div class="collapse navbar-collapse">
                <ul class="nav navbar-nav navbar-right">
                    <li><a href="${pageContext.request.contextPath}/user/profile">${sessionScope.user.username}</a></li>
                    <li><a href="${pageContext.request.contextPath}/user/logout">退出</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">
        <div class="row">
            <div class="col-md-3">
                <div class="list-group">
                    <a href="${pageContext.request.contextPath}/user/profile" class="list-group-item active">个人信息</a>
                    <a href="${pageContext.request.contextPath}/order/my" class="list-group-item">我的订单</a>
                    <a href="${pageContext.request.contextPath}/points/my" class="list-group-item">我的积分</a>
                </div>
            </div>
            <div class="col-md-9">
                <div class="panel panel-primary">
                    <div class="panel-heading">个人信息</div>
                    <div class="panel-body">
                        <c:if test="${not empty msg}">
                            <div class="alert alert-success">${msg}</div>
                        </c:if>
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger">${error}</div>
                        </c:if>
                        <form action="${pageContext.request.contextPath}/user/update" method="post">
                            <input type="hidden" name="id" value="${user.userId}">
                            <div class="form-group">
                                <label>用户名</label>
                                <input type="text" class="form-control" value="${user.username}" readonly>
                            </div>
                            <div class="form-group">
                                <label for="phone">手机号</label>
                                <input type="text" class="form-control" id="phone" name="phone" value="${user.phone}">
                            </div>
                            <div class="form-group">
                                <label for="email">邮箱</label>
                                <input type="email" class="form-control" id="email" name="email" value="${user.email}">
                            </div>
                            <div class="form-group">
                                <label>积分</label>
                                <p class="form-control-static">${user.points}</p>
                            </div>
                            <div class="form-group">
                                <label>等级</label>
                                <p class="form-control-static">
                                    <c:choose>
                                        <c:when test="${user.level == 1}">普通会员</c:when>
                                        <c:when test="${user.level == 2}">银卡会员</c:when>
                                        <c:when test="${user.level == 3}">金卡会员</c:when>
                                        <c:otherwise>普通会员</c:otherwise>
                                    </c:choose>
                                </p>
                            </div>
                            <button type="submit" class="btn btn-primary">更新信息</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.bootcss.com/jquery/3.2.1/jquery.min.js"></script>
    <script src="https://cdn.bootcss.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
</body>
</html>
