package com.restaurant.service.impl;

import com.restaurant.dao.PointsMapper;
import com.restaurant.entity.Points;
import com.restaurant.service.PointsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.text.SimpleDateFormat;
import java.util.*;

/**
 * 积分Service实现类
 */
@Service
@Transactional
public class PointsServiceImpl implements PointsService {
    
    @Autowired
    private PointsMapper pointsMapper;
    
    @Override
    public int addPointsRecord(Points points) {
        return pointsMapper.insert(points);
    }
    
    @Override
    public int deletePointsRecord(Integer recordId) {
        return pointsMapper.deleteById(recordId);
    }
    
    @Override
    public int updatePointsRecord(Points points) {
        return pointsMapper.update(points);
    }
    
    @Override
    public Points getPointsRecordById(Integer recordId) {
        return pointsMapper.selectById(recordId);
    }
    
    @Override
    public List<Points> getPointsByUserId(Integer userId) {
        return pointsMapper.selectByUserId(userId);
    }
    
    @Override
    public Integer getTotalPoints(Integer userId) {
        Integer total = pointsMapper.selectTotalPointsByUserId(userId);
        return total == null ? 0 : total;
    }
    
    @Override
    public List<Points> getPointsByType(Integer userId, Integer changeType) {
        return pointsMapper.selectByChangeType(userId, changeType);
    }
    
    @Override
    public int calculateLevel(Integer points) {
        if (points == null) {
            return 1;
        }
        if (points >= 5000) {
            return 3; // 金卡会员
        } else if (points >= 1000) {
            return 2; // 银卡会员
        } else {
            return 1; // 普通会员
        }
    }
    
    @Override
    public int addPointsForOrder(Integer userId, java.math.BigDecimal amount) {
        try {
            int pointsEarned = amount.intValue();
            Points points = new Points();
            points.setUserId(userId);
            points.setPointsChange(pointsEarned);
            points.setChangeType(1);
            points.setRecordTime(new Date());
            points.setRemark("订单消费获得积分");
            return pointsMapper.insert(points);
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }
    
    @Override
    public String signIn(Integer userId) {
        try {
            // 检查今日是否已签到
            if (hasSignedInToday(userId)) {
                return "今日已签到，明天再来吧！";
            }
            
            // 获取连续签到天数
            int continuousDays = getContinuousSignInDays(userId);
            
            // 计算签到奖励（连续签到奖励递增）
            int basePoints = 5;  // 基础签到积分
            int bonusPoints = 0;
            String bonusInfo = "";
            
            // 连续签到7天额外奖励
            if (continuousDays > 0 && (continuousDays + 1) % 7 == 0) {
                bonusPoints = 20;
                bonusInfo = " + 周末双倍奖励20积分！";
            } else if (continuousDays > 0) {
                // 每天递增1积分，最高加5分
                bonusPoints = Math.min(continuousDays, 5);
            }
            
            int totalPoints = basePoints + bonusPoints;
            
            // 创建签到积分记录
            Points points = new Points();
            points.setUserId(userId);
            points.setPointsChange(totalPoints);
            points.setChangeType(2); // 2=签到获得
            points.setRecordTime(new Date());
            points.setRemark("每日签到+" + totalPoints + "积分（连续" + (continuousDays + 1) + "天）" + bonusInfo);
            
            pointsMapper.insert(points);
            
            int newDays = continuousDays + 1;
            if (newDays >= 7 && newDays % 7 == 0) {
                return "恭喜获得周末双倍奖励！共获得" + totalPoints + "积分！连续签到" + newDays + "天！";
            }
            return "签到成功！获得" + totalPoints + "积分！连续签到" + newDays + "天！";
        } catch (Exception e) {
            e.printStackTrace();
            return "签到失败，请稍后重试！";
        }
    }
    
    @Override
    public int getContinuousSignInDays(Integer userId) {
        try {
            List<Points> signInRecords = pointsMapper.selectRecentSignIns(userId, 30);
            if (signInRecords == null || signInRecords.isEmpty()) {
                return 0;
            }
            
            // 按日期分组并排序
            Set<String> signInDates = new TreeSet<>();
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            for (Points p : signInRecords) {
                signInDates.add(sdf.format(p.getRecordTime()));
            }
            
            // 检查从昨天开始往前连续签到天数
            Calendar cal = Calendar.getInstance();
            cal.add(Calendar.DAY_OF_YEAR, -1); // 从昨天开始
            int continuousDays = 0;
            
            for (int i = 0; i < 30; i++) {
                String dateStr = sdf.format(cal.getTime());
                if (signInDates.contains(dateStr)) {
                    continuousDays++;
                    cal.add(Calendar.DAY_OF_YEAR, -1);
                } else {
                    break;
                }
            }
            
            return continuousDays;
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }
    
    @Override
    public boolean hasSignedInToday(Integer userId) {
        try {
            Points todaySignIn = pointsMapper.selectTodaySignIn(userId, new Date());
            return todaySignIn != null;
        } catch (Exception e) {
            return false;
        }
    }
    
    @Override
    public List<Date> getSignInDates(Integer userId) {
        try {
            List<Points> signInRecords = pointsMapper.selectRecentSignIns(userId, 35);
            List<Date> dates = new ArrayList<>();
            if (signInRecords != null) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                Set<String> uniqueDates = new TreeSet<>();
                for (Points p : signInRecords) {
                    uniqueDates.add(sdf.format(p.getRecordTime()));
                }
                for (String dateStr : uniqueDates) {
                    dates.add(sdf.parse(dateStr));
                }
            }
            return dates;
        } catch (Exception e) {
            return new ArrayList<>();
        }
    }
    
    @Override
    public Map<String, Object> lottery(Integer userId, int costPoints) {
        Map<String, Object> result = new HashMap<>();
        try {
            // 检查积分是否足够
            Integer totalPoints = getTotalPoints(userId);
            if (totalPoints == null || totalPoints < costPoints) {
                result.put("success", false);
                result.put("message", "积分不足！需要" + costPoints + "积分，您只有" + totalPoints + "积分");
                return result;
            }
            
            // 消耗积分
            Points consumePoints = new Points();
            consumePoints.setUserId(userId);
            consumePoints.setPointsChange(-costPoints);
            consumePoints.setChangeType(5); // 5=抽奖消耗
            consumePoints.setRecordTime(new Date());
            consumePoints.setRemark("参与积分抽奖消耗");
            pointsMapper.insert(consumePoints);
            
            // 抽奖概率配置
            Random random = new Random();
            int rand = random.nextInt(100);
            
            // 奖品配置：谢谢参与(50%)、5积分(25%)、10积分(15%)、20积分(8%)、50积分(2%)
            int winPoints = 0;
            String prizeName = "";
            
            if (rand < 50) {
                prizeName = "谢谢参与";
                winPoints = 0;
            } else if (rand < 75) {
                prizeName = "幸运奖";
                winPoints = 5;
            } else if (rand < 90) {
                prizeName = "四等奖";
                winPoints = 10;
            } else if (rand < 98) {
                prizeName = "三等奖";
                winPoints = 20;
            } else {
                prizeName = "一等奖！";
                winPoints = 50;
            }
            
            // 发放奖品积分
            if (winPoints > 0) {
                Points winPointsRecord = new Points();
                winPointsRecord.setUserId(userId);
                winPointsRecord.setPointsChange(winPoints);
                winPointsRecord.setChangeType(6); // 6=抽奖中奖
                winPointsRecord.setRecordTime(new Date());
                winPointsRecord.setRemark("积分抽奖获得" + prizeName);
                pointsMapper.insert(winPointsRecord);
            }
            
            result.put("success", true);
            result.put("prizeName", prizeName);
            result.put("winPoints", winPoints);
            result.put("message", "恭喜获得" + prizeName + "！" + (winPoints > 0 ? "奖励" + winPoints + "积分！" : "再接再厉！"));
            
            return result;
        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "抽奖失败，请稍后重试！");
            return result;
        }
    }
}
