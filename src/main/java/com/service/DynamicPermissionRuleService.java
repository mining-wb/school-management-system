package com.service;

import com.baomidou.mybatisplus.service.IService;
import com.entity.DynamicPermissionRuleEntity;
import com.utils.PageUtils;

import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * 动态权限规则服务接口
 */
public interface DynamicPermissionRuleService extends IService<DynamicPermissionRuleEntity> {

    PageUtils queryPage(Map<String, Object> params);

    /**
     * 获取所有启用的规则
     */
    List<DynamicPermissionRuleEntity> getAllEnabledRules();

    /**
     * 根据规则类型获取启用的规则
     */
    List<DynamicPermissionRuleEntity> getEnabledRulesByType(String ruleType);

    /**
     * 根据条件计算用户的动态权限
     * @param userId 用户ID
     * @param context 上下文信息，用于规则匹配
     * @return 权限编码集合
     */
    Set<String> calculateUserDynamicPermissions(Long userId, Map<String, Object> context);

    /**
     * 创建动态权限规则
     */
    void createRule(DynamicPermissionRuleEntity rule);

    /**
     * 更新动态权限规则
     */
    void updateRule(DynamicPermissionRuleEntity rule);

    /**
     * 删除动态权限规则
     */
    void deleteRule(Long ruleId);

    /**
     * 启用/禁用规则
     */
    void toggleRuleStatus(Long ruleId, boolean enabled);
} 