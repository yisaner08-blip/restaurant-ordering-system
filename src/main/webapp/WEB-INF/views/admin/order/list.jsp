<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>订单管理 - 餐厅智能点餐管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcss.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { padding-top: 70px; }
        .table { box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
        .btn-xs { transition: all 0.3s ease; }
        .btn-xs:hover { transform: translateY(-2px); }
        .pagination { margin: 0; }
        .page-info { line-height: 32px; }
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
                    <li class="active"><a href="${pageContext.request.contextPath}/order/admin/list">订单管理</a></li>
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
        <h2>订单管理</h2>
        
        <!-- 搜索表单 -->
        <div class="row" style="margin-bottom: 15px;">
            <div class="col-md-12">
                <form class="form-inline" action="${pageContext.request.contextPath}/order/admin/list" method="get">
                    <input type="text" name="orderNo" class="form-control" placeholder="订单号" value="${orderNo}">
                    <select name="orderStatus" class="form-control">
                        <option value="">所有状态</option>
                        <option value="0" ${orderStatus == 0 ? 'selected' : ''}>待支付</option>
                        <option value="1" ${orderStatus == 1 ? 'selected' : ''}>已支付</option>
                        <option value="2" ${orderStatus == 2 ? 'selected' : ''}>已完成</option>
                        <option value="3" ${orderStatus == 3 ? 'selected' : ''}>已取消</option>
                        <option value="4" ${orderStatus == 4 ? 'selected' : ''}>已退款</option>
                    </select>
                    <input type="date" name="startTime" class="form-control" value="${startTime}" placeholder="开始时间">
                    <input type="date" name="endTime" class="form-control" value="${endTime}" placeholder="结束时间">
                    <button type="submit" class="btn btn-primary">搜索</button>
                    <a href="${pageContext.request.contextPath}/order/admin/list" class="btn btn-default">重置</a>
                </form>
            </div>
        </div>

        <div class="row">
            <div class="col-md-12">
                <div class="panel panel-primary">
                    <div class="panel-heading">
                        订单列表
                    </div>
                    <div class="panel-body">
                        <c:if test="${not empty msg}">
                            <div class="alert alert-success">${msg}</div>
                        </c:if>
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger">${error}</div>
                        </c:if>
                        
                        <!-- 批量操作 -->
                        <div class="row" style="margin-bottom: 10px;">
                            <div class="col-md-6">
                                <button onclick="batchDelete()" class="btn btn-danger btn-xs">批量删除</button>
                                <button onclick="batchComplete()" class="btn btn-success btn-xs">批量完成</button>
                                <button onclick="batchCancel()" class="btn btn-warning btn-xs">批量取消</button>
                            </div>
                            <div class="col-md-6 text-right">
                                <span class="page-info">共 ${totalCount} 条记录，共 ${totalPages} 页</span>
                            </div>
                        </div>
                        
                        <table class="table table-striped">
                            <thead>
                                <tr>
                                    <th><input type="checkbox" onclick="toggleAll(this)"></th>
                                    <th>订单号</th>
                                    <th>用户</th>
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
                                        <td><input type="checkbox" name="orderId" value="${order.orderId}"></td>
                                        <td>${order.orderNo}</td>
                                        <td>${order.userName}</td>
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
                                                    <span class="label label-info">已退款</span>
                                                </c:when>
                                            </c:choose>
                                        </td>
                                        <td>${order.createTime}</td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/order/detail?id=${order.orderId}" class="btn btn-primary btn-xs">详情</a>
                                            <c:if test="${order.orderStatus == 0}">
                                                <button onclick="updateStatus(${order.orderId}, 1)" class="btn btn-success btn-xs">标记已支付</button>
                                            </c:if>
                                            <c:if test="${order.orderStatus == 1}">
                                                <button onclick="updateStatus(${order.orderId}, 2)" class="btn btn-default btn-xs">标记已完成</button>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                        
                        <!-- 分页控件 -->
                        <div class="row">
                            <div class="col-md-12 text-center">
                                <nav>
                                    <ul class="pagination">
                                        <li ${currentPage == 1 ? 'class="disabled"' : ''}>
                                            <a href="${pageContext.request.contextPath}/order/admin/list?page=${currentPage-1}&pageSize=${pageSize}&orderNo=${orderNo}&orderStatus=${orderStatus}&startTime=${startTime}&endTime=${endTime}">&laquo; 上一页</a>
                                        </li>
                                        <c:forEach begin="1" end="${totalPages}" var="i">
                                            <li ${currentPage == i ? 'class="active"' : ''}>
                                                <a href="${pageContext.request.contextPath}/order/admin/list?page=${i}&pageSize=${pageSize}&orderNo=${orderNo}&orderStatus=${orderStatus}&startTime=${startTime}&endTime=${endTime}">${i}</a>
                                            </li>
                                        </c:forEach>
                                        <li ${currentPage == totalPages ? 'class="disabled"' : ''}>
                                            <a href="${pageContext.request.contextPath}/order/admin/list?page=${currentPage+1}&pageSize=${pageSize}&orderNo=${orderNo}&orderStatus=${orderStatus}&startTime=${startTime}&endTime=${endTime}">下一页 &raquo;</a>
                                        </li>
                                    </ul>
                                </nav>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.bootcss.com/jquery/3.2.1/jquery.min.js"></script>
    <script src="https://cdn.bootcss.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
    <script>
        // 全选/取消全选
        function toggleAll(source) {
            var checkboxes = document.getElementsByName('orderId');
            for (var i = 0; i < checkboxes.length; i++) {
                checkboxes[i].checked = source.checked;
            }
        }
        
        // 获取选中的ID数组
        function getSelectedIds() {
            var checkboxes = document.getElementsByName('orderId');
            var ids = [];
            for (var i = 0; i < checkboxes.length; i++) {
                if (checkboxes[i].checked) {
                    ids.push(checkboxes[i].value);
                }
            }
            return ids;
        }
        
        // 批量删除
        function batchDelete() {
            var ids = getSelectedIds();
            if (ids.length == 0) {
                alert('请至少选择一个订单');
                return;
            }
            if (confirm('确定要删除选中的 ' + ids.length + ' 个订单吗？')) {
                $.ajax({
                    url: '${pageContext.request.contextPath}/order/admin/batchDelete',
                    type: 'post',
                    data: {ids: ids},
                    traditional: true,
                    success: function(result) {
                        if (result.success) {
                            location.reload();
                        } else {
                            alert('操作失败');
                        }
                    }
                });
            }
        }
        
        // 批量完成
        function batchComplete() {
            var ids = getSelectedIds();
            if (ids.length == 0) {
                alert('请至少选择一个订单');
                return;
            }
            if (confirm('确定要完成选中的 ' + ids.length + ' 个订单吗？')) {
                $.ajax({
                    url: '${pageContext.request.contextPath}/order/admin/batchUpdateStatus',
                    type: 'post',
                    data: {ids: ids, status: 2},
                    traditional: true,
                    success: function(result) {
                        if (result.success) {
                            location.reload();
                        } else {
                            alert('操作失败');
                        }
                    }
                });
            }
        }
        
        // 批量取消
        function batchCancel() {
            var ids = getSelectedIds();
            if (ids.length == 0) {
                alert('请至少选择一个订单');
                return;
            }
            if (confirm('确定要取消选中的 ' + ids.length + ' 个订单吗？')) {
                $.ajax({
                    url: '${pageContext.request.contextPath}/order/admin/batchUpdateStatus',
                    type: 'post',
                    data: {ids: ids, status: 3},
                    traditional: true,
                    success: function(result) {
                        if (result.success) {
                            location.reload();
                        } else {
                            alert('操作失败');
                        }
                    }
                });
            }
        }
        
        // 更新订单状态
        function updateStatus(id, status) {
            if (confirm('确定要更改订单状态吗？')) {
                $.ajax({
                    url: '${pageContext.request.contextPath}/order/admin/updateStatus',
                    type: 'post',
                    data: {id: id, status: status},
                    success: function(result) {
                        if (result.success) {
                            location.reload();
                        } else {
                            alert('操作失败');
                        }
                    }
                });
            }
        }
    </script>
</body>
</html>