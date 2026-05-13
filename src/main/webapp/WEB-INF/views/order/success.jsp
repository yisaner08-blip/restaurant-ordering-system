<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>订单提交成功 - 餐厅智能点餐管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcss.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { padding-top: 70px; }
        .success-icon { font-size: 72px; color: #27ae60; margin-bottom: 20px; animation: fadeInDown 0.6s ease; }
        .panel { animation: fadeInUp 0.8s ease; }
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
            <div class="col-md-6 col-md-offset-3 text-center">
                <div class="panel panel-success">
                    <div class="panel-heading">
                        <h3>订单提交成功！</h3>
                    </div>
                    <div class="panel-body">
                        <div class="success-icon">
                            <span class="glyphicon glyphicon-ok-circle"></span>
                        </div>
                        <p class="lead">您的订单号是：<strong>${orderNo}</strong></p>
                        <p>请保存好您的订单号，方便后续查询</p>
                        <hr>
                        <div class="row">
                            <div class="col-md-6">
                                <a href="${pageContext.request.contextPath}/order/my" class="btn btn-primary btn-block">查看我的订单</a>
                            </div>
                            <div class="col-md-6">
                                <a href="${pageContext.request.contextPath}/index" class="btn btn-default btn-block">返回首页</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.bootcss.com/jquery/3.2.1/jquery.min.js"></script>
    <script src="https://cdn.bootcss.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
</body>
</html>