package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.dao.UserRoleDao;
import com.entity.UserRoleEntity;
import com.service.UserRoleService;
import com.utils.PageUtils;
import com.utils.Query;

/**
 * 用户角色关联
 */
@Service("userRoleService")
public class UserRoleServiceImpl extends ServiceImpl<UserRoleDao, UserRoleEntity> implements UserRoleService {

    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<UserRoleEntity> page = this.selectPage(
                new Query<UserRoleEntity>(params).getPage(),
                new EntityWrapper<UserRoleEntity>()
        );
        return new PageUtils(page);
    }
} 