<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>菜品管理 - 餐厅智能点餐管理系统</title>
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
                    <li class="active"><a href="${pageContext.request.contextPath}/dish/admin/list">菜品管理</a></li>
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
        <!-- 搜索表单 -->
        <div class="row" style="margin-bottom: 15px;">
            <div class="col-md-12">
                <form class="form-inline" action="${pageContext.request.contextPath}/dish/admin/list" method="get">
                    <input type="text" name="dishName" class="form-control" placeholder="菜品名称" value="${dishName}">
                    <select name="categoryId" class="form-control">
                        <option value="">所有分类</option>
                        <c:forEach items="${categories}" var="category">
                            <option value="${category.categoryId}" ${categoryId == category.categoryId ? 'selected' : ''}>${category.categoryName}</option>
                        </c:forEach>
                    </select>
                    <select name="status" class="form-control">
                        <option value="">所有状态</option>
                        <option value="1" ${status == 1 ? 'selected' : ''}>上架中</option>
                        <option value="0" ${status == 0 ? 'selected' : ''}>已下架</option>
                    </select>
                    <button type="submit" class="btn btn-primary">搜索</button>
                    <a href="${pageContext.request.contextPath}/dish/admin/list" class="btn btn-default">重置</a>
                </form>
            </div>
        </div>

        <div class="row">
            <div class="col-md-12">
                <div class="panel panel-primary">
                    <div class="panel-heading">
                        菜品管理
                        <a href="${pageContext.request.contextPath}/dish/admin/add" class="btn btn-success btn-xs pull-right">添加菜品</a>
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
                                <button onclick="batchUp()" class="btn btn-success btn-xs">批量上架</button>
                                <button onclick="batchDown()" class="btn btn-warning btn-xs">批量下架</button>
                            </div>
                            <div class="col-md-6 text-right">
                                <span class="page-info">共 ${totalCount} 条记录，共 ${totalPages} 页</span>
                            </div>
                        </div>
                        
                        <table class="table table-striped">
                            <thead>
                                <tr>
                                    <th><input type="checkbox" onclick="toggleAll(this)"></th>
                                    <th>ID</th>
                                    <th>菜品名称</th>
                                    <th>分类</th>
                                    <th>价格</th>
                                    <th>热量(kcal)</th>
                                    <th>状态</th>
                                    <th>操作</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${dishes}" var="dish">
                                    <tr>
                                        <td><input type="checkbox" name="dishId" value="${dish.dishId}"></td>
                                        <td>${dish.dishId}</td>
                                        <td>${dish.dishName}</td>
                                        <td>${dish.categoryName}</td>
                                        <td>￥${dish.price}</td>
                                        <td>${dish.calories}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${dish.status == 1}">
                                                    <span class="label label-success">上架中</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="label label-default">已下架</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/dish/admin/edit?id=${dish.dishId}" class="btn btn-primary btn-xs">编辑</a>
                                            <a href="${pageContext.request.contextPath}/dish/admin/delete?id=${dish.dishId}" class="btn btn-danger btn-xs" onclick="return confirm('确定删除吗？')">删除</a>
                                            <button onclick="toggleStatus(${dish.dishId}, ${dish.status == 1 ? 0 : 1})" class="btn btn-warning btn-xs">
                                                ${dish.status == 1 ? '下架' : '上架'}
                                            </button>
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
                                            <a href="${pageContext.request.contextPath}/dish/admin/list?page=${currentPage-1}&pageSize=${pageSize}&dishName=${dishName}&categoryId=${categoryId}&status=${status}">&laquo; 上一页</a>
                                        </li>
                                        <c:forEach begin="1" end="${totalPages}" var="i">
                                            <li ${currentPage == i ? 'class="active"' : ''}>
                                                <a href="${pageContext.request.contextPath}/dish/admin/list?page=${i}&pageSize=${pageSize}&dishName=${dishName}&categoryId=${categoryId}&status=${status}">${i}</a>
                                            </li>
                                        </c:forEach>
                                        <li ${currentPage == totalPages ? 'class="disabled"' : ''}>
                                            <a href="${pageContext.request.contextPath}/dish/admin/list?page=${currentPage+1}&pageSize=${pageSize}&dishName=${dishName}&categoryId=${categoryId}&status=${status}">下一页 &raquo;</a>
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
            var checkboxes = document.getElementsByName('dishId');
            for (var i = 0; i < checkboxes.length; i++) {
                checkboxes[i].checked = source.checked;
            }
        }
        
        // 获取选中的ID数组
        function getSelectedIds() {
            var checkboxes = document.getElementsByName('dishId');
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
                alert('请至少选择一个菜品');
                return;
            }
            if (confirm('确定要删除选中的 ' + ids.length + ' 个菜品吗？')) {
                $.ajax({
                    url: '${pageContext.request.contextPath}/dish/admin/batchDelete',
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
        
        // 批量上架
        function batchUp() {
            var ids = getSelectedIds();
            if (ids.length == 0) {
                alert('请至少选择一个菜品');
                return;
            }
            if (confirm('确定要上架选中的 ' + ids.length + ' 个菜品吗？')) {
                $.ajax({
                    url: '${pageContext.request.contextPath}/dish/admin/batchUpdateStatus',
                    type: 'post',
                    data: {ids: ids, status: 1},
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
        
        // 批量下架
        function batchDown() {
            var ids = getSelectedIds();
            if (ids.length == 0) {
                alert('请至少选择一个菜品');
                return;
            }
            if (confirm('确定要下架选中的 ' + ids.length + ' 个菜品吗？')) {
                $.ajax({
                    url: '${pageContext.request.contextPath}/dish/admin/batchUpdateStatus',
                    type: 'post',
                    data: {ids: ids, status: 0},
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
        
        // 切换状态
        function toggleStatus(id, status) {
            if (confirm('确定要更改状态吗？')) {
                $.ajax({
                    url: '${pageContext.request.contextPath}/dish/admin/updateStatus',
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