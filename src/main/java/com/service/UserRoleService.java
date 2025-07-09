package com.service;

import com.baomidou.mybatisplus.service.IService;
import com.entity.UserRoleEntity;
import com.utils.PageUtils;

import java.util.Map;

/**
 * 用户角色关联
 */
public interface UserRoleService extends IService<UserRoleEntity> {

    PageUtils queryPage(Map<String, Object> params);
} 