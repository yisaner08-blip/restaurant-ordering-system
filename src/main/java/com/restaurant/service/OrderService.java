package com.restaurant.service;

import com.restaurant.entity.Order;
import com.restaurant.entity.OrderDetail;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.math.BigDecimal;

/**
 * 订单Service接口
 */
public interface OrderService {
    /**
     * 创建订单（包含订单详情）
     */
    String createOrder(Order order, List<OrderDetail> orderDetails);

    /**
     * 删除订单
     */
    int deleteOrder(Integer orderId);

    /**
     * 更新订单
     */
    int updateOrder(Order order);

    /**
     * 根据ID查询订单
     */
    Order getOrderById(Integer orderId);

    /**
     * 查询所有订单
     */
    List<Order> getAllOrders();

    /**
     * 根据用户ID查询订单
     */
    List<Order> getOrdersByUserId(Integer userId);

    /**
     * 根据餐桌ID查询订单
     */
    List<Order> getOrdersByTableId(Integer tableId);

    /**
     * 根据订单状态查询订单
     */
    List<Order> getOrdersByStatus(Integer orderStatus);

    /**
     * 更新订单状态
     */
    int updateOrderStatus(Integer orderId, Integer orderStatus);

    /**
     * 支付订单
     */
    int payOrder(Integer orderId);

    /**
     * 根据日期范围查询订单
     */
    List<Order> getOrdersByDateRange(Date startTime, Date endTime);

    /**
     * 获取指定日期的收入
     */
    BigDecimal getDailyRevenue(Date date);
    
    /**
     * 根据条件分页查询订单
     */
    List<Order> getOrdersByPage(Map<String, Object> params);
    
    /**
     * 根据条件查询订单总数
     */
    int getOrderCountByCondition(Map<String, Object> params);
    
    /**
     * 批量删除订单
     */
    int batchDeleteOrders(Integer[] orderIds);
    
    /**
     * 批量更新订单状态
     */
    int batchUpdateOrderStatus(Integer[] orderIds, Integer orderStatus);
}
