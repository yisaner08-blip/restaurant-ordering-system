package com.restaurant.service.impl;

import com.restaurant.dao.CategoryMapper;
import com.restaurant.entity.Category;
import com.restaurant.service.CategoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 菜品分类Service实现类
 */
@Service
@Transactional
public class CategoryServiceImpl implements CategoryService {
    
    @Autowired
    private CategoryMapper categoryMapper;
    
    @Override
    public Category getCategoryById(Integer categoryId) {
        return categoryMapper.selectById(categoryId);
    }
    
    @Override
    public List<Category> getAllCategories() {
        return categoryMapper.selectAll();
    }
    
    @Override
    public int addCategory(Category category) {
        return categoryMapper.insert(category);
    }
    
    @Override
    public int updateCategory(Category category) {
        return categoryMapper.update(category);
    }
    
    @Override
    public int deleteCategory(Integer categoryId) {
        return categoryMapper.deleteById(categoryId);
    }
}
