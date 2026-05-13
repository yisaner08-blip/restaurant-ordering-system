package com.restaurant.service;

import com.restaurant.entity.Category;
import java.util.List;

/**
 * 菜品分类Service接口
 */
public interface CategoryService {
    /**
     * 添加分类
     */
    int addCategory(Category category);

    /**
     * 删除分类
     */
    int deleteCategory(Integer categoryId);

    /**
     * 更新分类
     */
    int updateCategory(Category category);

    /**
     * 根据ID查询分类
     */
    Category getCategoryById(Integer categoryId);

    /**
     * 查询所有分类
     */
    List<Category> getAllCategories();
}
