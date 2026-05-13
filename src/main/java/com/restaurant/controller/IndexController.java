package com.restaurant.controller;

import com.restaurant.entity.Dish;
import com.restaurant.service.DishService;
import com.restaurant.service.TableService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * 首页Controller
 */
@Controller
public class IndexController {
    
    @Autowired
    private DishService dishService;
    
    @Autowired
    private TableService tableService;
    
    /**
     * 前台首页
     */
    @RequestMapping("/index")
    public String index(Model model, HttpSession session) {
        // 推荐菜品（创新功能）- 暂时显示所有菜品
        List<Dish> recommendDishes = dishService.getAllDishes();
        model.addAttribute("recommendDishes", recommendDishes);
        
        // 桌位状态概览
        List<com.restaurant.entity.Table> tables = tableService.getAllTables();
        model.addAttribute("tables", tables);
        
        return "index";
    }
    
    /**
     * 关于我们
     */
    @RequestMapping("/about")
    public String about() {
        return "about";
    }
    
    /**
     * 联系我们
     */
    @RequestMapping("/contact")
    public String contact() {
        return "contact";
    }
}
