package com.restaurant.dao;

import com.restaurant.entity.Table;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 餐桌Mapper接口
 */
public interface TableMapper {
    /**
     * 添加餐桌
     */
    int insert(Table table);

    /**
     * 删除餐桌
     */
    int deleteById(Integer tableId);

    /**
     * 更新餐桌
     */
    int update(Table table);

    /**
     * 根据ID查询餐桌
     */
    Table selectById(Integer tableId);

    /**
     * 查询所有餐桌
     */
    List<Table> selectAll();

    /**
     * 根据状态查询餐桌
     */
    List<Table> selectByStatus(Integer status);

    /**
     * 更新餐桌状态
     */
    int updateStatus(@Param("tableId") Integer tableId, @Param("status") Integer status);
}
