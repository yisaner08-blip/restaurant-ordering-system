package com.restaurant.entity;

import java.util.Date;

/**
 * 用户实体类
 */
public class User {
    private Integer userId;       // 用户ID
    private String username;      // 用户名
    private String password;      // 密码
    private String phone;         // 手机号
    private String email;         // 邮箱
    private Date createTime;      // 注册时间
    private Integer userType;     // 用户类型（1=普通用户，2=会员，3=VIP，0=管理员）
    private Integer points;       // 积分
    private Integer level;        // 等级

    // 构造函数
    public User() {
    }

    // Getter和Setter方法
    public Integer getUserId() {
        return userId;
    }

    public void setUserId(Integer userId) {
        this.userId = userId;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public Integer getUserType() {
        return userType;
    }

    public void setUserType(Integer userType) {
        this.userType = userType;
    }

    public Integer getPoints() {
        return points;
    }

    public void setPoints(Integer points) {
        this.points = points;
    }

    public Integer getLevel() {
        return level;
    }

    public void setLevel(Integer level) {
        this.level = level;
    }

    @Override
    public String toString() {
        return "User{" +
                "userId=" + userId +
                ", username='" + username + '\'' +
                ", phone='" + phone + '\'' +
                ", email='" + email + '\'' +
                ", createTime=" + createTime +
                ", userType=" + userType +
                ", points=" + points +
                ", level=" + level +
                '}';
    }
}
