package com.restaurant.service;

import com.restaurant.entity.User;
import java.util.List;

/**
 * 用户Service接口
 */
public interface UserService {
    /**
     * 用户注册
     */
    int register(User user);

    /**
     * 用户登录
     */
    User login(String username, String password);

    /**
     * 根据ID查询用户
     */
    User getUserById(Integer userId);

    /**
     * 根据用户名查询用户
     */
    User getUserByUsername(String username);

    /**
     * 查询所有用户
     */
    List<User> getAllUsers();

    /**
     * 更新用户信息
     */
    int updateUser(User user);

    /**
     * 删除用户
     */
    int deleteUser(Integer userId);

    /**
     * 更新用户积分
     */
    int updatePoints(Integer userId, Integer points);

    /**
     * 更新用户等级
     */
    int updateLevel(Integer userId, Integer level);
}
