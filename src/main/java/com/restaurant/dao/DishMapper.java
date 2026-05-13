package com.restaurant.dao;

import com.restaurant.entity.Dish;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

/**
 * 菜品Mapper接口
 */
public interface DishMapper {
    /**
     * 添加菜品
     */
    int insert(Dish dish);

    /**
     * 删除菜品
     */
    int deleteById(Integer dishId);

    /**
     * 更新菜品
     */
    int update(Dish dish);

    /**
     * 根据ID查询菜品
     */
    Dish selectById(Integer dishId);

    /**
     * 查询所有上架菜品
     */
    List<Dish> selectAll();

    /**
     * 根据分类ID查询菜品
     */
    List<Dish> selectByCategoryId(Integer categoryId);

    /**
     * 根据状态查询菜品
     */
    List<Dish> selectByStatus(Integer status);

    /**
     * 更新菜品状态
     */
    int updateStatus(@Param("dishId") Integer dishId, @Param("status") Integer status);

    /**
     * 根据菜品名称模糊查询
     */
    List<Dish> selectByName(String dishName);
    
    /**
     * 根据热量范围查询菜品
     */
    List<Dish> selectByNutritionRange(@Param("minCalories") Double minCalories, @Param("maxCalories") Double maxCalories);
    
    /**
     * 查询所有菜品（后台管理）
     */
    List<Dish> selectAllForAdmin();
    
    /**
     * 查询菜品总数
     */
    int selectCount();
    
    /**
     * 根据条件分页查询菜品
     */
    List<Dish> selectByPage(Map<String, Object> params);
    
    /**
     * 根据条件查询菜品总数
     */
    int selectCountByCondition(Map<String, Object> params);
}
