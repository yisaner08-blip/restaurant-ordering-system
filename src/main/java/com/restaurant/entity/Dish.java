package com.restaurant.entity;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 菜品实体类
 */
public class Dish {
    private Integer dishId;          // 菜品ID
    private String dishName;          // 菜品名称
    private Integer categoryId;      // 分类ID（外键）
    private BigDecimal price;         // 价格
    private String description;       // 描述
    private String image;            // 图片路径
    private Integer status;          // 状态（0=下架，1=上架）
    private Integer calories;         // 热量（千卡）
    private BigDecimal protein;       // 蛋白质（克）
    private BigDecimal fat;           // 脂肪（克）
    private BigDecimal carbohydrate;   // 碳水化合物（克）
    private Date createTime;         // 创建时间

    // 构造函数
    public Dish() {
    }

    // Getter和Setter方法
    public Integer getDishId() {
        return dishId;
    }

    public void setDishId(Integer dishId) {
        this.dishId = dishId;
    }

    public String getDishName() {
        return dishName;
    }

    public void setDishName(String dishName) {
        this.dishName = dishName;
    }

    public Integer getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(Integer categoryId) {
        this.categoryId = categoryId;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public Integer getCalories() {
        return calories;
    }

    public void setCalories(Integer calories) {
        this.calories = calories;
    }

    public BigDecimal getProtein() {
        return protein;
    }

    public void setProtein(BigDecimal protein) {
        this.protein = protein;
    }

    public BigDecimal getFat() {
        return fat;
    }

    public void setFat(BigDecimal fat) {
        this.fat = fat;
    }

    public BigDecimal getCarbohydrate() {
        return carbohydrate;
    }

    public void setCarbohydrate(BigDecimal carbohydrate) {
        this.carbohydrate = carbohydrate;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    @Override
    public String toString() {
        return "Dish{" +
                "dishId=" + dishId +
                ", dishName='" + dishName + '\'' +
                ", categoryId=" + categoryId +
                ", price=" + price +
                ", status=" + status +
                ", calories=" + calories +
                ", protein=" + protein +
                ", fat=" + fat +
                ", carbohydrate=" + carbohydrate +
                ", createTime=" + createTime +
                '}';
    }
}
