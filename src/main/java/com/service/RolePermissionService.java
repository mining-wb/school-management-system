package com.service;

import com.baomidou.mybatisplus.service.IService;
import com.entity.RolePermissionEntity;
import com.utils.PageUtils;

import java.util.Map;

/**
 * 角色权限关联
 */
public interface RolePermissionService extends IService<RolePermissionEntity> {

    PageUtils queryPage(Map<String, Object> params);
} 