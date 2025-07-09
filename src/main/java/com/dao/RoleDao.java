package com.dao;

import com.baomidou.mybatisplus.mapper.BaseMapper;
import com.entity.RoleEntity;
import org.apache.ibatis.annotations.Mapper;

/**
 * 角色DAO接口
 */
@Mapper
public interface RoleDao extends BaseMapper<RoleEntity> {
} 