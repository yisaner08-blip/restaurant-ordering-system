package com.restaurant.controller;

import com.restaurant.entity.Order;
import com.restaurant.entity.OrderDetail;
import com.restaurant.entity.Table;
import com.restaurant.entity.User;
import com.restaurant.service.OrderService;
import com.restaurant.service.OrderDetailService;
import com.restaurant.service.TableService;
import com.restaurant.service.DishService;
import com.restaurant.service.CategoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 订单Controller
 */
@Controller
@RequestMapping("/order")
public class OrderController {
    
    @Autowired
    private OrderService orderService;
    
    @Autowired
    private OrderDetailService orderDetailService;
    
    @Autowired
    private TableService tableService;
    
    @Autowired
    private DishService dishService;
    
    @Autowired
    private CategoryService categoryService;
    
    /**
     * 我的订单（前台）
     */
    @RequestMapping("/my")
    public String myOrders(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }
        List<Order> orders = orderService.getOrdersByUserId(user.getUserId());
        model.addAttribute("orders", orders);
        return "order/my";
    }
    
    /**
     * 订单详情
     */
    @RequestMapping("/detail")
    public String detail(Integer id, Model model) {
        Order order = orderService.getOrderById(id);
        // 使用OrderDetailService获取订单详情
        List<OrderDetail> details = orderDetailService.getOrderDetailsByOrderId(id);
        model.addAttribute("order", order);
        model.addAttribute("details", details);
        return "order/detail";
    }
    
    /**
     * 跳转到点餐页面
     */
    @RequestMapping("/create")
    public String createPage(Integer tableId, Model model) {
        Table table = tableService.getTableById(tableId);
        List<com.restaurant.entity.Dish> dishes = dishService.getAllDishes();
        List<com.restaurant.entity.Category> categories = categoryService.getAllCategories();
        model.addAttribute("table", table);
        model.addAttribute("dishes", dishes);
        model.addAttribute("categories", categories);
        return "order/create";
    }
    
    /**
     * 提交订单
     */
    @RequestMapping(value = "/create", method = RequestMethod.POST)
    public String create(Order order, Integer[] dishIds, Integer[] quantities, 
                        HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }
        
        // 构建订单详情
        List<OrderDetail> orderDetails = new ArrayList<>();
        for (int i = 0; i < dishIds.length; i++) {
            if (quantities[i] > 0) {
                OrderDetail detail = new OrderDetail();
                com.restaurant.entity.Dish dish = dishService.getDishById(dishIds[i]);
                detail.setDishId(dish.getDishId());
                detail.setDishName(dish.getDishName());
                detail.setPrice(dish.getPrice());
                detail.setQuantity(quantities[i]);
                orderDetails.add(detail);
            }
        }
        
        // 设置订单信息
        order.setUserId(user.getUserId());
        order.setCreateTime(new Date());
        
        // 创建订单
        String orderNo = orderService.createOrder(order, orderDetails);
        
        // 更新餐桌状态
        tableService.updateTableStatus(order.getTableId(), 1); // 1-已预订
        
        model.addAttribute("orderNo", orderNo);
        return "order/success";
    }
    
    /**
     * 支付订单
     */
    @RequestMapping("/pay")
    public String pay(Integer id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }
        
        int result = orderService.payOrder(id);
        if (result > 0) {
            model.addAttribute("msg", "支付成功");
            // 更新餐桌状态为空闲
            Order order = orderService.getOrderById(id);
            tableService.updateTableStatus(order.getTableId(), 0); // 0-空闲
        } else {
            model.addAttribute("error", "支付失败");
        }
        
        return "redirect:/order/my";
    }
    
    /**
     * 订单管理（后台，分页）
     */
    @RequestMapping("/admin/list")
    public String adminList(Integer page, Integer pageSize, String orderNo, Integer orderStatus, 
                          String startTime, String endTime, Model model) {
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
        if (orderNo != null && !orderNo.trim().isEmpty()) {
            params.put("orderNo", orderNo.trim());
        }
        if (orderStatus != null && (orderStatus >= 0 && orderStatus <= 4)) {
            params.put("orderStatus", orderStatus);
        }
        if (startTime != null && !startTime.trim().isEmpty()) {
            params.put("startTime", startTime.trim());
        }
        if (endTime != null && !endTime.trim().isEmpty()) {
            params.put("endTime", endTime.trim());
        }
        
        // 查询数据
        List<Order> orders = orderService.getOrdersByPage(params);
        int totalCount = orderService.getOrderCountByCondition(params);
        
        // 计算分页信息
        int totalPages = (int) Math.ceil((double) totalCount / pageSize);
        
        // 传递数据到页面
        model.addAttribute("orders", orders);
        model.addAttribute("currentPage", page);
        model.addAttribute("pageSize", pageSize);
        model.addAttribute("totalCount", totalCount);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("orderNo", orderNo);
        model.addAttribute("orderStatus", orderStatus);
        model.addAttribute("startTime", startTime);
        model.addAttribute("endTime", endTime);
        
        return "admin/order/list";
    }
    
    /**
     * 批量删除订单
     */
    @RequestMapping("/admin/batchDelete")
    @ResponseBody
    public Map<String, Object> batchDelete(Integer[] ids) {
        Map<String, Object> result = new HashMap<>();
        int count = orderService.batchDeleteOrders(ids);
        result.put("success", count > 0);
        result.put("count", count);
        return result;
    }
    
    /**
     * 批量更新订单状态
     */
    @RequestMapping("/admin/batchUpdateStatus")
    @ResponseBody
    public Map<String, Object> batchUpdateStatus(Integer[] ids, Integer status) {
        Map<String, Object> result = new HashMap<>();
        int count = orderService.batchUpdateOrderStatus(ids, status);
        result.put("success", count > 0);
        result.put("count", count);
        return result;
    }
    
    /**
     * 更新订单状态（后台）
     */
    @RequestMapping("/admin/updateStatus")
    @ResponseBody
    public Map<String, Object> updateStatus(Integer id, Integer status) {
        Map<String, Object> result = new HashMap<>();
        int count = orderService.updateOrderStatus(id, status);
        if (count > 0) {
            result.put("success", true);
        } else {
            result.put("success", false);
        }
        return result;
    }
    
    /**
     * 取消订单
     */
    @RequestMapping("/cancel")
    public String cancel(Integer id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }
        
        Order order = orderService.getOrderById(id);
        if (order != null && order.getOrderStatus() == 0) {
            // 更新订单状态为已取消
            orderService.updateOrderStatus(id, 3);
            // 恢复餐桌状态为空闲
            tableService.updateTableStatus(order.getTableId(), 0);
            model.addAttribute("msg", "订单已取消");
        } else {
            model.addAttribute("error", "取消失败，订单状态不允许取消");
        }
        
        return "redirect:/order/my";
    }
    
    /**
     * 完成订单
     */
    @RequestMapping("/complete")
    public String complete(Integer id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }
        
        Order order = orderService.getOrderById(id);
        if (order != null && order.getOrderStatus() == 1) {
            // 更新订单状态为已完成
            orderService.updateOrderStatus(id, 2);
            // 恢复餐桌状态为空闲
            tableService.updateTableStatus(order.getTableId(), 0);
            model.addAttribute("msg", "订单已完成");
        } else {
            model.addAttribute("error", "完成失败，订单状态不允许完成");
        }
        
        return "redirect:/order/my";
    }
    
    /**
     * 退款
     */
    @RequestMapping("/refund")
    public String refund(Integer id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }
        
        Order order = orderService.getOrderById(id);
        if (order != null && order.getOrderStatus() == 1) {
            // 更新订单状态为已退款
            orderService.updateOrderStatus(id, 4);
            // 恢复餐桌状态为空闲
            tableService.updateTableStatus(order.getTableId(), 0);
            model.addAttribute("msg", "退款成功");
        } else {
            model.addAttribute("error", "退款失败，订单状态不允许退款");
        }
        
        return "redirect:/order/my";
    }
    
    /**
     * 订单统计（创新功能）
     */
    @RequestMapping("/admin/statistics")
    public String statistics(Model model) {
        // 这里可以调用统计方法，返回统计数据
        return "admin/statistics";
    }
}
