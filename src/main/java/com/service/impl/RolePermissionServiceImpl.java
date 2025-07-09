package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.dao.RolePermissionDao;
import com.entity.RolePermissionEntity;
import com.service.RolePermissionService;
import com.utils.PageUtils;
import com.utils.Query;

/**
 * 角色权限关联
 */
@Service("rolePermissionService")
public class RolePermissionServiceImpl extends ServiceImpl<RolePermissionDao, RolePermissionEntity> implements RolePermissionService {

    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<RolePermissionEntity> page = this.selectPage(
                new Query<RolePermissionEntity>(params).getPage(),
                new EntityWrapper<RolePermissionEntity>()
        );
        return new PageUtils(page);
    }
} 