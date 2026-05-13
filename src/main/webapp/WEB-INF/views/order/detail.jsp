<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>订单详情 - 餐厅智能点餐管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcss.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { padding-top: 70px; }
        .table { box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
        .btn { transition: all 0.3s ease; }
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
        <div class="row">
            <div class="col-md-12">
                <div class="panel panel-primary">
                    <div class="panel-heading">订单详情</div>
                    <div class="panel-body">
                        <div class="row">
                            <div class="col-md-6">
                                <p><strong>订单号：</strong>${order.orderNo}</p>
                                <p><strong>桌位：</strong>${order.tableNo}</p>
                                <p><strong>订单状态：</strong>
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
                                </p>
                            </div>
                            <div class="col-md-6">
                                <p><strong>创建时间：</strong>${order.createTime}</p>
                                <p><strong>支付时间：</strong>${order.payTime}</p>
                                <p><strong>总金额：</strong><span style="color: #d9534f; font-size: 18px; font-weight: bold;">￥${order.totalAmount}</span></p>
                            </div>
                        </div>
                        
                        <hr>
                        
                        <h4>菜品明细</h4>
                        <table class="table table-striped">
                            <thead>
                                <tr>
                                    <th>菜品名称</th>
                                    <th>单价</th>
                                    <th>数量</th>
                                    <th>小计</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${details}" var="detail">
                                    <tr>
                                        <td>${detail.dishName}</td>
                                        <td>￥${detail.price}</td>
                                        <td>${detail.quantity}</td>
                                        <td>￥${detail.subtotal}</td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                            <tfoot>
                                <tr>
                                    <td colspan="3" class="text-right"><strong>合计：</strong></td>
                                    <td><strong>￥${order.totalAmount}</strong></td>
                                </tr>
                            </tfoot>
                        </table>
                        
                        <div style="margin-top: 20px;">
                            <a href="${pageContext.request.contextPath}/order/my" class="btn btn-default">返回订单列表</a>
                            <c:if test="${order.orderStatus == 0}">
                                <a href="${pageContext.request.contextPath}/order/pay?id=${order.orderId}" class="btn btn-success" onclick="return confirm('确认支付吗？')">去支付</a>
                                <a href="${pageContext.request.contextPath}/order/cancel?id=${order.orderId}" class="btn btn-danger" onclick="return confirm('确认取消订单吗？')">取消订单</a>
                            </c:if>
                            <c:if test="${order.orderStatus == 1}">
                                <a href="${pageContext.request.contextPath}/order/complete?id=${order.orderId}" class="btn btn-primary" onclick="return confirm('确认完成订单吗？')">完成订单</a>
                                <a href="${pageContext.request.contextPath}/order/refund?id=${order.orderId}" class="btn btn-warning" onclick="return confirm('确认退款吗？')">退款</a>
                            </c:if>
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