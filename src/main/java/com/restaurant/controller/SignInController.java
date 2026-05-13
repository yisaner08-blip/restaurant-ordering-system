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
 * 签到Controller
 */
@Controller
@RequestMapping("/signin")
public class SignInController {
    
    @Autowired
    private PointsService pointsService;
    
    /**
     * 执行签到
     */
    @RequestMapping("/do")
    @ResponseBody
    public Map<String, Object> doSignIn(HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            result.put("success", false);
            result.put("message", "请先登录！");
            return result;
        }
        
        String signResult = pointsService.signIn(user.getUserId());
        
        if (signResult.contains("成功") || signResult.contains("恭喜")) {
            result.put("success", true);
            result.put("message", signResult);
            result.put("continuousDays", pointsService.getContinuousSignInDays(user.getUserId()));
        } else {
            result.put("success", false);
            result.put("message", signResult);
        }
        
        return result;
    }
    
    /**
     * 检查今日签到状态
     */
    @RequestMapping("/check")
    @ResponseBody
    public Map<String, Object> checkSignIn(HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            result.put("signedIn", false);
            result.put("message", "请先登录！");
            return result;
        }
        
        boolean signedIn = pointsService.hasSignedInToday(user.getUserId());
        int continuousDays = pointsService.getContinuousSignInDays(user.getUserId());
        
        result.put("signedIn", signedIn);
        result.put("continuousDays", continuousDays);
        result.put("totalPoints", pointsService.getTotalPoints(user.getUserId()));
        
        return result;
    }
}
