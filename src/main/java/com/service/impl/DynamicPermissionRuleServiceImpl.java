package com.service.impl;

import com.alibaba.fastjson.JSON;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.dao.DynamicPermissionRuleDao;
import com.entity.DynamicPermissionRuleEntity;
import com.service.DynamicPermissionRuleService;
import com.utils.PageUtils;
import com.utils.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;

/**
 * 动态权限规则服务实现类
 */
@Service("dynamicPermissionRuleService")
public class DynamicPermissionRuleServiceImpl extends ServiceImpl<DynamicPermissionRuleDao, DynamicPermissionRuleEntity> implements DynamicPermissionRuleService {

    @Autowired
    private RedisTemplate<String, Object> redisTemplate;

    private static final String DYNAMIC_PERMISSIONS_CACHE_KEY = "dynamic_permissions:";
    private static final long CACHE_EXPIRE_TIME = 30; // 缓存过期时间（分钟）

    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<DynamicPermissionRuleEntity> page = this.selectPage(
                new Query<DynamicPermissionRuleEntity>(params).getPage(),
                new EntityWrapper<DynamicPermissionRuleEntity>()
        );
        return new PageUtils(page);
    }

    @Override
    public List<DynamicPermissionRuleEntity> getAllEnabledRules() {
        return baseMapper.findAllEnabledRules();
    }

    @Override
    public List<DynamicPermissionRuleEntity> getEnabledRulesByType(String ruleType) {
        return baseMapper.findEnabledRulesByType(ruleType);
    }

    @Override
    @SuppressWarnings("unchecked")
    public Set<String> calculateUserDynamicPermissions(Long userId, Map<String, Object> context) {
        String cacheKey = DYNAMIC_PERMISSIONS_CACHE_KEY + userId;
        
        // 尝试从缓存获取
        Object cachedPermissions = redisTemplate.opsForValue().get(cacheKey);
        if (cachedPermissions != null) {
            return new HashSet<>((Collection<String>) cachedPermissions);
        }

        Set<String> dynamicPermissions = new HashSet<>();
        List<DynamicPermissionRuleEntity> rules = getAllEnabledRules();

        for (DynamicPermissionRuleEntity rule : rules) {
            if (matchesRule(rule, context)) {
                dynamicPermissions.addAll(JSON.parseArray(rule.getPermissionCodes(), String.class));
            }
        }

        // 将结果存入缓存
        redisTemplate.opsForValue().set(cacheKey, dynamicPermissions, CACHE_EXPIRE_TIME, TimeUnit.MINUTES);

        return dynamicPermissions;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void createRule(DynamicPermissionRuleEntity rule) {
        rule.setCreatedTime(new Date());
        rule.setUpdatedTime(new Date());
        this.insert(rule);
        clearPermissionCache();
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void updateRule(DynamicPermissionRuleEntity rule) {
        rule.setUpdatedTime(new Date());
        this.updateById(rule);
        clearPermissionCache();
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void deleteRule(Long ruleId) {
        this.deleteById(ruleId);
        clearPermissionCache();
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void toggleRuleStatus(Long ruleId, boolean enabled) {
        DynamicPermissionRuleEntity rule = this.selectById(ruleId);
        if (rule != null) {
            rule.setEnabled(enabled);
            rule.setUpdatedTime(new Date());
            this.updateById(rule);
            clearPermissionCache();
        }
    }

    /**
     * 判断上下文是否匹配规则条件
     */
    private boolean matchesRule(DynamicPermissionRuleEntity rule, Map<String, Object> context) {
        Map<String, Object> conditions = JSON.parseObject(rule.getRuleCondition(), Map.class);
        
        for (Map.Entry<String, Object> condition : conditions.entrySet()) {
            Object contextValue = context.get(condition.getKey());
            if (contextValue == null || !contextValue.equals(condition.getValue())) {
                return false;
            }
        }
        
        return true;
    }

    /**
     * 清除权限缓存
     */
    private void clearPermissionCache() {
        Set<String> keys = redisTemplate.keys(DYNAMIC_PERMISSIONS_CACHE_KEY + "*");
        if (keys != null && !keys.isEmpty()) {
            redisTemplate.delete(keys);
        }
    }
} 