package com.restaurant.entity;

import java.util.Date;

/**
 * 推荐日志实体类
 */
public class RecommendLog {
    private Integer logId;          // 日志ID
    private Integer userId;         // 用户ID（外键）
    private Integer dishId;         // 推荐菜品ID（外键）
    private Integer clickStatus;    // 点击状态（0=未点击，1=已点击）
    private Date createTime;        // 创建时间

    // 构造函数
    public RecommendLog() {
    }

    // Getter和Setter方法
    public Integer getLogId() {
        return logId;
    }

    public void setLogId(Integer logId) {
        this.logId = logId;
    }

    public Integer getUserId() {
        return userId;
    }

    public void setUserId(Integer userId) {
        this.userId = userId;
    }

    public Integer getDishId() {
        return dishId;
    }

    public void setDishId(Integer dishId) {
        this.dishId = dishId;
    }

    public Integer getClickStatus() {
        return clickStatus;
    }

    public void setClickStatus(Integer clickStatus) {
        this.clickStatus = clickStatus;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    @Override
    public String toString() {
        return "RecommendLog{" +
                "logId=" + logId +
                ", userId=" + userId +
                ", dishId=" + dishId +
                ", clickStatus=" + clickStatus +
                ", createTime=" + createTime +
                '}';
    }
}
