package com.dao;

import com.baomidou.mybatisplus.mapper.BaseMapper;
import com.entity.PermissionEntity;
import org.apache.ibatis.annotations.Mapper;

/**
 * 权限DAO接口
 */
@Mapper
public interface PermissionDao extends BaseMapper<PermissionEntity> {
} 