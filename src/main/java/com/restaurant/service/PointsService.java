package com.restaurant.service;

import com.restaurant.entity.Points;
import java.util.List;

/**
 * 积分Service接口
 */
public interface PointsService {
    
    /**
     * 添加积分记录
     */
    int addPointsRecord(Points points);
    
    /**
     * 删除积分记录
     */
    int deletePointsRecord(Integer recordId);
    
    /**
     * 更新积分记录
     */
    int updatePointsRecord(Points points);
    
    /**
     * 根据ID查询积分记录
     */
    Points getPointsRecordById(Integer recordId);
    
    /**
     * 根据用户ID查询积分记录
     */
    List<Points> getPointsByUserId(Integer userId);
    
    /**
     * 获取用户总积分
     */
    Integer getTotalPoints(Integer userId);
    
    /**
     * 根据变动类型查询积分记录
     */
    List<Points> getPointsByType(Integer userId, Integer changeType);
    
    /**
     * 根据积分计算等级
     * 等级1（普通会员）：0-999积分
     * 等级2（银卡会员）：1000-4999积分
     * 等级3（金卡会员）：5000积分以上
     */
    int calculateLevel(Integer points);
    
    /**
     * 订单支付后增加积分（按订单金额比例）
     * 每消费1元获得1积分
     */
    int addPointsForOrder(Integer userId, java.math.BigDecimal amount);
    
    /**
     * 用户签到
     * @param userId 用户ID
     * @return 签到结果信息
     */
    String signIn(Integer userId);
    
    /**
     * 获取用户连续签到天数
     * @param userId 用户ID
     * @return 连续签到天数
     */
    int getContinuousSignInDays(Integer userId);
    
    /**
     * 检查用户今日是否已签到
     * @param userId 用户ID
     * @return true=已签到，false=未签到
     */
    boolean hasSignedInToday(Integer userId);
    
    /**
     * 获取用户本月签到记录
     * @param userId 用户ID
     * @return 签到日期列表
     */
    java.util.List<java.util.Date> getSignInDates(Integer userId);
    
    /**
     * 积分抽奖
     * @param userId 用户ID
     * @param costPoints 消耗积分
     * @return 抽奖结果
     */
    java.util.Map<String, Object> lottery(Integer userId, int costPoints);
}
