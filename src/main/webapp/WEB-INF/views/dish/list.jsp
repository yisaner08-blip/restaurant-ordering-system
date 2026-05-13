<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>菜品浏览 - 餐厅智能点餐管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcss.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .dish-card { margin-bottom: 25px; }
        .dish-card .panel {
            transition: all 0.3s ease;
        }
        .dish-card .panel:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 24px rgba(0,0,0,0.15);
        }
        .dish-card .panel-body img {
            width: 100%;
            height: 180px;
            object-fit: cover;
            border-radius: 4px;
            margin-bottom: 10px;
        }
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

    <div class="container">
        <!-- 搜索栏 -->
        <div class="row" style="margin-bottom: 20px;">
            <form action="${pageContext.request.contextPath}/dish/search" method="get" class="form-inline">
                <div class="form-group">
                    <input type="text" class="form-control" name="keyword" placeholder="搜索菜品..." value="${keyword}">
                </div>
                <button type="submit" class="btn btn-primary">搜索</button>
            </form>
        </div>
        
        <!-- 分类筛选 -->
        <div class="row" style="margin-bottom: 20px;">
            <a href="${pageContext.request.contextPath}/dish/list" class="btn btn-${empty currentCategory ? 'primary' : 'default'}">全部</a>
            <c:forEach items="${categories}" var="category">
                <a href="${pageContext.request.contextPath}/dish/list?categoryId=${category.categoryId}" 
                   class="btn btn-${currentCategory == category.categoryId ? 'primary' : 'default'}">${category.categoryName}</a>
            </c:forEach>
        </div>
        
        <!-- 菜品列表 -->
        <div class="row">
            <c:forEach items="${dishes}" var="dish">
                <div class="col-md-4 dish-card">
                    <div class="panel panel-primary">
                        <div class="panel-heading">${dish.dishName}</div>
                        <div class="panel-body">
                            <img src="${dish.image != null ? dish.image : 'https://via.placeholder.com/300x200'}" alt="${dish.dishName}">
                            <p>${dish.description}</p>
                            <p>热量：${dish.calories} kcal | 蛋白质：${dish.protein}g</p>
                        </div>
                        <div class="panel-footer">
                            <strong>￥${dish.price}</strong>
                            <a href="${pageContext.request.contextPath}/dish/detail?id=${dish.dishId}" class="btn btn-primary btn-sm pull-right">查看详情</a>
                            <div class="clearfix"></div>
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
