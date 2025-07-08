package com.controller;

import com.entity.DynamicPermissionRuleEntity;
import com.service.DynamicPermissionRuleService;
import com.utils.PageUtils;
import com.utils.R;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Arrays;
import java.util.Map;

/**
 * 动态权限规则控制器
 */
@RestController
@RequestMapping("/dynamic/permission/rule")
public class DynamicPermissionRuleController {
    @Autowired
    private DynamicPermissionRuleService dynamicPermissionRuleService;

    /**
     * 列表
     */
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params){
        PageUtils page = dynamicPermissionRuleService.queryPage(params);
        return R.ok().put("page", page);
    }

    /**
     * 获取所有启用的规则
     */
    @GetMapping("/enabled")
    public R getEnabledRules(){
        return R.ok().put("data", dynamicPermissionRuleService.getAllEnabledRules());
    }

    /**
     * 根据类型获取规则
     */
    @GetMapping("/type/{ruleType}")
    public R getRulesByType(@PathVariable("ruleType") String ruleType){
        return R.ok().put("data", dynamicPermissionRuleService.getEnabledRulesByType(ruleType));
    }

    /**
     * 信息
     */
    @GetMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        DynamicPermissionRuleEntity rule = dynamicPermissionRuleService.selectById(id);
        return R.ok().put("rule", rule);
    }

    /**
     * 保存
     */
    @PostMapping("/save")
    public R save(@RequestBody DynamicPermissionRuleEntity rule){
        dynamicPermissionRuleService.createRule(rule);
        return R.ok();
    }

    /**
     * 修改
     */
    @PostMapping("/update")
    public R update(@RequestBody DynamicPermissionRuleEntity rule){
        dynamicPermissionRuleService.updateRule(rule);
        return R.ok();
    }

    /**
     * 删除
     */
    @PostMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        Arrays.asList(ids).forEach(id -> dynamicPermissionRuleService.deleteRule(id));
        return R.ok();
    }

    /**
     * 启用/禁用规则
     */
    @PostMapping("/toggle/{id}")
    public R toggleStatus(@PathVariable("id") Long id, @RequestParam("enabled") boolean enabled){
        dynamicPermissionRuleService.toggleRuleStatus(id, enabled);
        return R.ok();
    }

    /**
     * 计算用户动态权限
     */
    @PostMapping("/calculate/{userId}")
    public R calculatePermissions(@PathVariable("userId") Long userId, @RequestBody Map<String, Object> context){
        return R.ok().put("permissions", dynamicPermissionRuleService.calculateUserDynamicPermissions(userId, context));
    }
} 