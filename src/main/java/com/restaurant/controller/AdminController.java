package com.restaurant.controller;

import com.restaurant.service.DishService;
import com.restaurant.service.OrderService;
import com.restaurant.service.TableService;
import com.restaurant.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import java.math.BigDecimal;
import java.util.Calendar;
import java.util.Date;

/**
 * 后台管理Controller
 */
@Controller
@RequestMapping("/admin")
public class AdminController {
    
    @Autowired
    private UserService userService;
    
    @Autowired
    private TableService tableService;
    
    @Autowired
    private DishService dishService;
    
    @Autowired
    private OrderService orderService;
    
    /**
     * 后台首页
     */
    @RequestMapping("/index")
    public String index(Model model) {
        // 统计数据
        int userCount = userService.getAllUsers().size();
        int tableCount = tableService.getAllTables().size();
        int dishCount = dishService.getAllDishes().size();
        int orderCount = orderService.getAllOrders().size();
        
        model.addAttribute("userCount", userCount);
        model.addAttribute("tableCount", tableCount);
        model.addAttribute("dishCount", dishCount);
        model.addAttribute("orderCount", orderCount);
        
        return "admin/index";
    }
    
    /**
     * 数据统计（创新功能）
     */
    @RequestMapping("/statistics")
    public String statistics(Model model) {
        // 获取今天的开始时间和结束时间
        Calendar todayStart = Calendar.getInstance();
        todayStart.set(Calendar.HOUR_OF_DAY, 0);
        todayStart.set(Calendar.MINUTE, 0);
        todayStart.set(Calendar.SECOND, 0);
        todayStart.set(Calendar.MILLISECOND, 0);
        
        Calendar todayEnd = Calendar.getInstance();
        todayEnd.set(Calendar.HOUR_OF_DAY, 23);
        todayEnd.set(Calendar.MINUTE, 59);
        todayEnd.set(Calendar.SECOND, 59);
        todayEnd.set(Calendar.MILLISECOND, 999);
        
        // 今日订单数（已支付的订单）
        int todayOrders = orderService.getOrdersByStatus(1).size();
        
        // 今日营收
        BigDecimal todayRevenue = orderService.getDailyRevenue(new Date());
        if (todayRevenue == null) {
            todayRevenue = BigDecimal.ZERO;
        }
        
        model.addAttribute("todayOrders", todayOrders);
        model.addAttribute("todayRevenue", todayRevenue.doubleValue());
        
        return "admin/statistics";
    }
}
