<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>我的订单 - 餐厅智能点餐管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcss.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { padding-top: 70px; }
        .table { box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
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
                    <li class="active"><a href="${pageContext.request.contextPath}/order/my">我的订单</a></li>
                    <li><a href="${pageContext.request.contextPath}/user/logout">退出</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">
        <h2>我的订单</h2>
        
        <c:if test="${not empty msg}">
            <div class="alert alert-success">${msg}</div>
        </c:if>
        
        <c:choose>
            <c:when test="${not empty orders}">
                <table class="table table-striped">
                    <thead>
                        <tr>
                            <th>订单号</th>
                            <th>桌位</th>
                            <th>总金额</th>
                            <th>状态</th>
                            <th>创建时间</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${orders}" var="order">
                            <tr>
                                <td>${order.orderNo}</td>
                                <td>${order.tableNo}</td>
                                <td>￥${order.totalAmount}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${order.orderStatus == 0}">
                                            <span class="label label-warning">待支付</span>
                                        </c:when>
                                        <c:when test="${order.orderStatus == 1}">
                                            <span class="label label-success">已支付</span>
                                        </c:when>
                                        <c:when test="${order.orderStatus == 2}">
                                            <span class="label label-default">已完成</span>
                                        </c:when>
                                        <c:when test="${order.orderStatus == 3}">
                                            <span class="label label-danger">已取消</span>
                                        </c:when>
                                        <c:when test="${order.orderStatus == 4}">
                                            <span class="label label-warning">已退款</span>
                                        </c:when>
                                    </c:choose>
                                </td>
                                <td>${order.createTime}</td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/order/detail?id=${order.orderId}" class="btn btn-primary btn-xs">详情</a>
                                    <c:if test="${order.orderStatus == 0}">
                                        <a href="${pageContext.request.contextPath}/order/pay?id=${order.orderId}" class="btn btn-success btn-xs" onclick="return confirm('确认支付吗？')">支付</a>
                                        <a href="${pageContext.request.contextPath}/order/cancel?id=${order.orderId}" class="btn btn-danger btn-xs" onclick="return confirm('确认取消订单吗？')">取消</a>
                                    </c:if>
                                    <c:if test="${order.orderStatus == 1}">
                                        <a href="${pageContext.request.contextPath}/order/complete?id=${order.orderId}" class="btn btn-primary btn-xs" onclick="return confirm('确认完成订单吗？')">完成</a>
                                        <a href="${pageContext.request.contextPath}/order/refund?id=${order.orderId}" class="btn btn-warning btn-xs" onclick="return confirm('确认退款吗？')">退款</a>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="alert alert-info">暂无订单，<a href="${pageContext.request.contextPath}/table/list">去点餐</a></div>
            </c:otherwise>
        </c:choose>
    </div>
    
    <script src="https://cdn.bootcss.com/jquery/3.2.1/jquery.min.js"></script>
    <script src="https://cdn.bootcss.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
</body>
</html>