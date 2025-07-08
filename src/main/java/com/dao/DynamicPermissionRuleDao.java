package com.dao;

import com.baomidou.mybatisplus.mapper.BaseMapper;
import com.entity.DynamicPermissionRuleEntity;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

/**
 * 动态权限规则DAO接口
 */
@Mapper
public interface DynamicPermissionRuleDao extends BaseMapper<DynamicPermissionRuleEntity> {
    
    /**
     * 获取所有启用的规则，按优先级排序
     */
    @Select("SELECT * FROM dynamic_permission_rule WHERE enabled = 1 ORDER BY priority DESC")
    List<DynamicPermissionRuleEntity> findAllEnabledRules();

    /**
     * 根据规则类型获取启用的规则
     */
    @Select("SELECT * FROM dynamic_permission_rule WHERE rule_type = #{ruleType} AND enabled = 1 ORDER BY priority DESC")
    List<DynamicPermissionRuleEntity> findEnabledRulesByType(@Param("ruleType") String ruleType);
} 