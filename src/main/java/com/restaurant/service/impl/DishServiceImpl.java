package com.restaurant.service.impl;

import com.restaurant.dao.DishMapper;
import com.restaurant.entity.Dish;
import com.restaurant.service.DishService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;

/**
 * 菜品Service实现类
 */
@Service
@Transactional
public class DishServiceImpl implements DishService {
    
    @Autowired
    private DishMapper dishMapper;
    
    @Override
    public Dish getDishById(Integer dishId) {
        return dishMapper.selectById(dishId);
    }
    
    @Override
    public List<Dish> getAllDishes() {
        return dishMapper.selectAll();
    }
    
    @Override
    public List<Dish> getDishesByCategoryId(Integer categoryId) {
        return dishMapper.selectByCategoryId(categoryId);
    }
    
    @Override
    public List<Dish> getDishesByStatus(Integer status) {
        return dishMapper.selectByStatus(status);
    }
    
    @Override
    public List<Dish> searchDishesByName(String dishName) {
        return dishMapper.selectByName(dishName);
    }
    
    @Override
    public int addDish(Dish dish) {
        return dishMapper.insert(dish);
    }
    
    @Override
    public int updateDish(Dish dish) {
        return dishMapper.update(dish);
    }
    
    @Override
    public int updateDishStatus(Integer dishId, Integer status) {
        return dishMapper.updateStatus(dishId, status);
    }
    
    @Override
    public int deleteDish(Integer dishId) {
        return dishMapper.deleteById(dishId);
    }
    
    @Override
    public List<Dish> getDishesByNutritionRange(Double minCalories, Double maxCalories) {
        return dishMapper.selectByNutritionRange(minCalories, maxCalories);
    }
    
    @Override
    public List<Dish> getAllDishesForAdmin() {
        return dishMapper.selectAllForAdmin();
    }
    
    @Override
    public int getDishCount() {
        return dishMapper.selectCount();
    }
    
    @Override
    public List<Dish> getDishesByPage(Map<String, Object> params) {
        // 计算分页参数
        Integer page = (Integer) params.get("page");
        Integer pageSize = (Integer) params.get("pageSize");
        if (page == null || page < 1) {
            page = 1;
        }
        if (pageSize == null || pageSize < 1) {
            pageSize = 10;
        }
        int offset = (page - 1) * pageSize;
        params.put("offset", offset);
        params.put("pageSize", pageSize);
        
        return dishMapper.selectByPage(params);
    }
    
    @Override
    public int getDishCountByCondition(Map<String, Object> params) {
        return dishMapper.selectCountByCondition(params);
    }
    
    @Override
    public int batchDeleteDishes(Integer[] dishIds) {
        int count = 0;
        for (Integer dishId : dishIds) {
            dishMapper.deleteById(dishId);
            count++;
        }
        return count;
    }
    
    @Override
    public int batchUpdateStatus(Integer[] dishIds, Integer status) {
        int count = 0;
        for (Integer dishId : dishIds) {
            dishMapper.updateStatus(dishId, status);
            count++;
        }
        return count;
    }
}
