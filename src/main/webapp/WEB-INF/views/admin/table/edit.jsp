<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>编辑餐桌 - 餐厅智能点餐管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcss.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { padding-top: 70px; }
        .panel { animation: fadeIn 0.6s ease; }
        .form-control { transition: all 0.3s ease; }
        .btn-primary { transition: all 0.3s ease; }
        .btn-primary:hover { transform: translateY(-2px); }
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
        <div class="row">
            <div class="col-md-8 col-md-offset-2">
                <div class="panel panel-primary">
                    <div class="panel-heading">编辑餐桌</div>
                    <div class="panel-body">
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger">${error}</div>
                        </c:if>
                        <form action="${pageContext.request.contextPath}/table/admin/edit" method="post">
                            <input type="hidden" name="id" value="${table.tableId}">
                            <div class="form-group">
                                <label for="tableNo">桌号</label>
                                <input type="text" class="form-control" id="tableNo" name="tableNo" value="${table.tableNo}" required>
                            </div>
                            <div class="form-group">
                                <label for="capacity">容量（人）</label>
                                <input type="number" class="form-control" id="capacity" name="capacity" value="${table.capacity}" min="1" max="20" required>
                            </div>
                            <div class="form-group">
                                <label for="description">描述</label>
                                <textarea class="form-control" id="description" name="description" rows="3">${table.description}</textarea>
                            </div>
                            <div class="form-group">
                                <label for="status">状态</label>
                                <select class="form-control" id="status" name="status">
                                    <option value="0" ${table.status == 0 ? 'selected' : ''}>空闲</option>
                                    <option value="1" ${table.status == 1 ? 'selected' : ''}>占用</option>
                                    <option value="2" ${table.status == 2 ? 'selected' : ''}>预订</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-primary">更新</button>
                            <a href="${pageContext.request.contextPath}/table/admin/list" class="btn btn-default">返回</a>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.bootcss.com/jquery/3.2.1/jquery.min.js"></script>
    <script src="https://cdn.bootcss.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
</body>
</html>