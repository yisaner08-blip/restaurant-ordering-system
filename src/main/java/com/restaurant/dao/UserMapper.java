package com.restaurant.dao;

import com.restaurant.entity.User;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 用户Mapper接口
 */
public interface UserMapper {
    /**
     * 添加用户
     */
    int insert(User user);

    /**
     * 删除用户
     */
    int deleteById(Integer userId);

    /**
     * 更新用户
     */
    int update(User user);

    /**
     * 根据ID查询用户
     */
    User selectById(Integer userId);

    /**
     * 根据用户名查询用户
     */
    User selectByUsername(String username);

    /**
     * 查询所有用户
     */
    List<User> selectAll();

    /**
     * 用户登录验证
     */
    User login(@Param("username") String username, @Param("password") String password);

    /**
     * 更新用户积分
     */
    int updatePoints(@Param("userId") Integer userId, @Param("points") Integer points);

    /**
     * 更新用户等级
     */
    int updateLevel(@Param("userId") Integer userId, @Param("level") Integer level);
}
