package com.restaurant.service.impl;

import com.restaurant.dao.OrderDetailMapper;
import com.restaurant.entity.OrderDetail;
import com.restaurant.service.OrderDetailService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 订单详情Service实现类
 */
@Service
@Transactional
public class OrderDetailServiceImpl implements OrderDetailService {
    
    @Autowired
    private OrderDetailMapper orderDetailMapper;
    
    @Override
    public int addOrderDetail(OrderDetail orderDetail) {
        // 计算小计
        java.math.BigDecimal subtotal = orderDetail.getPrice().multiply(new java.math.BigDecimal(orderDetail.getQuantity()));
        orderDetail.setSubtotal(subtotal);
        return orderDetailMapper.insert(orderDetail);
    }
    
    @Override
    public int deleteOrderDetail(Integer detailId) {
        return orderDetailMapper.deleteById(detailId);
    }
    
    @Override
    public int updateOrderDetail(OrderDetail orderDetail) {
        // 重新计算小计
        java.math.BigDecimal subtotal = orderDetail.getPrice().multiply(new java.math.BigDecimal(orderDetail.getQuantity()));
        orderDetail.setSubtotal(subtotal);
        return orderDetailMapper.update(orderDetail);
    }
    
    @Override
    public OrderDetail getOrderDetailById(Integer detailId) {
        return orderDetailMapper.selectById(detailId);
    }
    
    @Override
    public List<OrderDetail> getOrderDetailsByOrderId(Integer orderId) {
        return orderDetailMapper.selectByOrderId(orderId);
    }
}
