package com.restaurant.service;

import com.restaurant.entity.Table;
import java.util.List;

/**
 * 餐桌Service接口
 */
public interface TableService {
    /**
     * 添加餐桌
     */
    int addTable(Table table);

    /**
     * 删除餐桌
     */
    int deleteTable(Integer tableId);

    /**
     * 更新餐桌信息
     */
    int updateTable(Table table);

    /**
     * 根据ID查询餐桌
     */
    Table getTableById(Integer tableId);

    /**
     * 查询所有餐桌
     */
    List<Table> getAllTables();

    /**
     * 根据状态查询餐桌
     */
    List<Table> getTablesByStatus(Integer status);

    /**
     * 更新餐桌状态
     */
    int updateTableStatus(Integer tableId, Integer status);
    
    /**
     * 获取所有可用餐桌
     */
    List<Table> getAvailableTables();
    
    /**
     * 检查餐桌是否可用
     */
    boolean isTableAvailable(Integer tableId);
}
