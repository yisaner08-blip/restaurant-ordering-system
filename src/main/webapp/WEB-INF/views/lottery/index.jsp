<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>积分抽奖 - 餐厅智能点餐管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcss.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { padding-top: 70px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }
        .lottery-container { max-width: 500px; margin: 0 auto; }
        .lottery-card {
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            margin-bottom: 30px;
        }
        .lottery-wheel {
            width: 280px;
            height: 280px;
            margin: 20px auto;
            border-radius: 50%;
            background: conic-gradient(
                #ff6b6b 0deg 36deg,
                #4ecdc4 36deg 72deg,
                #45b7d1 72deg 108deg,
                #96ceb4 108deg 144deg,
                #ffeaa7 144deg 180deg,
                #dfe6e9 180deg 216deg,
                #fd79a8 216deg 252deg,
                #a29bfe 252deg 288deg,
                #00b894 288deg 324deg,
                #fdcb6e 324deg 360deg
            );
            position: relative;
            box-shadow: 0 0 30px rgba(0,0,0,0.2);
            transition: transform 3s ease-out;
        }
        .lottery-wheel.spinning {
            transform: rotate(1800deg);
        }
        .lottery-wheel::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 60px;
            height: 60px;
            background: white;
            border-radius: 50%;
            box-shadow: 0 2px 10px rgba(0,0,0,0.2);
        }
        .lottery-wheel::after {
            content: '抽奖';
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            font-size: 16px;
            font-weight: bold;
            color: #333;
        }
        .pointer {
            position: absolute;
            top: -15px;
            left: 50%;
            transform: translateX(-50%);
            width: 0;
            height: 0;
            border-left: 15px solid transparent;
            border-right: 15px solid transparent;
            border-top: 30px solid #fff;
            z-index: 10;
        }
        .prize-list {
            margin-top: 30px;
        }
        .prize-item {
            display: flex;
            justify-content: space-between;
            padding: 10px;
            border-bottom: 1px solid #eee;
        }
        .prize-item:nth-child(odd) {
            background: #f8f9fa;
        }
        .points-display {
            font-size: 36px;
            font-weight: bold;
            color: #ff6b6b;
        }
        .btn-lottery {
            width: 100%;
            padding: 15px;
            font-size: 18px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            border-radius: 30px;
            color: white;
            transition: all 0.3s;
        }
        .btn-lottery:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
        }
        .btn-lottery:disabled {
            background: #ccc;
            cursor: not-allowed;
        }
        .result-modal .modal-content {
            border-radius: 20px;
            text-align: center;
            padding: 30px;
        }
        .result-prize {
            font-size: 48px;
            margin: 20px 0;
            animation: bounce 0.5s ease;
        }
        @keyframes bounce {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.2); }
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-inverse navbar-fixed-top">
        <div class="container">
            <div class="navbar-header">
                <a class="navbar-brand" href="${pageContext.request.contextPath}/index">餐厅点餐系统</a>
            </div>
            <div class="collapse navbar-collapse">
                <ul class="nav navbar-nav">
                    <li><a href="${pageContext.request.contextPath}/points/my">我的积分</a></li>
                    <li class="active"><a href="${pageContext.request.contextPath}/lottery/index">积分抽奖</a></li>
                </ul>
                <ul class="nav navbar-nav navbar-right">
                    <li><a href="${pageContext.request.contextPath}/user/profile">${sessionScope.user.username}</a></li>
                    <li><a href="${pageContext.request.contextPath}/user/logout">退出</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container lottery-container">
        <div class="lottery-card">
            <h2 class="text-center">积分抽奖</h2>
            
            <div class="text-center">
                <p>当前积分</p>
                <div class="points-display" id="totalPoints">加载中...</div>
            </div>
            
            <div style="position: relative;">
                <div class="pointer"></div>
                <div class="lottery-wheel" id="lotteryWheel"></div>
            </div>
            
            <div class="text-center" style="margin-top: 20px;">
                <p>每次抽奖消耗 <strong>10</strong> 积分</p>
                <button class="btn btn-lottery" id="lotteryBtn" onclick="doLottery()">
                    开始抽奖
                </button>
            </div>
            
            <div class="prize-list">
                <h4>奖品设置</h4>
                <div class="prize-item">
                    <span>一等奖</span>
                    <span class="label label-danger">50积分</span>
                </div>
                <div class="prize-item">
                    <span>三等奖</span>
                    <span class="label label-warning">20积分</span>
                </div>
                <div class="prize-item">
                    <span>四等奖</span>
                    <span class="label label-info">10积分</span>
                </div>
                <div class="prize-item">
                    <span>幸运奖</span>
                    <span class="label label-success">5积分</span>
                </div>
                <div class="prize-item">
                    <span>谢谢参与</span>
                    <span class="label label-default">0积分</span>
                </div>
            </div>
        </div>
    </div>

    <!-- 结果弹窗 -->
    <div class="modal fade result-modal" id="resultModal" tabindex="-1" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title">抽奖结果</h4>
                </div>
                <div class="modal-body">
                    <div class="result-prize" id="prizeEmoji">🎉</div>
                    <h3 id="prizeName">恭喜获得一等奖！</h3>
                    <p id="prizePoints">奖励50积分！</p>
                    <p class="text-muted">剩余积分：<span id="remainingPoints">0</span></p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-primary" data-dismiss="modal">再来一次</button>
                    <a href="${pageContext.request.contextPath}/points/my" class="btn btn-default">查看积分</a>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.bootcss.com/jquery/3.2.1/jquery.min.js"></script>
    <script src="https://cdn.bootcss.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
    <script>
        var isSpinning = false;
        
        $(function() {
            loadPoints();
        });
        
        function loadPoints() {
            $.ajax({
                url: '${pageContext.request.contextPath}/lottery/cost',
                type: 'get',
                success: function(data) {
                    $('#totalPoints').text(data.totalPoints);
                    if (!data.canLottery) {
                        $('#lotteryBtn').prop('disabled', true).text('积分不足');
                    }
                }
            });
        }
        
        function doLottery() {
            if (isSpinning) return;
            
            isSpinning = true;
            $('#lotteryBtn').prop('disabled', true).text('抽奖中...');
            
            // 转盘动画
            $('#lotteryWheel').addClass('spinning');
            
            $.ajax({
                url: '${pageContext.request.contextPath}/lottery/draw',
                type: 'post',
                success: function(data) {
                    setTimeout(function() {
                        $('#lotteryWheel').removeClass('spinning');
                        showResult(data);
                        isSpinning = false;
                        loadPoints();
                    }, 3000);
                },
                error: function() {
                    alert('抽奖失败，请稍后重试！');
                    $('#lotteryWheel').removeClass('spinning');
                    isSpinning = false;
                    loadPoints();
                }
            });
        }
        
        function showResult(data) {
            if (data.success) {
                var emoji = '😊';
                if (data.prizeName === '一等奖！') emoji = '🏆';
                else if (data.prizeName === '三等奖') emoji = '🎁';
                else if (data.prizeName === '四等奖') emoji = '🎊';
                else if (data.prizeName === '幸运奖') emoji = '✨';
                else emoji = '😢';
                
                $('#prizeEmoji').text(emoji);
                $('#prizeName').text(data.prizeName);
                $('#prizePoints').text(data.winPoints > 0 ? '奖励' + data.winPoints + '积分！' : '再接再厉！');
                $('#remainingPoints').text(data.totalPoints);
            } else {
                alert(data.message);
            }
            $('#resultModal').modal('show');
        }
    </script>
</body>
</html>
