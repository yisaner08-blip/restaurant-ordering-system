package com.restaurant.dao;

import com.restaurant.entity.Category;
import java.util.List;

/**
 * 菜品分类Mapper接口
 */
public interface CategoryMapper {
    /**
     * 添加分类
     */
    int insert(Category category);

    /**
     * 删除分类
     */
    int deleteById(Integer categoryId);

    /**
     * 更新分类
     */
    int update(Category category);

    /**
     * 根据ID查询分类
     */
    Category selectById(Integer categoryId);

    /**
     * 查询所有分类
     */
    List<Category> selectAll();

    /**
     * 根据排序号查询分类
     */
    List<Category> selectBySortOrder(Integer sortOrder);
}
