package com.restaurant.controller;

import com.restaurant.entity.Category;
import com.restaurant.entity.Dish;
import com.restaurant.service.CategoryService;
import com.restaurant.service.DishService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.ArrayList;

/**
 * 菜品Controller
 */
@Controller
@RequestMapping("/dish")
public class DishController {
    
    @Autowired
    private DishService dishService;
    
    @Autowired
    private CategoryService categoryService;
    
    /**
     * 菜品列表（前台）
     */
    @RequestMapping("/list")
    public String list(Integer categoryId, Model model) {
        List<Category> categories = categoryService.getAllCategories();
        model.addAttribute("categories", categories);
        
        List<Dish> dishes;
        if (categoryId != null && categoryId > 0) {
            dishes = dishService.getDishesByCategoryId(categoryId);
            model.addAttribute("currentCategory", categoryId);
        } else {
            dishes = dishService.getAllDishes();
        }
        model.addAttribute("dishes", dishes);
        return "dish/list";
    }
    
    /**
     * 菜品详情
     */
    @RequestMapping("/detail")
    public String detail(Integer id, Model model) {
        Dish dish = dishService.getDishById(id);
        model.addAttribute("dish", dish);
        
        // 查询分类名称
        if (dish != null && dish.getCategoryId() != null) {
            Category category = categoryService.getCategoryById(dish.getCategoryId());
            if (category != null) {
                model.addAttribute("categoryName", category.getCategoryName());
            }
        }
        
        return "dish/detail";
    }
    
    /**
     * 菜品搜索
     */
    @RequestMapping("/search")
    public String search(String keyword, Model model) {
        List<Dish> dishes = dishService.searchDishesByName(keyword);
        model.addAttribute("dishes", dishes);
        model.addAttribute("keyword", keyword);
        
        List<Category> categories = categoryService.getAllCategories();
        model.addAttribute("categories", categories);
        
        return "dish/list";
    }
    
    /**
     * 营养分析（创新功能）
     */
    @RequestMapping("/nutrition")
    public String nutrition(Double minCalories, Double maxCalories, Model model) {
        List<Dish> dishes;
        if (minCalories != null && maxCalories != null) {
            dishes = dishService.getDishesByNutritionRange(minCalories, maxCalories);
        } else {
            dishes = dishService.getAllDishes();
        }
        model.addAttribute("dishes", dishes);
        model.addAttribute("minCalories", minCalories);
        model.addAttribute("maxCalories", maxCalories);
        
        List<Category> categories = categoryService.getAllCategories();
        model.addAttribute("categories", categories);
        
        return "dish/nutrition";
    }
    
    /**
     * 菜品管理（后台，分页）
     */
    @RequestMapping("/admin/list")
    public String adminList(Integer page, Integer pageSize, String dishName, Integer categoryId, Integer status, Model model) {
        // 设置默认分页参数
        if (page == null || page < 1) {
            page = 1;
        }
        if (pageSize == null || pageSize < 1) {
            pageSize = 10;
        }
        
        // 构建查询参数
        Map<String, Object> params = new HashMap<>();
        params.put("page", page);
        params.put("pageSize", pageSize);
        if (dishName != null && !dishName.trim().isEmpty()) {
            params.put("dishName", dishName.trim());
        }
        if (categoryId != null && categoryId > 0) {
            params.put("categoryId", categoryId);
        }
        if (status != null && (status == 0 || status == 1)) {
            params.put("status", status);
        }
        
        // 查询数据
        List<Dish> dishes = dishService.getDishesByPage(params);
        int totalCount = dishService.getDishCountByCondition(params);
        
        // 计算分页信息
        int totalPages = (int) Math.ceil((double) totalCount / pageSize);
        
        // 传递数据到页面
        model.addAttribute("dishes", dishes);
        model.addAttribute("currentPage", page);
        model.addAttribute("pageSize", pageSize);
        model.addAttribute("totalCount", totalCount);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("dishName", dishName);
        model.addAttribute("categoryId", categoryId);
        model.addAttribute("status", status);
        
        List<Category> categories = categoryService.getAllCategories();
        model.addAttribute("categories", categories);
        
        return "admin/dish/list";
    }
    
    /**
     * 批量删除菜品
     */
    @RequestMapping("/admin/batchDelete")
    @ResponseBody
    public Map<String, Object> batchDelete(Integer[] ids) {
        Map<String, Object> result = new HashMap<>();
        int count = dishService.batchDeleteDishes(ids);
        result.put("success", count > 0);
        result.put("count", count);
        return result;
    }
    
    /**
     * 批量更新状态
     */
    @RequestMapping("/admin/batchUpdateStatus")
    @ResponseBody
    public Map<String, Object> batchUpdateStatus(Integer[] ids, Integer status) {
        Map<String, Object> result = new HashMap<>();
        int count = dishService.batchUpdateStatus(ids, status);
        result.put("success", count > 0);
        result.put("count", count);
        return result;
    }
    
    /**
     * 添加菜品（后台）
     */
    @RequestMapping(value = "/admin/add", method = RequestMethod.GET)
    public String addPage(Model model) {
        List<Category> categories = categoryService.getAllCategories();
        model.addAttribute("categories", categories);
        return "admin/dish/add";
    }
    
    /**
     * 保存菜品
     */
    @RequestMapping(value = "/admin/add", method = RequestMethod.POST)
    public String add(Dish dish, Model model) {
        int result = dishService.addDish(dish);
        if (result > 0) {
            model.addAttribute("msg", "添加成功");
        } else {
            model.addAttribute("error", "添加失败");
        }
        return "redirect:/dish/admin/list";
    }
    
    /**
     * 编辑菜品
     */
    @RequestMapping(value = "/admin/edit", method = RequestMethod.GET)
    public String editPage(Integer id, Model model) {
        Dish dish = dishService.getDishById(id);
        List<Category> categories = categoryService.getAllCategories();
        model.addAttribute("dish", dish);
        model.addAttribute("categories", categories);
        return "admin/dish/edit";
    }
    
    /**
     * 更新菜品
     */
    @RequestMapping(value = "/admin/edit", method = RequestMethod.POST)
    public String edit(Dish dish, Model model) {
        int result = dishService.updateDish(dish);
        if (result > 0) {
            model.addAttribute("msg", "更新成功");
        } else {
            model.addAttribute("error", "更新失败");
        }
        return "redirect:/dish/admin/list";
    }
    
    /**
     * 删除菜品
     */
    @RequestMapping("/admin/delete")
    public String delete(Integer id) {
        dishService.deleteDish(id);
        return "redirect:/dish/admin/list";
    }
    
    /**
     * 更新菜品状态
     */
    @RequestMapping("/admin/updateStatus")
    @ResponseBody
    public Map<String, Object> updateStatus(Integer id, Integer status) {
        Map<String, Object> result = new HashMap<>();
        int count = dishService.updateDishStatus(id, status);
        if (count > 0) {
            result.put("success", true);
        } else {
            result.put("success", false);
        }
        return result;
    }
}
