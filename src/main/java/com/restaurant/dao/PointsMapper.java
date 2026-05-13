package com.restaurant.dao;

import com.restaurant.entity.Points;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 会员积分记录Mapper接口
 */
public interface PointsMapper {
    /**
     * 添加积分记录
     */
    int insert(Points points);

    /**
     * 删除积分记录
     */
    int deleteById(Integer recordId);

    /**
     * 更新积分记录
     */
    int update(Points points);

    /**
     * 根据ID查询积分记录
     */
    Points selectById(Integer recordId);

    /**
     * 根据用户ID查询积分记录
     */
    List<Points> selectByUserId(Integer userId);

    /**
     * 查询用户总积分
     */
    Integer selectTotalPointsByUserId(Integer userId);

    /**
     * 根据记录类型查询积分记录
     */
    List<Points> selectByChangeType(@Param("userId") Integer userId, @Param("changeType") Integer changeType);

    /**
     * 查询用户今日签到记录
     */
    Points selectTodaySignIn(@Param("userId") Integer userId, @Param("signDate") java.util.Date signDate);

    /**
     * 查询用户近N天的签到记录
     */
    List<Points> selectRecentSignIns(@Param("userId") Integer userId, @Param("days") Integer days);
}
