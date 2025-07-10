package com.service;

import com.entity.AuditLogEntity;
import com.baomidou.mybatisplus.service.IService;

/**
 * 系统审计日志服务接口
 * 
 * @author 
 * @email 
 * @date 2025-01-15
 */
public interface AuditLogService extends IService<AuditLogEntity> {
    
    /**
     * 记录系统操作日志
     * 
     * @param auditLog 日志实体
     */
    void saveAuditLog(AuditLogEntity auditLog);
    
} 