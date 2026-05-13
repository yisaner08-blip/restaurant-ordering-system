<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>我的积分 - 餐厅智能点餐管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcss.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { padding-top: 70px; }
        .points-card { 
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            border-radius: 10px;
            margin-bottom: 30px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .points-number { font-size: 48px; font-weight: bold; }
        .level-badge { 
            background: rgba(255,255,255,0.2);
            padding: 5px 15px;
            border-radius: 20px;
            display: inline-block;
            margin-top: 10px;
        }
        .table { box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
        .progress { margin-top: 10px; }
        
        /* 签到样式 */
        .signin-section { margin-bottom: 30px; }
        .signin-card {
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .calendar {
            display: grid;
            grid-template-columns: repeat(7, 1fr);
            gap: 5px;
            margin-top: 15px;
        }
        .calendar-header {
            text-align: center;
            font-weight: bold;
            padding: 5px;
            background: #f8f9fa;
            border-radius: 5px;
        }
        .calendar-day {
            text-align: center;
            padding: 10px 5px;
            border-radius: 5px;
            background: #f8f9fa;
            font-size: 12px;
        }
        .calendar-day.signed {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .calendar-day.today {
            border: 2px solid #ff6b6b;
        }
        .btn-signin {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 10px 30px;
            border-radius: 25px;
            font-size: 16px;
            transition: all 0.3s;
        }
        .btn-signin:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
            color: white;
        }
        .btn-signin:disabled {
            background: #ccc;
            cursor: not-allowed;
            transform: none;
        }
        .continuous-days {
            font-size: 24px;
            color: #ff6b6b;
            font-weight: bold;
        }
        
        /* 游戏化入口 */
        .game-section {
            display: flex;
            gap: 15px;
            margin-bottom: 20px;
        }
        .game-card {
            flex: 1;
            background: white;
            border-radius: 10px;
            padding: 20px;
            text-align: center;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            cursor: pointer;
            transition: all 0.3s;
        }
        .game-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        .game-icon {
            font-size: 48px;
            margin-bottom: 10px;
        }
        .game-title {
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 5px;
        }
        .game-desc {
            color: #666;
            font-size: 12px;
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
                <ul class="nav navbar-nav navbar-right">
                    <li><a href="${pageContext.request.contextPath}/user/profile">${sessionScope.user.username}</a></li>
                    <li><a href="${pageContext.request.contextPath}/order/my">我的订单</a></li>
                    <li class="active"><a href="${pageContext.request.contextPath}/points/my">我的积分</a></li>
                    <li><a href="${pageContext.request.contextPath}/user/logout">退出</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">
        <c:if test="${not empty msg}">
            <div class="alert alert-success alert-dismissible">
                ${msg}
                <button type="button" class="close" data-dismiss="alert">&times;</button>
            </div>
        </c:if>
        
        <c:if test="${not empty error}">
            <div class="alert alert-danger alert-dismissible">
                ${error}
                <button type="button" class="close" data-dismiss="alert">&times;</button>
            </div>
        </c:if>
        
        <!-- 积分总览 -->
        <div class="points-card">
            <div class="row">
                <div class="col-md-6">
                    <h3>当前积分</h3>
                    <div class="points-number">${totalPoints}</div>
                    <div class="level-badge">
                        <c:choose>
                            <c:when test="${level == 1}">普通会员</c:when>
                            <c:when test="${level == 2}">银卡会员</c:when>
                            <c:when test="${level == 3}">金卡会员</c:when>
                            <c:otherwise>普通会员</c:otherwise>
                        </c:choose>
                    </div>
                </div>
                <div class="col-md-6 text-right">
                    <h3>积分规则</h3>
                    <p>每消费1元 = 1积分</p>
                    <c:if test="${level < 3}">
                        <c:choose>
                            <c:when test="${level == 1}">
                                <p>距离银卡会员还差 ${1000 - totalPoints} 积分</p>
                                <div class="progress">
                                    <div class="progress-bar" role="progressbar" style="width: ${totalPoints / 10}%;">
                                        ${totalPoints / 10}%
                                    </div>
                                </div>
                            </c:when>
                            <c:when test="${level == 2}">
                                <p>距离金卡会员还差 ${5000 - totalPoints} 积分</p>
                                <div class="progress">
                                    <div class="progress-bar" role="progressbar" style="width: ${(totalPoints - 1000) / 40}%;">
                                        ${(totalPoints - 1000) / 40}%
                                    </div>
                                </div>
                            </c:when>
                        </c:choose>
                    </c:if>
                    <c:if test="${level == 3}">
                        <p>恭喜您成为金卡会员！享受最高优惠！</p>
                    </c:if>
                </div>
            </div>
        </div>
        
        <!-- 游戏化入口 -->
        <div class="game-section">
            <a href="${pageContext.request.contextPath}/lottery/index" class="game-card">
                <div class="game-icon">🎰</div>
                <div class="game-title">积分抽奖</div>
                <div class="game-desc">消耗10积分抽取豪礼</div>
            </a>
            <div class="game-card" onclick="showSignInModal()">
                <div class="game-icon">📅</div>
                <div class="game-title">每日签到</div>
                <div class="game-desc">连续签到领取额外奖励</div>
            </div>
        </div>
        
        <!-- 签到日历 -->
        <div class="signin-section">
            <div class="signin-card">
                <div class="row">
                    <div class="col-md-4">
                        <h4>每日签到</h4>
                        <p class="text-muted">连续签到7天可获周末双倍奖励</p>
                        <button class="btn btn-signin" id="signInBtn" onclick="doSignIn()">
                            立即签到
                        </button>
                    </div>
                    <div class="col-md-4 text-center">
                        <p>连续签到</p>
                        <div class="continuous-days" id="continuousDays">0</div>
                        <p>天</p>
                    </div>
                    <div class="col-md-4">
                        <h5 class="text-center">本月签到日历</h5>
                        <div class="calendar" id="calendar">
                            <div class="calendar-header">日</div>
                            <div class="calendar-header">一</div>
                            <div class="calendar-header">二</div>
                            <div class="calendar-header">三</div>
                            <div class="calendar-header">四</div>
                            <div class="calendar-header">五</div>
                            <div class="calendar-header">六</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 等级特权 -->
        <div class="panel panel-info">
            <div class="panel-heading">会员等级特权</div>
            <div class="panel-body">
                <div class="row">
                    <div class="col-md-4">
                        <div class="panel panel-default">
                            <div class="panel-body text-center">
                                <h4>普通会员</h4>
                                <p class="text-muted">0-999积分</p>
                                <p>基础积分倍率</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="panel panel-default">
                            <div class="panel-body text-center">
                                <h4>银卡会员</h4>
                                <p class="text-muted">1000-4999积分</p>
                                <p>享95折优惠</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="panel panel-default">
                            <div class="panel-body text-center">
                                <h4>金卡会员</h4>
                                <p class="text-muted">5000+积分</p>
                                <p>享9折优惠 + 专属服务</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 积分记录 -->
        <div class="panel panel-primary">
            <div class="panel-heading">积分明细</div>
            <div class="panel-body">
                <c:choose>
                    <c:when test="${not empty pointsList}">
                        <table class="table table-striped">
                            <thead>
                                <tr>
                                    <th>记录时间</th>
                                    <th>变动类型</th>
                                    <th>积分变动</th>
                                    <th>备注</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${pointsList}" var="record">
                                    <tr>
                                        <td>${record.recordTime}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${record.changeType == 1}">
                                                    <span class="label label-success">消费获得</span>
                                                </c:when>
                                                <c:when test="${record.changeType == 2}">
                                                    <span class="label label-info">签到获得</span>
                                                </c:when>
                                                <c:when test="${record.changeType == 3}">
                                                    <span class="label label-warning">积分抵扣</span>
                                                </c:when>
                                                <c:when test="${record.changeType == 4}">
                                                    <span class="label label-primary">积分兑换</span>
                                                </c:when>
                                                <c:when test="${record.changeType == 5}">
                                                    <span class="label label-default">抽奖消耗</span>
                                                </c:when>
                                                <c:when test="${record.changeType == 6}">
                                                    <span class="label label-danger">抽奖中奖</span>
                                                </c:when>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${record.pointsChange > 0}">
                                                    <span style="color: #5cb85c; font-weight: bold;">+${record.pointsChange}</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span style="color: #d9534f; font-weight: bold;">${record.pointsChange}</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>${record.remark}</td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:when>
                    <c:otherwise>
                        <div class="alert alert-info">暂无积分记录，快去消费赚积分吧！</div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
    
    <!-- 签到结果弹窗 -->
    <div class="modal fade" id="signInModal" tabindex="-1" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title">签到结果</h4>
                </div>
                <div class="modal-body text-center">
                    <div id="signInResult" style="font-size: 48px; margin-bottom: 20px;">🎉</div>
                    <h3 id="signInMessage">签到成功！</h3>
                    <p id="continuousInfo">连续签到1天</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-primary" data-dismiss="modal">确定</button>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.bootcss.com/jquery/3.2.1/jquery.min.js"></script>
    <script src="https://cdn.bootcss.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
    <script>
        $(function() {
            checkSignInStatus();
            loadCalendar();
        });
        
        function checkSignInStatus() {
            $.ajax({
                url: '${pageContext.request.contextPath}/signin/check',
                type: 'get',
                success: function(data) {
                    if (data.signedIn) {
                        $('#signInBtn').prop('disabled', true).text('今日已签到 ✓');
                    }
                    $('#continuousDays').text(data.continuousDays);
                }
            });
        }
        
        function doSignIn() {
            $.ajax({
                url: '${pageContext.request.contextPath}/signin/do',
                type: 'post',
                success: function(data) {
                    if (data.success) {
                        $('#signInResult').text('🎉');
                        $('#signInMessage').text(data.message);
                        $('#continuousInfo').text('连续签到' + data.continuousDays + '天');
                        $('#signInBtn').prop('disabled', true).text('今日已签到 ✓');
                        loadCalendar();
                    } else {
                        $('#signInResult').text('⏰');
                        $('#signInMessage').text(data.message);
                        $('#continuousInfo').text('');
                    }
                    $('#signInModal').modal('show');
                }
            });
        }
        
        function showSignInModal() {
            $('#signInModal').modal('show');
        }
        
        function loadCalendar() {
            // 获取当月第一天是星期几
            var now = new Date();
            var year = now.getFullYear();
            var month = now.getMonth();
            var firstDay = new Date(year, month, 1).getDay();
            var daysInMonth = new Date(year, month + 1, 0).getDate();
            
            var calendar = $('#calendar');
            // 清空日历内容，保留表头
            calendar.find('.calendar-day').remove();
            
            // 添加空白占位
            for (var i = 0; i < firstDay; i++) {
                calendar.append('<div class="calendar-day"></div>');
            }
            
            // 获取签到记录
            $.ajax({
                url: '${pageContext.request.contextPath}/signin/check',
                type: 'get',
                success: function(data) {
                    // 简单显示今天
                    var today = now.getDate();
                    for (var d = 1; d <= daysInMonth; d++) {
                        var dayClass = 'calendar-day';
                        if (d === today) {
                            dayClass += ' today signed';
                        }
                        calendar.append('<div class="' + dayClass + '">' + d + '</div>');
                    }
                }
            });
        }
    </script>
</body>
</html>
