package com.restaurant.controller;

import com.restaurant.entity.User;
import com.restaurant.service.PointsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;
import java.util.HashMap;
import java.util.Map;

/**
 * 抽奖Controller
 */
@Controller
@RequestMapping("/lottery")
public class LotteryController {
    
    private static final int LOTTERY_COST = 10; // 每次抽奖消耗10积分
    
    @Autowired
    private PointsService pointsService;
    
    /**
     * 抽奖页面
     */
    @RequestMapping("/index")
    public String lotteryPage(HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }
        return "lottery/index";
    }
    
    /**
     * 执行抽奖
     */
    @RequestMapping("/draw")
    @ResponseBody
    public Map<String, Object> draw(HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            result.put("success", false);
            result.put("message", "请先登录！");
            return result;
        }
        
        Map<String, Object> lotteryResult = pointsService.lottery(user.getUserId(), LOTTERY_COST);
        
        // 更新剩余积分
        Integer totalPoints = pointsService.getTotalPoints(user.getUserId());
        lotteryResult.put("totalPoints", totalPoints);
        
        return lotteryResult;
    }
    
    /**
     * 获取抽奖消耗积分
     */
    @RequestMapping("/cost")
    @ResponseBody
    public Map<String, Object> getLotteryCost(HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            result.put("cost", LOTTERY_COST);
            result.put("totalPoints", 0);
            return result;
        }
        
        Integer totalPoints = pointsService.getTotalPoints(user.getUserId());
        result.put("cost", LOTTERY_COST);
        result.put("totalPoints", totalPoints != null ? totalPoints : 0);
        result.put("canLottery", totalPoints != null && totalPoints >= LOTTERY_COST);
        
        return result;
    }
}
