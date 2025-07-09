package com.dao;

import com.baomidou.mybatisplus.mapper.BaseMapper;
import com.entity.UserRoleEntity;
import org.apache.ibatis.annotations.Mapper;

/**
 * 用户角色关联
 */
@Mapper
public interface UserRoleDao extends BaseMapper<UserRoleEntity> {
	
} 