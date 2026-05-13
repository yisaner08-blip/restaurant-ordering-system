<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>数据统计 - 餐厅智能点餐管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcss.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="https://cdn.bootcss.com/echarts/5.4.3/echarts.min.js"></script>
    <style>
        body { padding-top: 70px; }
        .chart-container { 
            height: 400px; 
            margin-bottom: 30px; 
            background: white; 
            border-radius: 10px; 
            padding: 20px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .panel { animation: fadeIn 0.6s ease; }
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
                    <li><a href="${pageContext.request.contextPath}/table/admin/list">餐桌管理</a></li>
                    <li><a href="${pageContext.request.contextPath}/order/admin/list">订单管理</a></li>
                    <li class="active"><a href="${pageContext.request.contextPath}/admin/statistics">数据统计</a></li>
                </ul>
                <ul class="nav navbar-nav navbar-right">
                    <li><a href="${pageContext.request.contextPath}/index">返回前台</a></li>
                    <li><a href="${pageContext.request.contextPath}/user/logout">退出</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">
        <h2>数据统计（创新功能）</h2>
        
        <!-- 统计卡片 -->
        <div class="row">
            <div class="col-md-3">
                <div class="panel panel-primary">
                    <div class="panel-heading">今日订单</div>
                    <div class="panel-body text-center">
                        <h3>${todayOrders}</h3>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="panel panel-success">
                    <div class="panel-heading">今日营收</div>
                    <div class="panel-body text-center">
                        <h3>￥${todayRevenue}</h3>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 图表 -->
        <div class="row">
            <div class="col-md-6">
                <div class="panel panel-default">
                    <div class="panel-heading">订单趋势（近7天）</div>
                    <div class="panel-body">
                        <div id="orderTrendChart" class="chart-container"></div>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="panel panel-default">
                    <div class="panel-heading">菜品销量排行</div>
                    <div class="panel-body">
                        <div id="dishRankChart" class="chart-container"></div>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="row">
            <div class="col-md-6">
                <div class="panel panel-default">
                    <div class="panel-heading">桌位使用率</div>
                    <div class="panel-body">
                        <div id="tableUsageChart" class="chart-container"></div>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="panel panel-default">
                    <div class="panel-heading">营收统计（近30天）</div>
                    <div class="panel-body">
                        <div id="revenueChart" class="chart-container"></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.bootcss.com/jquery/3.2.1/jquery.min.js"></script>
    <script src="https://cdn.bootcss.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
    <script>
        // 订单趋势图
        var orderTrendChart = echarts.init(document.getElementById('orderTrendChart'));
        var orderTrendOption = {
            xAxis: {
                type: 'category',
                data: ['5-3', '5-4', '5-5', '5-6', '5-7', '5-8', '5-9']
            },
            yAxis: {
                type: 'value'
            },
            series: [{
                data: [12, 18, 15, 22, 20, 25, 23],
                type: 'line',
                smooth: true
            }]
        };
        orderTrendChart.setOption(orderTrendOption);
        
        // 菜品销量排行
        var dishRankChart = echarts.init(document.getElementById('dishRankChart'));
        var dishRankOption = {
            xAxis: {
                type: 'category',
                data: ['宫保鸡丁', '鱼香肉丝', '水煮鱼', '麻婆豆腐', '回锅肉']
            },
            yAxis: {
                type: 'value'
            },
            series: [{
                data: [150, 120, 100, 80, 70],
                type: 'bar'
            }]
        };
        dishRankChart.setOption(dishRankOption);
        
        // 桌位使用率
        var tableUsageChart = echarts.init(document.getElementById('tableUsageChart'));
        var tableUsageOption = {
            series: [{
                type: 'pie',
                data: [
                    {value: 60, name: '使用中'},
                    {value: 40, name: '空闲'}
                ]
            }]
        };
        tableUsageChart.setOption(tableUsageOption);
        
        // 营收统计
        var revenueChart = echarts.init(document.getElementById('revenueChart'));
        var revenueOption = {
            xAxis: {
                type: 'category',
                data: ['4月10日', '4月11日', '4月12日', '4月13日', '4月14日']
            },
            yAxis: {
                type: 'value'
            },
            series: [{
                data: [3500, 4200, 3800, 4500, 5000],
                type: 'bar'
            }]
        };
        revenueChart.setOption(revenueOption);
    </script>
</body>
</html>