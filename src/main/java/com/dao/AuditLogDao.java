package com.dao;

import com.entity.AuditLogEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
 * 系统审计日志DAO接口
 * 
 * @author 
 * @email 
 * @date 2025-01-15
 */
@Mapper
public interface AuditLogDao extends BaseMapper<AuditLogEntity> {
    
} 