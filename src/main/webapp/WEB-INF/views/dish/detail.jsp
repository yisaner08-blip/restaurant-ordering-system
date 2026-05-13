<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${dish.dishName} - 餐厅智能点餐管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcss.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { padding-top: 70px; }
        .nutrition-table { margin-top: 20px; }
        .dish-img { 
            width: 100%; 
            border-radius: 10px; 
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }
        .nutrition-card {
            background: linear-gradient(135deg, #27ae60 0%, #2ecc71 100%);
            color: white;
            border-radius: 10px;
            padding: 20px;
            margin-top: 20px;
        }
        .nutrition-item {
            text-align: center;
            padding: 15px;
        }
        .nutrition-item h3 {
            font-size: 32px;
            font-weight: bold;
            margin-bottom: 5px;
        }
        .btn-lg {
            margin-right: 10px;
            padding: 12px 30px;
            font-size: 16px;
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
        </div>
    </nav>

    <div class="container">
        <div class="row">
            <div class="col-md-6">
                <img src="${dish.image != null ? dish.image : 'https://via.placeholder.com/600x400'}" 
                     alt="${dish.dishName}" style="width: 100%;">
            </div>
            <div class="col-md-6">
                <h2>${dish.dishName}</h2>
                <p class="lead">${dish.description}</p>
                <p><strong>价格：</strong><span style="color: #d9534f; font-size: 24px;">￥${dish.price}</span></p>
                <p><strong>分类：</strong>${categoryName}</p>
                
                <!-- 营养信息 -->
                <div class="panel panel-success nutrition-table">
                    <div class="panel-heading">营养信息（每100g）</div>
                    <div class="panel-body">
                        <div class="row">
                            <div class="col-md-3 text-center">
                                <h3 style="color: #d9534f;">${dish.calories}</h3>
                                <p>热量(kcal)</p>
                            </div>
                            <div class="col-md-3 text-center">
                                <h3 style="color: #5cb85c;">${dish.protein}</h3>
                                <p>蛋白质(g)</p>
                            </div>
                            <div class="col-md-3 text-center">
                                <h3 style="color: #f0ad4e;">${dish.fat}</h3>
                                <p>脂肪(g)</p>
                            </div>
                            <div class="col-md-3 text-center">
                                <h3 style="color: #5bc0de;">${dish.carbohydrate}</h3>
                                <p>碳水(g)</p>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- 智能推荐理由 -->
                <c:if test="${not empty recommendReason}">
                    <div class="alert alert-info">
                        <strong>推荐理由：</strong>${recommendReason}
                    </div>
                </c:if>
                
                <div style="margin-top: 20px;">
                    <a href="${pageContext.request.contextPath}/table/list" class="btn btn-primary btn-lg">去点餐</a>
                    <button class="btn btn-success btn-lg" onclick="addToCart(${dish.dishId})">加入购物车</button>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.bootcss.com/jquery/3.2.1/jquery.min.js"></script>
    <script src="https://cdn.bootcss.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
    <script>
        function addToCart(dishId) {
            // 这里可以调用AJAX添加到购物车
            alert('已添加到购物车');
        }
    </script>
</body>
</html>
