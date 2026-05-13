<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>桌位状态可视化 - 餐厅智能点餐管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcss.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { padding-top: 70px; }
        .restaurant-layout { 
            width: 100%; 
            height: 600px; 
            border: 2px solid #ccc; 
            position: relative; 
            background-color: #f9f9f9;
            margin-bottom: 30px;
        }
        .table-item { 
            width: 100px; 
            height: 100px; 
            border-radius: 10px; 
            position: absolute; 
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            color: white;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
        }
        .table-free { background-color: #5cb85c; }
        .table-occupied { background-color: #d9534f; }
        .table-reserved { background-color: #f0ad4e; }
        .table-item:hover { transform: scale(1.05); }
        .legend { margin-top: 20px; }
        .legend-item { display: inline-block; margin-right: 20px; }
        .legend-color { 
            display: inline-block; 
            width: 20px; 
            height: 20px; 
            border-radius: 3px; 
            margin-right: 5px; 
            vertical-align: middle;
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
            <div class="collapse navbar-collapse">
                <ul class="nav navbar-nav">
                    <li><a href="${pageContext.request.contextPath}/dish/list">菜品浏览</a></li>
                    <li class="active"><a href="${pageContext.request.contextPath}/table/visual">桌位状态</a></li>
                    <li><a href="${pageContext.request.contextPath}/dish/nutrition">营养分析</a></li>
                </ul>
                <ul class="nav navbar-nav navbar-right">
                    <c:choose>
                        <c:when test="${not empty sessionScope.user}">
                            <li><a href="${pageContext.request.contextPath}/user/profile">${sessionScope.user.username}</a></li>
                            <li><a href="${pageContext.request.contextPath}/user/logout">退出</a></li>
                        </c:when>
                        <c:otherwise>
                            <li><a href="${pageContext.request.contextPath}/user/login">登录</a></li>
                        </c:otherwise>
                    </c:choose>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">
        <h2 class="text-center">桌位状态可视化</h2>
        <p class="text-center text-muted">点击桌位可查看详情或预订</p>
        
        <!-- 餐厅布局图 -->
        <div class="restaurant-layout" id="restaurantLayout">
            <c:forEach items="${tables}" var="table" varStatus="status">
                <div class="table-item table-${table.status == 0 ? 'free' : table.status == 1 ? 'occupied' : 'reserved'}" 
                     style="left: ${(status.index % 5) * 150 + 50}px; top: ${(status.index / 5) * 150 + 50}px;"
                     onclick="showTableDetail(${table.tableId})">
                    <div>${table.tableNo}</div>
                    <div>容量：${table.capacity}人</div>
                    <div>${table.status == 0 ? '空闲' : table.status == 1 ? '占用' : '预订'}</div>
                </div>
            </c:forEach>
        </div>
        
        <!-- 图例 -->
        <div class="legend text-center">
            <div class="legend-item">
                <span class="legend-color table-free"></span> 空闲
            </div>
            <div class="legend-item">
                <span class="legend-color table-occupied"></span> 占用
            </div>
            <div class="legend-item">
                <span class="legend-color table-reserved"></span> 预订
            </div>
        </div>
        
        <!-- 桌位详情模态框 -->
        <div class="modal fade" id="tableModal" tabindex="-1" role="dialog">
            <div class="modal-dialog" role="document">
                <div class="modal-content">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                        <h4 class="modal-title" id="modalTableNo"></h4>
                    </div>
                    <div class="modal-body">
                        <p>容量：<span id="modalCapacity"></span>人</p>
                        <p>状态：<span id="modalStatus"></span></p>
                        <p>描述：<span id="modalDescription"></span></p>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-default" data-dismiss="modal">关闭</button>
                        <a href="#" class="btn btn-primary" id="modalOrderBtn">去点餐</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.bootcss.com/jquery/3.2.1/jquery.min.js"></script>
    <script src="https://cdn.bootcss.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
    <script>
        function showTableDetail(tableId) {
            $.ajax({
                url: '${pageContext.request.contextPath}/table/detail',
                type: 'get',
                data: {id: tableId},
                success: function(table) {
                    $('#modalTableNo').text(table.tableNo);
                    $('#modalCapacity').text(table.capacity);
                    $('#modalStatus').text(table.status == 0 ? '空闲' : table.status == 1 ? '占用' : '预订');
                    $('#modalDescription').text(table.description);
                    $('#modalOrderBtn').attr('href', '${pageContext.request.contextPath}/order/create?tableId=' + table.tableId);
                    $('#tableModal').modal('show');
                }
            });
        }
    </script>
</body>
</html>
