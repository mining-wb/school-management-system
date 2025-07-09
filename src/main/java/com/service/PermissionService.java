package com.service;

import com.baomidou.mybatisplus.service.IService;
import com.entity.PermissionEntity;
import com.utils.PageUtils;

import java.util.Map;

/**
 * 权限服务接口
 */
public interface PermissionService extends IService<PermissionEntity> {

    /**
     * 分页查询
     */
    PageUtils queryPage(Map<String, Object> params);
} 