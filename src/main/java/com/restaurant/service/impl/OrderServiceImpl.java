package com.restaurant.service.impl;

import com.restaurant.dao.OrderDetailMapper;
import com.restaurant.dao.OrderMapper;
import com.restaurant.entity.Order;
import com.restaurant.entity.OrderDetail;
import com.restaurant.entity.Points;
import com.restaurant.entity.User;
import com.restaurant.service.OrderService;
import com.restaurant.service.PointsService;
import com.restaurant.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.Random;

/**
 * 订单Service实现类
 */
@Service
@Transactional
public class OrderServiceImpl implements OrderService {
    
    @Autowired
    private OrderMapper orderMapper;
    
    @Autowired
    private OrderDetailMapper orderDetailMapper;
    
    @Autowired
    private PointsService pointsService;
    
    @Autowired
    private UserService userService;
    
    @Override
    public String createOrder(Order order, List<OrderDetail> orderDetails) {
        // 生成订单号
        String orderNo = generateOrderNo();
        order.setOrderNo(orderNo);
        order.setOrderStatus(0); // 待支付
        order.setCreateTime(new Date());
        
        // 计算总金额
        BigDecimal totalAmount = BigDecimal.ZERO;
        for (OrderDetail detail : orderDetails) {
            BigDecimal subtotal = detail.getPrice().multiply(new BigDecimal(detail.getQuantity()));
            detail.setSubtotal(subtotal);
            totalAmount = totalAmount.add(subtotal);
        }
        order.setTotalAmount(totalAmount);
        
        // 保存订单
        orderMapper.insert(order);
        
        // 保存订单详情
        for (OrderDetail detail : orderDetails) {
            detail.setOrderId(order.getOrderId());
            orderDetailMapper.insert(detail);
        }
        
        return orderNo;
    }
    
    @Override
    public int deleteOrder(Integer orderId) {
        // 先删除订单详情
        List<OrderDetail> details = orderDetailMapper.selectByOrderId(orderId);
        for (OrderDetail detail : details) {
            orderDetailMapper.deleteById(detail.getDetailId());
        }
        // 再删除订单
        return orderMapper.deleteById(orderId);
    }
    
    @Override
    public int updateOrder(Order order) {
        return orderMapper.update(order);
    }
    
    @Override
    public Order getOrderById(Integer orderId) {
        return orderMapper.selectById(orderId);
    }
    
    @Override
    public List<Order> getAllOrders() {
        return orderMapper.selectAll();
    }
    
    @Override
    public List<Order> getOrdersByUserId(Integer userId) {
        return orderMapper.selectByUserId(userId);
    }
    
    @Override
    public List<Order> getOrdersByTableId(Integer tableId) {
        return orderMapper.selectByTableId(tableId);
    }
    
    @Override
    public List<Order> getOrdersByStatus(Integer orderStatus) {
        return orderMapper.selectByStatus(orderStatus);
    }
    
    @Override
    public int updateOrderStatus(Integer orderId, Integer orderStatus) {
        return orderMapper.updateStatus(orderId, orderStatus);
    }
    
    @Override
    public int payOrder(Integer orderId) {
        Order order = orderMapper.selectById(orderId);
        if (order != null && order.getOrderStatus() == 0) {
            // 更新订单状态为已支付
            int result = orderMapper.updateStatus(orderId, 1);
            
            if (result > 0) {
                // 支付成功后，增加用户积分
                try {
                    // 计算积分（每消费1元获得1积分）
                    int pointsEarned = order.getTotalAmount().intValue();
                    
                    // 创建积分记录
                    Points points = new Points();
                    points.setUserId(order.getUserId());
                    points.setPointsChange(pointsEarned);
                    points.setChangeType(1); // 1=消费获得
                    points.setRecordTime(new Date());
                    points.setRemark("订单" + order.getOrderNo() + "消费获得积分");
                    
                    // 保存积分记录
                    pointsService.addPointsRecord(points);
                    
                    // 更新用户总积分
                    User user = userService.getUserById(order.getUserId());
                    if (user != null) {
                        int newPoints = (user.getPoints() == null ? 0 : user.getPoints()) + pointsEarned;
                        userService.updatePoints(user.getUserId(), newPoints);
                        
                        // 更新用户等级
                        int newLevel = pointsService.calculateLevel(newPoints);
                        userService.updateLevel(user.getUserId(), newLevel);
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            
            return result;
        }
        return 0;
    }
    
    @Override
    public List<Order> getOrdersByDateRange(Date startTime, Date endTime) {
        return orderMapper.selectByDateRange(startTime, endTime);
    }
    
    @Override
    public BigDecimal getDailyRevenue(Date date) {
        BigDecimal revenue = orderMapper.selectDailyRevenue(date);
        return revenue != null ? revenue : BigDecimal.ZERO;
    }
    
    @Override
    public List<Order> getOrdersByPage(Map<String, Object> params) {
        // 计算分页参数
        Integer page = (Integer) params.get("page");
        Integer pageSize = (Integer) params.get("pageSize");
        if (page == null || page < 1) {
            page = 1;
        }
        if (pageSize == null || pageSize < 1) {
            pageSize = 10;
        }
        int offset = (page - 1) * pageSize;
        params.put("offset", offset);
        params.put("pageSize", pageSize);
        
        return orderMapper.selectByPage(params);
    }
    
    @Override
    public int getOrderCountByCondition(Map<String, Object> params) {
        return orderMapper.selectCountByCondition(params);
    }
    
    @Override
    public int batchDeleteOrders(Integer[] orderIds) {
        int count = 0;
        for (Integer orderId : orderIds) {
            // 先删除订单详情
            List<OrderDetail> details = orderDetailMapper.selectByOrderId(orderId);
            for (OrderDetail detail : details) {
                orderDetailMapper.deleteById(detail.getDetailId());
            }
            // 再删除订单
            orderMapper.deleteById(orderId);
            count++;
        }
        return count;
    }
    
    @Override
    public int batchUpdateOrderStatus(Integer[] orderIds, Integer orderStatus) {
        int count = 0;
        for (Integer orderId : orderIds) {
            orderMapper.updateStatus(orderId, orderStatus);
            count++;
        }
        return count;
    }
    
    /**
     * 生成订单号
     */
    private String generateOrderNo() {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMddHHmmss");
        String timeStr = sdf.format(new Date());
        Random random = new Random();
        String randomStr = String.valueOf(random.nextInt(10000));
        while (randomStr.length() < 4) {
            randomStr = "0" + randomStr;
        }
        return timeStr + randomStr;
    }
}
