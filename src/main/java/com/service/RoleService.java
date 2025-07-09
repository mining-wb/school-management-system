package com.service;

import com.baomidou.mybatisplus.service.IService;
import com.entity.RoleEntity;
import com.utils.PageUtils;

import java.util.Map;

/**
 * 角色服务接口
 */
public interface RoleService extends IService<RoleEntity> {

    /**
     * 分页查询
     */
    PageUtils queryPage(Map<String, Object> params);
} 