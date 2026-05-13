package com.restaurant.controller;

import com.restaurant.entity.Points;
import com.restaurant.entity.User;
import com.restaurant.service.PointsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * 积分Controller
 */
@Controller
@RequestMapping("/points")
public class PointsController {
    
    @Autowired
    private PointsService pointsService;
    
    /**
     * 我的积分页面
     */
    @RequestMapping("/my")
    public String myPoints(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }
        
        // 获取积分记录
        List<Points> pointsList = pointsService.getPointsByUserId(user.getUserId());
        
        // 获取总积分
        Integer totalPoints = pointsService.getTotalPoints(user.getUserId());
        if (totalPoints == null) {
            totalPoints = 0;
        }
        
        // 计算等级
        int level = pointsService.calculateLevel(totalPoints);
        
        model.addAttribute("pointsList", pointsList);
        model.addAttribute("totalPoints", totalPoints);
        model.addAttribute("level", level);
        
        return "points/my";
    }
}
