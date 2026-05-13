package com.restaurant.service.impl;

import com.restaurant.dao.UserMapper;
import com.restaurant.entity.User;
import com.restaurant.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 用户Service实现类
 */
@Service
@Transactional
public class UserServiceImpl implements UserService {
    
    @Autowired
    private UserMapper userMapper;
    
    @Override
    public User login(String username, String password) {
        return userMapper.login(username, password);
    }
    
    @Override
    public int register(User user) {
        // 检查用户名是否已存在
        User existUser = userMapper.selectByUsername(user.getUsername());
        if (existUser != null) {
            return 0; // 用户名已存在
        }
        // 设置默认积分和等级
        user.setPoints(0);
        user.setLevel(1);
        return userMapper.insert(user);
    }
    
    @Override
    public User getUserById(Integer userId) {
        return userMapper.selectById(userId);
    }
    
    @Override
    public User getUserByUsername(String username) {
        return userMapper.selectByUsername(username);
    }
    
    @Override
    public List<User> getAllUsers() {
        return userMapper.selectAll();
    }
    
    @Override
    public int updateUser(User user) {
        return userMapper.update(user);
    }
    
    @Override
    public int deleteUser(Integer userId) {
        return userMapper.deleteById(userId);
    }
    
    @Override
    public int updatePoints(Integer userId, Integer points) {
        return userMapper.updatePoints(userId, points);
    }
    
    @Override
    public int updateLevel(Integer userId, Integer level) {
        return userMapper.updateLevel(userId, level);
    }
}
