package com.dao;

import com.baomidou.mybatisplus.mapper.BaseMapper;
import com.entity.TodoItemEntity;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

/**
 * 待办事项
 * @author 
 * @date 2025-01-15
 */
public interface TodoItemDao extends BaseMapper<TodoItemEntity> {
    
    /**
     * 根据用户ID和用户表查询待办事项
     */
    List<TodoItemEntity> selectByUser(@Param("userId") String userId, @Param("userTable") String userTable);
    
    /**
     * 根据状态查询待办事项
     */
    List<TodoItemEntity> selectByStatus(@Param("userId") String userId, @Param("userTable") String userTable, @Param("status") String status);
    
    /**
     * 统计用户待办事项数量
     */
    Map<String, Object> countByStatus(@Param("userId") String userId, @Param("userTable") String userTable);
} 