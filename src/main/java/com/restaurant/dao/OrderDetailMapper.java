package com.restaurant.dao;

import com.restaurant.entity.OrderDetail;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 订单详情Mapper接口
 */
public interface OrderDetailMapper {
    /**
     * 添加订单详情
     */
    int insert(OrderDetail orderDetail);

    /**
     * 删除订单详情
     */
    int deleteById(Integer detailId);

    /**
     * 更新订单详情
     */
    int update(OrderDetail orderDetail);

    /**
     * 根据ID查询订单详情
     */
    OrderDetail selectById(Integer detailId);

    /**
     * 根据订单ID查询订单详情
     */
    List<OrderDetail> selectByOrderId(Integer orderId);

    /**
     * 根据菜品ID查询订单详情
     */
    List<OrderDetail> selectByDishId(Integer dishId);
}
