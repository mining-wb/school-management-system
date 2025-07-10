package com.service.impl;

import com.entity.AuditLogEntity;
import com.dao.AuditLogDao;
import com.service.AuditLogService;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

/**
 * 系统审计日志服务实现类
 * 
 * @author 
 * @email 
 * @date 2025-01-15
 */
@Service
public class AuditLogServiceImpl extends ServiceImpl<AuditLogDao, AuditLogEntity> implements AuditLogService {
    
    @Override
    public void saveAuditLog(AuditLogEntity auditLog) {
        try {
            this.insert(auditLog);
        } catch (Exception e) {
            // 记录日志失败不应该影响业务逻辑
            System.err.println("保存审计日志失败: " + e.getMessage());
        }
    }
    
} 