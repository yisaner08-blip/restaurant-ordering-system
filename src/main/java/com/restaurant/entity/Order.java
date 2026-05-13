package com.restaurant.entity;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 订单实体类
 */
public class Order {
    private Integer orderId;          // 订单ID
    private String orderNo;            // 订单号
    private Integer userId;            // 用户ID（外键）
    private Integer tableId;           // 餐桌ID（外键）
    private Integer orderStatus;       // 订单状态（0=待支付，1=已支付，2=已完成，3=已取消，4=已退款）
    private BigDecimal totalAmount;     // 总金额
    private Date createTime;          // 创建时间
    private Integer paymentMethod;     // 支付方式（1=现金，2=微信，3=支付宝，4=银行卡）
    private Date payTime;             // 支付时间
    private String remark;            // 备注
    
    // 扩展字段（用于关联查询）
    private String userName;           // 用户名称
    private String tableNo;           // 桌位号

    // 构造函数
    public Order() {
    }

    // Getter和Setter方法
    public Integer getOrderId() {
        return orderId;
    }

    public String getOrderNo() {
        return orderNo;
    }

    public void setOrderNo(String orderNo) {
        this.orderNo = orderNo;
    }

    public void setOrderId(Integer orderId) {
        this.orderId = orderId;
    }

    public Integer getUserId() {
        return userId;
    }

    public void setUserId(Integer userId) {
        this.userId = userId;
    }

    public Integer getTableId() {
        return tableId;
    }

    public void setTableId(Integer tableId) {
        this.tableId = tableId;
    }

    public Integer getOrderStatus() {
        return orderStatus;
    }

    public void setOrderStatus(Integer orderStatus) {
        this.orderStatus = orderStatus;
    }

    public BigDecimal getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(BigDecimal totalAmount) {
        this.totalAmount = totalAmount;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public Integer getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(Integer paymentMethod) {
        this.paymentMethod = paymentMethod;
    }

    public Date getPayTime() {
        return payTime;
    }

    public void setPayTime(Date payTime) {
        this.payTime = payTime;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark;
    }

    // 扩展字段的Getter和Setter
    public String getUserName() {
        return userName;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }

    public String getTableNo() {
        return tableNo;
    }

    public void setTableNo(String tableNo) {
        this.tableNo = tableNo;
    }

    @Override
    public String toString() {
        return "Order{" +
                "orderId=" + orderId +
                ", orderNo='" + orderNo + '\'' +
                ", userId=" + userId +
                ", tableId=" + tableId +
                ", orderStatus=" + orderStatus +
                ", totalAmount=" + totalAmount +
                ", createTime=" + createTime +
                ", paymentMethod=" + paymentMethod +
                ", payTime=" + payTime +
                ", remark='" + remark + '\'' +
                '}';
    }
}
