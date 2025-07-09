package com.service.impl;

import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.dao.TodoItemDao;
import com.entity.TodoItemEntity;
import com.service.TodoItemService;
import com.utils.PageUtils;
import com.utils.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;
import java.util.Map;

/**
 * 待办事项
 * @author 
 * @date 2025-01-15
 */
@Service("todoItemService")
public class TodoItemServiceImpl extends ServiceImpl<TodoItemDao, TodoItemEntity> implements TodoItemService {

    @Autowired
    private TodoItemDao todoItemDao;

    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<TodoItemEntity> page = this.selectPage(
                new Query<TodoItemEntity>(params).getPage(),
                new EntityWrapper<TodoItemEntity>()
        );
        return new PageUtils(page);
    }

    @Override
    public List<TodoItemEntity> selectByUser(String userId, String userTable) {
        return todoItemDao.selectByUser(userId, userTable);
    }

    @Override
    public List<TodoItemEntity> selectByStatus(String userId, String userTable, String status) {
        return todoItemDao.selectByStatus(userId, userTable, status);
    }

    @Override
    public Map<String, Object> countByStatus(String userId, String userTable) {
        return todoItemDao.countByStatus(userId, userTable);
    }

    @Override
    public boolean addTodoItem(TodoItemEntity todoItem) {
        todoItem.setAddtime(new Date());
        todoItem.setUpdatetime(new Date());
        return this.insert(todoItem);
    }

    @Override
    public boolean updateTodoItem(TodoItemEntity todoItem) {
        todoItem.setUpdatetime(new Date());
        return this.updateById(todoItem);
    }

    @Override
    public boolean deleteTodoItem(Long id, String userId, String userTable) {
        // 验证待办事项是否属于当前用户
        TodoItemEntity todoItem = this.selectById(id);
        if (todoItem == null || !todoItem.getUserId().equals(userId) || !todoItem.getUserTable().equals(userTable)) {
            return false;
        }
        return this.deleteById(id);
    }
} 