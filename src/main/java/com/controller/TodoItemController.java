package com.controller;

import com.annotation.IgnoreAuth;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.entity.TodoItemEntity;
import com.service.TodoItemService;
import com.utils.PageUtils;
import com.utils.R;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import java.util.Arrays;
import java.util.List;
import java.util.Map;

/**
 * 待办事项
 * @author 
 * @date 2025-01-15
 */
@RestController
@RequestMapping("/todo-item")
public class TodoItemController {

    @Autowired
    private TodoItemService todoItemService;

    /**
     * 列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        String username = (String) request.getSession().getAttribute("username");
        String tableName = (String) request.getSession().getAttribute("tableName");
        
        if (username == null || tableName == null) {
            return R.error(401, "未登录或登录已过期");
        }
        
        // 过滤当前用户的待办事项
        EntityWrapper<TodoItemEntity> ew = new EntityWrapper<TodoItemEntity>();
        ew.eq("user_id", username);
        ew.eq("user_table", tableName);
        
        PageUtils page = todoItemService.queryPage(params);
        return R.ok().put("data", page);
    }

    /**
     * 列表 - 获取当前用户的待办事项
     */
    @RequestMapping("/list")
    public R list(HttpServletRequest request) {
        String username = (String) request.getSession().getAttribute("username");
        String tableName = (String) request.getSession().getAttribute("tableName");
        
        if (username == null || tableName == null) {
            return R.error(401, "未登录或登录已过期");
        }
        
        List<TodoItemEntity> list = todoItemService.selectByUser(username, tableName);
        return R.ok().put("data", list);
    }

    /**
     * 根据状态获取待办事项
     */
    @RequestMapping("/list/{status}")
    public R listByStatus(@PathVariable("status") String status, HttpServletRequest request) {
        String username = (String) request.getSession().getAttribute("username");
        String tableName = (String) request.getSession().getAttribute("tableName");
        
        if (username == null || tableName == null) {
            return R.error(401, "未登录或登录已过期");
        }
        
        List<TodoItemEntity> list = todoItemService.selectByStatus(username, tableName, status);
        return R.ok().put("data", list);
    }

    /**
     * 统计待办事项数量
     */
    @RequestMapping("/count")
    public R count(HttpServletRequest request) {
        String username = (String) request.getSession().getAttribute("username");
        String tableName = (String) request.getSession().getAttribute("tableName");
        
        if (username == null || tableName == null) {
            return R.error(401, "未登录或登录已过期");
        }
        
        Map<String, Object> countMap = todoItemService.countByStatus(username, tableName);
        return R.ok().put("data", countMap);
    }

    /**
     * 信息
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id, HttpServletRequest request) {
        String username = (String) request.getSession().getAttribute("username");
        String tableName = (String) request.getSession().getAttribute("tableName");
        
        if (username == null || tableName == null) {
            return R.error(401, "未登录或登录已过期");
        }
        
        TodoItemEntity todoItem = todoItemService.selectById(id);
        if (todoItem == null || !todoItem.getUserId().equals(username) || !todoItem.getUserTable().equals(tableName)) {
            return R.error(403, "没有权限访问该待办事项");
        }
        
        return R.ok().put("data", todoItem);
    }

    /**
     * 保存
     */
    @PostMapping("/save")
    public R save(@RequestBody TodoItemEntity todoItem, HttpServletRequest request) {
        String username = (String) request.getSession().getAttribute("username");
        String tableName = (String) request.getSession().getAttribute("tableName");
        
        if (username == null || tableName == null) {
            return R.error(401, "未登录或登录已过期");
        }
        
        // 设置用户信息
        todoItem.setUserId(username);
        todoItem.setUserTable(tableName);
        
        boolean result = todoItemService.addTodoItem(todoItem);
        if (result) {
            return R.ok();
        } else {
            return R.error("保存失败");
        }
    }

    /**
     * 修改
     */
    @RequestMapping("/update")
    public R update(@RequestBody TodoItemEntity todoItem, HttpServletRequest request) {
        String username = (String) request.getSession().getAttribute("username");
        String tableName = (String) request.getSession().getAttribute("tableName");
        
        if (username == null || tableName == null) {
            return R.error(401, "未登录或登录已过期");
        }
        
        // 验证待办事项是否属于当前用户
        TodoItemEntity existingTodoItem = todoItemService.selectById(todoItem.getId());
        if (existingTodoItem == null || !existingTodoItem.getUserId().equals(username) || !existingTodoItem.getUserTable().equals(tableName)) {
            return R.error(403, "没有权限修改该待办事项");
        }
        
        // 保持用户信息不变
        todoItem.setUserId(username);
        todoItem.setUserTable(tableName);
        
        boolean result = todoItemService.updateTodoItem(todoItem);
        if (result) {
            return R.ok();
        } else {
            return R.error("修改失败");
        }
    }

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids, HttpServletRequest request) {
        String username = (String) request.getSession().getAttribute("username");
        String tableName = (String) request.getSession().getAttribute("tableName");
        
        if (username == null || tableName == null) {
            return R.error(401, "未登录或登录已过期");
        }
        
        // 验证并删除每个待办事项
        for (Long id : ids) {
            boolean result = todoItemService.deleteTodoItem(id, username, tableName);
            if (!result) {
                return R.error("删除失败，可能没有权限或待办事项不存在");
            }
        }
        
        return R.ok();
    }
} 