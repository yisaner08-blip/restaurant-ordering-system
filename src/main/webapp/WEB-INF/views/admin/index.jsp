<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>后台管理 - 餐厅智能点餐管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcss.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.bootcss.com/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { padding-top: 70px; }
        .stat-card { 
            text-align: center; 
            padding: 30px 20px; 
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
            height: 100%;
        }
        .stat-card:hover { 
            transform: translateY(-5px); 
            box-shadow: 0 8px 24px rgba(0,0,0,0.15);
        }
        .stat-card i { 
            font-size: 48px; 
            margin-bottom: 15px; 
            display: block;
        }
        .stat-card .number { 
            font-size: 42px; 
            font-weight: bold; 
            color: #ff6b35;
            display: block;
            margin: 10px 0;
        }
        .stat-card div:last-child { 
            color: #6c757d; 
            font-size: 14px; 
            text-transform: uppercase; 
            letter-spacing: 1px;
        }
        .quick-action-btn { 
            margin: 5px; 
            padding: 12px 25px; 
            transition: all 0.3s ease;
        }
        .quick-action-btn:hover { 
            transform: translateY(-2px); 
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }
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
                    <li class="active"><a href="${pageContext.request.contextPath}/admin/index">首页</a></li>
                    <li><a href="${pageContext.request.contextPath}/dish/admin/list">菜品管理</a></li>
                    <li><a href="${pageContext.request.contextPath}/table/admin/list">餐桌管理</a></li>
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
        <h2>后台管理首页</h2>
        
        <!-- 统计卡片 -->
        <div class="row">
            <div class="col-md-3">
                <div class="panel panel-primary stat-card">
                    <div class="panel-body">
                        <i class="fa fa-users text-primary"></i>
                        <div class="number">${userCount}</div>
                        <div>用户总数</div>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="panel panel-success stat-card">
                    <div class="panel-body">
                        <i class="fa fa-table text-success"></i>
                        <div class="number">${tableCount}</div>
                        <div>餐桌总数</div>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="panel panel-warning stat-card">
                    <div class="panel-body">
                        <i class="fa fa-cutlery text-warning"></i>
                        <div class="number">${dishCount}</div>
                        <div>菜品总数</div>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="panel panel-danger stat-card">
                    <div class="panel-body">
                        <i class="fa fa-shopping-cart text-danger"></i>
                        <div class="number">${orderCount}</div>
                        <div>订单总数</div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 快捷操作 -->
        <div class="row" style="margin-top: 30px;">
            <div class="col-md-12">
                <div class="panel panel-default">
                    <div class="panel-heading">快捷操作</div>
                    <div class="panel-body">
                        <a href="${pageContext.request.contextPath}/dish/admin/add" class="btn btn-primary">添加菜品</a>
                        <a href="${pageContext.request.contextPath}/table/admin/add" class="btn btn-success">添加餐桌</a>
                        <a href="${pageContext.request.contextPath}/order/admin/list" class="btn btn-warning">查看订单</a>
                        <a href="${pageContext.request.contextPath}/admin/statistics" class="btn btn-info">数据统计</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.bootcss.com/jquery/3.2.1/jquery.min.js"></script>
    <script src="https://cdn.bootcss.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
</body>
</html>
