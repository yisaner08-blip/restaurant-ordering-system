package com.restaurant.entity;

import java.util.Date;

/**
 * 会员积分记录实体类
 */
public class Points {
    private Integer recordId;        // 记录ID
    private Integer userId;           // 用户ID（外键）
    private Integer pointsChange;     // 积分变动（正=增加，负=减少）
    private Integer changeType;      // 变动类型（1=消费获得，2=签到获得，3=积分抵扣，4=积分兑换）
    private Date recordTime;         // 记录时间
    private String remark;           // 备注

    // 构造函数
    public Points() {
    }

    // Getter和Setter方法
    public Integer getRecordId() {
        return recordId;
    }

    public void setRecordId(Integer recordId) {
        this.recordId = recordId;
    }

    public Integer getUserId() {
        return userId;
    }

    public void setUserId(Integer userId) {
        this.userId = userId;
    }

    public Integer getPointsChange() {
        return pointsChange;
    }

    public void setPointsChange(Integer pointsChange) {
        this.pointsChange = pointsChange;
    }

    public Integer getChangeType() {
        return changeType;
    }

    public void setChangeType(Integer changeType) {
        this.changeType = changeType;
    }

    public Date getRecordTime() {
        return recordTime;
    }

    public void setRecordTime(Date recordTime) {
        this.recordTime = recordTime;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark;
    }

    @Override
    public String toString() {
        return "Points{" +
                "recordId=" + recordId +
                ", userId=" + userId +
                ", pointsChange=" + pointsChange +
                ", changeType=" + changeType +
                ", recordTime=" + recordTime +
                ", remark='" + remark + '\'' +
                '}';
    }
}
