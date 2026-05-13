package com.restaurant.entity;

/**
 * 餐桌实体类
 */
public class Table {
    private Integer tableId;      // 餐桌ID
    private String tableNo;       // 桌号
    private Integer capacity;      // 容量（人数）
    private Integer status;        // 状态（0=空闲，1=占用，2=预定）
    private String location;       // 位置区域
    private String description;    // 描述

    // 构造函数
    public Table() {
    }

    // Getter和Setter方法
    public Integer getTableId() {
        return tableId;
    }

    public void setTableId(Integer tableId) {
        this.tableId = tableId;
    }

    public String getTableNo() {
        return tableNo;
    }

    public void setTableNo(String tableNo) {
        this.tableNo = tableNo;
    }

    public Integer getCapacity() {
        return capacity;
    }

    public void setCapacity(Integer capacity) {
        this.capacity = capacity;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    @Override
    public String toString() {
        return "Table{" +
                "tableId=" + tableId +
                ", tableNo='" + tableNo + '\'' +
                ", capacity=" + capacity +
                ", status=" + status +
                ", location='" + location + '\'' +
                ", description='" + description + '\'' +
                '}';
    }
}
