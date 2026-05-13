package com.restaurant.service;

import com.restaurant.entity.OrderDetail;
import java.util.List;

/**
 * 订单详情Service接口
 */
public interface OrderDetailService {
    /**
     * 添加订单详情
     */
    int addOrderDetail(OrderDetail orderDetail);

    /**
     * 删除订单详情
     */
    int deleteOrderDetail(Integer detailId);

    /**
     * 更新订单详情
     */
    int updateOrderDetail(OrderDetail orderDetail);

    /**
     * 根据ID查询订单详情
     */
    OrderDetail getOrderDetailById(Integer detailId);

    /**
     * 根据订单ID查询订单详情
     */
    List<OrderDetail> getOrderDetailsByOrderId(Integer orderId);
}
