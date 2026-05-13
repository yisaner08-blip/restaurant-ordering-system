package com.restaurant.dao;

import com.restaurant.entity.RecommendLog;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 推荐日志Mapper接口
 */
public interface RecommendLogMapper {
    /**
     * 添加推荐日志
     */
    int insert(RecommendLog recommendLog);

    /**
     * 删除推荐日志
     */
    int deleteById(Integer logId);

    /**
     * 更新推荐日志
     */
    int update(RecommendLog recommendLog);

    /**
     * 根据ID查询推荐日志
     */
    RecommendLog selectById(Integer logId);

    /**
     * 根据用户ID查询推荐日志
     */
    List<RecommendLog> selectByUserId(Integer userId);

    /**
     * 根据菜品ID查询推荐日志
     */
    List<RecommendLog> selectByDishId(Integer dishId);

    /**
     * 更新点击状态
     */
    int updateClickStatus(@Param("logId") Integer logId, @Param("clickStatus") Integer clickStatus);
}
