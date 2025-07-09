package com.dao;

import com.baomidou.mybatisplus.mapper.BaseMapper;
import com.entity.RolePermissionEntity;
import org.apache.ibatis.annotations.Mapper;

/**
 * 角色权限关联
 */
@Mapper
public interface RolePermissionDao extends BaseMapper<RolePermissionEntity> {
	
} 