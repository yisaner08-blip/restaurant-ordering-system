<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>餐厅智能点餐管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcss.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.bootcss.com/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .hero-section { 
            background: linear-gradient(rgba(0,0,0,0.55), rgba(0,0,0,0.55)), 
                        url('https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=1920&q=80'); 
            background-size: cover; 
            background-position: center; 
            background-attachment: fixed;
            color: white; 
            padding: 120px 0; 
            text-align: center;
            margin-bottom: 50px;
        }
        .hero-section h1 {
            font-size: 48px;
            font-weight: bold;
            margin-bottom: 20px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.5);
        }
        .hero-section p {
            font-size: 20px;
            margin-bottom: 30px;
        }
        .dish-card { margin-bottom: 25px; }
        .table-status { display: inline-block; width: 20px; height: 20px; border-radius: 50%; margin-right: 5px; }
        .status-free { background-color: #27ae60; }
        .status-occupied { background-color: #e74c3c; }
        .status-reserved { background-color: #f39c12; }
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
                <ul class="nav navbar-nav">
                    <li><a href="${pageContext.request.contextPath}/dish/list">菜品浏览</a></li>
                    <li><a href="${pageContext.request.contextPath}/table/visual">桌位状态</a></li>
                    <li><a href="${pageContext.request.contextPath}/dish/nutrition">营养分析</a></li>
                </ul>
                <ul class="nav navbar-nav navbar-right">
                    <c:choose>
                        <c:when test="${not empty sessionScope.user}">
                            <li><a href="${pageContext.request.contextPath}/user/profile">${sessionScope.user.username}</a></li>
                            <li><a href="${pageContext.request.contextPath}/order/my">我的订单</a></li>
                            <li><a href="${pageContext.request.contextPath}/user/logout">退出</a></li>
                            <c:if test="${sessionScope.user.userType == 0}">
                                <li><a href="${pageContext.request.contextPath}/admin/index">后台管理</a></li>
                            </c:if>
                        </c:when>
                        <c:otherwise>
                            <li><a href="${pageContext.request.contextPath}/user/login">登录</a></li>
                            <li><a href="${pageContext.request.contextPath}/user/register">注册</a></li>
                        </c:otherwise>
                    </c:choose>
                </ul>
            </div>
        </div>
    </nav>

    <!-- 主横幅 -->
    <div class="hero-section">
        <h1>欢迎来到智能餐厅</h1>
        <p>体验智能点餐、营养分析、个性化推荐</p>
        <a href="${pageContext.request.contextPath}/table/list" class="btn btn-primary btn-lg">立即点餐</a>
    </div>

        <!-- 推荐菜品 -->
        <div class="container" style="margin-top: 50px;">
            <h2 class="text-center">热门推荐</h2>
            <div class="row">
                <c:forEach items="${recommendDishes}" var="dish">
                    <div class="col-md-4 dish-card">
                        <div class="thumbnail">
                            <img src="${dish.image != null ? dish.image : 'https://via.placeholder.com/300x200'}" alt="${dish.dishName}">
                            <div class="caption">
                                <h3>${dish.dishName}</h3>
                                <p>${dish.description}</p>
                                <p><strong>价格：￥${dish.price}</strong></p>
                                <p>热量：${dish.calories} kcal</p>
                                <p><a href="${pageContext.request.contextPath}/dish/detail?id=${dish.dishId}" class="btn btn-primary">查看详情</a></p>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>

    <!-- 桌位状态概览 -->
    <div class="container" style="margin-top: 50px;">
        <h2 class="text-center">桌位状态概览</h2>
        <div class="row">
            <div class="col-md-12 text-center">
                <span class="table-status status-free"></span> 空闲
                <span class="table-status status-occupied"></span> 占用
                <span class="table-status status-reserved"></span> 预订
            </div>
        </div>
        <div class="row" style="margin-top: 20px;">
            <c:forEach items="${tables}" var="table">
                <div class="col-md-2 text-center" style="margin-bottom: 15px;">
                    <div class="panel panel-${table.status == 0 ? 'success' : table.status == 1 ? 'danger' : 'warning'}">
                        <div class="panel-heading">${table.tableNo}</div>
                        <div class="panel-body">
                            <p>容量：${table.capacity}人</p>
                            <p>${table.status == 0 ? '空闲' : table.status == 1 ? '占用' : '预订'}</p>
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
