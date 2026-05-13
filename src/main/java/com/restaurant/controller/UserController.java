package com.restaurant.controller;

import com.restaurant.entity.User;
import com.restaurant.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;

/**
 * 用户Controller
 */
@Controller
@RequestMapping("/user")
public class UserController {
    
    @Autowired
    private UserService userService;
    
    /**
     * 跳转到登录页面
     */
    @RequestMapping(value = "/login", method = RequestMethod.GET)
    public String loginPage() {
        return "user/login";
    }
    
    /**
     * 用户登录
     */
    @RequestMapping(value = "/login", method = RequestMethod.POST)
    public String login(String username, String password, HttpSession session, Model model) {
        User user = userService.login(username, password);
        if (user != null) {
            session.setAttribute("user", user);
            if (user.getUserType() == 0) { // 管理员
                return "redirect:/admin/index";
            } else { // 普通用户
                return "redirect:/index";
            }
        } else {
            model.addAttribute("error", "用户名或密码错误");
            return "user/login";
        }
    }
    
    /**
     * 跳转到注册页面
     */
    @RequestMapping(value = "/register", method = RequestMethod.GET)
    public String registerPage() {
        return "user/register";
    }
    
    /**
     * 用户注册
     */
    @RequestMapping(value = "/register", method = RequestMethod.POST)
    public String register(User user, Model model) {
        int result = userService.register(user);
        if (result > 0) {
            model.addAttribute("msg", "注册成功，请登录");
            return "user/login";
        } else {
            model.addAttribute("error", "用户名已存在");
            return "user/register";
        }
    }
    
    /**
     * 用户注销
     */
    @RequestMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/user/login";
    }
    
    /**
     * 跳转到用户中心
     */
    @RequestMapping("/profile")
    public String profile(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }
        model.addAttribute("user", userService.getUserById(user.getUserId()));
        return "user/profile";
    }
    
    /**
     * 更新用户信息
     */
    @RequestMapping(value = "/update", method = RequestMethod.POST)
    public String update(User user, HttpSession session, Model model) {
        int result = userService.updateUser(user);
        if (result > 0) {
            session.setAttribute("user", userService.getUserById(user.getUserId()));
            model.addAttribute("msg", "更新成功");
        } else {
            model.addAttribute("error", "更新失败");
        }
        return "user/profile";
    }
}
