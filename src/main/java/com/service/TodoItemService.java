package com.service;

import com.baomidou.mybatisplus.service.IService;
import com.entity.TodoItemEntity;
import com.utils.PageUtils;

import java.util.List;
import java.util.Map;

/**
 * 待办事项
 * @author 
 * @date 2025-01-15
 */
public interface TodoItemService extends IService<TodoItemEntity> {
    
    /**
     * 分页查询
     */
    PageUtils queryPage(Map<String, Object> params);
    
    /**
     * 根据用户查询待办事项
     */
    List<TodoItemEntity> selectByUser(String userId, String userTable);
    
    /**
     * 根据状态查询待办事项
     */
    List<TodoItemEntity> selectByStatus(String userId, String userTable, String status);
    
    /**
     * 统计用户待办事项数量
     */
    Map<String, Object> countByStatus(String userId, String userTable);
    
    /**
     * 添加待办事项
     */
    boolean addTodoItem(TodoItemEntity todoItem);
    
    /**
     * 更新待办事项
     */
    boolean updateTodoItem(TodoItemEntity todoItem);
    
    /**
     * 删除待办事项
     */
    boolean deleteTodoItem(Long id, String userId, String userTable);
} 