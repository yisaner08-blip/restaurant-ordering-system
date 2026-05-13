<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>点餐 - 餐厅智能点餐管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcss.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { padding-top: 70px; }
        .cart-item { margin-bottom: 10px; padding: 10px; border-bottom: 1px solid #eee; }
        .total-amount { font-size: 20px; color: #ff6b35; font-weight: bold; }
        .cart-container { 
            background: white; 
            border-radius: 8px; 
            padding: 20px; 
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            position: sticky;
            top: 90px;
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
        </div>
    </nav>

    <div class="container">
        <div class="row">
            <div class="col-md-8">
                <h3>选择菜品</h3>
                <p>当前桌位：${table.tableNo} (容量：${table.capacity}人)</p>
                
                <!-- 分类标签 -->
                <ul class="nav nav-tabs" style="margin-bottom: 20px;">
                    <li class="${empty currentCategory ? 'active' : ''}">
                        <a href="#" onclick="filterByCategory(0)">全部</a>
                    </li>
                    <c:forEach items="${categories}" var="category">
                        <li class="${currentCategory == category.categoryId ? 'active' : ''}">
                            <a href="#" onclick="filterByCategory(${category.categoryId})">${category.categoryName}</a>
                        </li>
                    </c:forEach>
                </ul>
                
                <!-- 菜品列表 -->
                <div class="row" id="dishList">
                    <c:forEach items="${dishes}" var="dish">
                        <div class="col-md-6 dish-item" data-category="${dish.categoryId}">
                            <div class="panel panel-default">
                                <div class="panel-body">
                                    <div class="row">
                                        <div class="col-md-4">
                                            <img src="${dish.image != null ? dish.image : 'https://via.placeholder.com/100x100'}" 
                                                 alt="${dish.dishName}" style="width: 100%;">
                                        </div>
                                        <div class="col-md-8">
                                            <h4>${dish.dishName}</h4>
                                            <p>${dish.description}</p>
                                            <p>热量：${dish.calories} kcal</p>
                                            <p><strong>￥${dish.price}</strong></p>
                                            <div class="input-group" style="width: 120px;">
                                                <span class="input-group-btn">
                                                    <button class="btn btn-default" type="button" onclick="decrease(${dish.dishId})">-</button>
                                                </span>
                                                <input type="number" class="form-control" id="quantity_${dish.dishId}" 
                                                       value="0" min="0" style="text-align: center;">
                                                <span class="input-group-btn">
                                                    <button class="btn btn-default" type="button" onclick="increase(${dish.dishId})">+</button>
                                                </span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="panel panel-primary">
                    <div class="panel-heading">我的购物车</div>
                    <div class="panel-body">
                        <div id="cartItems"></div>
                        <hr>
                        <div class="total-amount">总计：￥<span id="totalAmount">0.00</span></div>
                        <button class="btn btn-primary btn-block" style="margin-top: 20px;" onclick="submitOrder()">提交订单</button>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.bootcss.com/jquery/3.2.1/jquery.min.js"></script>
    <script src="https://cdn.bootcss.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
    <script>
        var cart = {}; // 购物车数据
        var dishPrices = {}; // 菜品价格
        var dishNames = {}; // 菜品名称
        
        // 初始化菜品价格
        <c:forEach items="${dishes}" var="dish">
            dishPrices[${dish.dishId}] = ${dish.price};
            dishNames[${dish.dishId}] = '${dish.dishName}';
        </c:forEach>
        
        function increase(dishId) {
            var input = $('#quantity_' + dishId);
            var current = parseInt(input.val());
            input.val(current + 1);
            updateCart(dishId, current + 1);
        }
        
        function decrease(dishId) {
            var input = $('#quantity_' + dishId);
            var current = parseInt(input.val());
            if (current > 0) {
                input.val(current - 1);
                updateCart(dishId, current - 1);
            }
        }
        
        function updateCart(dishId, quantity) {
            if (quantity > 0) {
                cart[dishId] = quantity;
            } else {
                delete cart[dishId];
            }
            renderCart();
        }
        
        function renderCart() {
            var html = '';
            var total = 0;
            
            for (var dishId in cart) {
                var quantity = cart[dishId];
                var price = dishPrices[dishId];
                var subtotal = price * quantity;
                total += subtotal;
                
                html += '<div class="cart-item">' +
                        '<span>' + dishNames[dishId] + '</span>' +
                        '<span class="pull-right">' + quantity + '份 × ￥' + price + ' = ￥' + subtotal.toFixed(2) + '</span>' +
                        '</div>';
            }
            
            if (html === '') {
                html = '<p class="text-muted">购物车是空的</p>';
            }
            
            $('#cartItems').html(html);
            $('#totalAmount').text(total.toFixed(2));
        }
        
        function filterByCategory(categoryId) {
            if (categoryId == 0) {
                $('.dish-item').show();
            } else {
                $('.dish-item').hide();
                $('.dish-item[data-category="' + categoryId + '"]').show();
            }
        }
        
        function submitOrder() {
            if (Object.keys(cart).length === 0) {
                alert('请先选择菜品');
                return;
            }
            
            var dishIds = [];
            var quantities = [];
            
            for (var dishId in cart) {
                dishIds.push(dishId);
                quantities.push(cart[dishId]);
            }
            
            // 提交表单
            var form = $('<form method="post" action="${pageContext.request.contextPath}/order/create"></form>');
            form.append('<input type="hidden" name="tableId" value="${table.tableId}">');
            
            for (var i = 0; i < dishIds.length; i++) {
                form.append('<input type="hidden" name="dishIds" value="' + dishIds[i] + '">');
                form.append('<input type="hidden" name="quantities" value="' + quantities[i] + '">');
            }
            
            $('body').append(form);
            form.submit();
        }
        
        // 初始化
        $(document).ready(function() {
            renderCart();
        });
    </script>
</body>
</html>
