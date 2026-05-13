package com.restaurant.dao;

import com.restaurant.entity.Order;
import org.apache.ibatis.annotations.Param;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import java.util.Map;

/**
 * 订单Mapper接口
 */
public interface OrderMapper {
    /**
     * 添加订单
     */
    int insert(Order order);

    /**
     * 删除订单
     */
    int deleteById(Integer orderId);

    /**
     * 更新订单
     */
    int update(Order order);

    /**
     * 根据ID查询订单
     */
    Order selectById(Integer orderId);

    /**
     * 查询所有订单
     */
    List<Order> selectAll();

    /**
     * 根据用户ID查询订单
     */
    List<Order> selectByUserId(Integer userId);

    /**
     * 根据餐桌ID查询订单
     */
    List<Order> selectByTableId(Integer tableId);

    /**
     * 根据状态查询订单
     */
    List<Order> selectByStatus(Integer orderStatus);

    /**
     * 更新订单状态
     */
    int updateStatus(@Param("orderId") Integer orderId, @Param("orderStatus") Integer orderStatus);
    
    /**
     * 根据日期范围查询订单
     */
    List<Order> selectByDateRange(@Param("startTime") Date startTime, @Param("endTime") Date endTime);
    
    /**
     * 获取指定日期的营收总额
     */
    BigDecimal selectDailyRevenue(@Param("date") Date date);
    
    /**
     * 根据条件分页查询订单
     */
    List<Order> selectByPage(Map<String, Object> params);
    
    /**
     * 根据条件查询订单总数
     */
    int selectCountByCondition(Map<String, Object> params);
    
    /**
     * 批量删除订单
     */
    int batchDelete(@Param("orderIds") Integer[] orderIds);
    
    /**
     * 批量更新订单状态
     */
    int batchUpdateStatus(@Param("orderIds") Integer[] orderIds, @Param("orderStatus") Integer orderStatus);
}
