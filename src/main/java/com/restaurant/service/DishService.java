package com.restaurant.service;

import com.restaurant.entity.Dish;
import java.util.List;
import java.util.Map;

/**
 * 菜品Service接口
 */
public interface DishService {
    /**
     * 添加菜品
     */
    int addDish(Dish dish);

    /**
     * 删除菜品
     */
    int deleteDish(Integer dishId);

    /**
     * 更新菜品
     */
    int updateDish(Dish dish);

    /**
     * 根据ID查询菜品
     */
    Dish getDishById(Integer dishId);

    /**
     * 查询所有上架菜品
     */
    List<Dish> getAllDishes();

    /**
     * 根据分类ID查询菜品
     */
    List<Dish> getDishesByCategoryId(Integer categoryId);

    /**
     * 更新菜品状态
     */
    int updateDishStatus(Integer dishId, Integer status);

    /**
     * 根据菜品名称模糊查询
     */
    List<Dish> searchDishesByName(String dishName);
    
    /**
     * 根据状态查询菜品
     */
    List<Dish> getDishesByStatus(Integer status);
    
    /**
     * 根据营养范围查询菜品
     */
    List<Dish> getDishesByNutritionRange(Double minCalories, Double maxCalories);
    
    /**
     * 查询所有菜品（后台管理，分页）
     */
    List<Dish> getAllDishesForAdmin();
    
    /**
     * 查询菜品总数
     */
    int getDishCount();
    
    /**
     * 根据条件分页查询菜品
     */
    List<Dish> getDishesByPage(Map<String, Object> params);
    
    /**
     * 根据条件查询菜品总数
     */
    int getDishCountByCondition(Map<String, Object> params);
    
    /**
     * 批量删除菜品
     */
    int batchDeleteDishes(Integer[] dishIds);
    
    /**
     * 批量更新菜品状态
     */
    int batchUpdateStatus(Integer[] dishIds, Integer status);
}
