<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>营养分析 - 餐厅智能点餐管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcss.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { padding-top: 70px; }
        .nutrition-summary { 
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%); 
            padding: 25px; 
            border-radius: 10px; 
            margin-bottom: 20px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .calories-bar { 
            height: 25px; 
            background: linear-gradient(to right, #27ae60, #f39c12, #e74c3c); 
            border-radius: 15px; 
            margin: 15px 0; 
            position: relative;
        }
        .calories-marker { 
            height: 35px; 
            width: 4px; 
            background-color: #2c3e50; 
            position: absolute; 
            top: -5px; 
            border-radius: 2px;
        }
        .btn-primary { transition: all 0.3s ease; }
        .btn-primary:hover { transform: translateY(-2px); }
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
                    <li class="active"><a href="${pageContext.request.contextPath}/dish/nutrition">营养分析</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">
        <h2>营养分析（创新功能）</h2>
        <p class="lead">根据您的营养需求筛选菜品</p>
        
        <!-- 营养筛选 -->
        <div class="nutrition-summary">
            <form action="${pageContext.request.contextPath}/dish/nutrition" method="get" class="form-inline">
                <div class="form-group">
                    <label>热量范围（kcal）：</label>
                    <input type="number" name="minCalories" value="${minCalories}" placeholder="最小" class="form-control" style="width: 100px;">
                    -
                    <input type="number" name="maxCalories" value="${maxCalories}" placeholder="最大" class="form-control" style="width: 100px;">
                </div>
                <button type="submit" class="btn btn-primary">筛选</button>
                <a href="${pageContext.request.contextPath}/dish/nutrition" class="btn btn-default">重置</a>
            </form>
            
            <!-- 热量参考 -->
            <div style="margin-top: 15px;">
                <p><strong>热量参考：</strong></p>
                <div class="calories-bar"></div>
                <div style="display: flex; justify-content: space-between;">
                    <span>0</span>
                    <span>250</span>
                    <span>500</span>
                    <span>750</span>
                    <span>1000+ kcal</span>
                </div>
                <p class="text-muted">建议：成人每餐热量摄入约 500-800 kcal</p>
            </div>
        </div>
        
        <!-- 菜品列表 -->
        <div class="row">
            <c:forEach items="${dishes}" var="dish">
                <div class="col-md-4">
                    <div class="panel panel-${dish.calories <= 300 ? 'success' : dish.calories <= 600 ? 'warning' : 'danger'}">
                        <div class="panel-heading">
                            <h4 class="panel-title">${dish.dishName}</h4>
                        </div>
                        <div class="panel-body">
                            <p>热量：<strong>${dish.calories} kcal</strong></p>
                            <p>蛋白质：${dish.protein}g | 脂肪：${dish.fat}g | 碳水：${dish.carbohydrate}g</p>
                            <div class="progress">
                                <div class="progress-bar progress-bar-success" style="width: ${dish.protein * 4 / dish.calories * 100}%" title="蛋白质"></div>
                                <div class="progress-bar progress-bar-warning" style="width: ${dish.fat * 9 / dish.calories * 100}%" title="脂肪"></div>
                                <div class="progress-bar progress-bar-info" style="width: ${dish.carbohydrate * 4 / dish.calories * 100}%" title="碳水"></div>
                            </div>
                            <p class="text-muted">营养比例：蛋白质 | 脂肪 | 碳水化合物</p>
                        </div>
                        <div class="panel-footer">
                            <a href="${pageContext.request.contextPath}/dish/detail?id=${dish.dishId}" class="btn btn-primary btn-sm">查看详情</a>
                            <span class="pull-right" style="margin-top: 5px;">￥${dish.price}</span>
                            <div class="clearfix"></div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
        
        <c:if test="${empty dishes}">
            <div class="alert alert-info">暂无符合条件的菜品，请调整筛选条件</div>
        </c:if>
    </div>
    
    <script src="https://cdn.bootcss.com/jquery/3.2.1/jquery.min.js"></script>
    <script src="https://cdn.bootcss.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
</body>
</html>