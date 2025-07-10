package com.interceptor;

import com.entity.AuditLogEntity;
import com.service.AuditLogService;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.Date;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Map;

/**
 * 系统审计日志拦截器
 * 
 * @author 
 * @email 
 * @date 2025-01-15
 */
@Component
public class AuditLogInterceptor implements HandlerInterceptor {
    
    @Autowired
    private AuditLogService auditLogService;
    
    private ObjectMapper objectMapper = new ObjectMapper();
    
    private static final String START_TIME_ATTR = "startTime";
    
    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) {
        // 记录请求开始时间
        request.setAttribute(START_TIME_ATTR, System.currentTimeMillis());
        return true;
    }
    
    @Override
    public void afterCompletion(HttpServletRequest request, HttpServletResponse response, Object handler, Exception ex) {
        try {
            // 只记录API请求，跳过静态资源
            String requestURI = request.getRequestURI();
            if (shouldSkipLogging(requestURI)) {
                return;
            }
            
            // 计算响应时间
            Long startTime = (Long) request.getAttribute(START_TIME_ATTR);
            long responseTime = startTime != null ? System.currentTimeMillis() - startTime : 0;
            
            // 创建审计日志实体
            AuditLogEntity auditLog = new AuditLogEntity();
            
            // 基础信息
            auditLog.setOperationType(request.getMethod());
            auditLog.setRequestUrl(requestURI);
            auditLog.setRequestMethod(request.getMethod());
            auditLog.setResponseTime(responseTime);
            auditLog.setResponseStatus(response.getStatus());
            auditLog.setIpAddress(getClientIpAddress(request));
            auditLog.setUserAgent(request.getHeader("User-Agent"));
            auditLog.setOperationTime(new Date());
            auditLog.setCreateTime(new Date());
            
            // 请求参数
            Map<String, String[]> parameterMap = request.getParameterMap();
            if (!parameterMap.isEmpty()) {
                auditLog.setRequestParams(objectMapper.writeValueAsString(parameterMap));
            }
            
            // 会话信息
            if (request.getSession(false) != null) {
                auditLog.setSessionId(request.getSession().getId());
            }
            
            // 操作结果
            if (response.getStatus() >= 200 && response.getStatus() < 300) {
                auditLog.setOperationResult("SUCCESS");
            } else if (response.getStatus() >= 400) {
                auditLog.setOperationResult("ERROR");
                if (ex != null) {
                    auditLog.setErrorMessage(ex.getMessage());
                }
            } else {
                auditLog.setOperationResult("UNKNOWN");
            }
            
            // 模块名称（从URL中提取）
            auditLog.setModuleName(extractModuleName(requestURI));
            
            // 操作描述
            auditLog.setOperationDesc(generateOperationDesc(request.getMethod(), requestURI));
            
            // 异步保存审计日志
            auditLogService.saveAuditLog(auditLog);
            
        } catch (Exception e) {
            // 记录日志失败不应该影响业务逻辑
            System.err.println("记录审计日志失败: " + e.getMessage());
        }
    }
    
    /**
     * 判断是否应该跳过日志记录
     */
    private boolean shouldSkipLogging(String requestURI) {
        return requestURI.contains("/static/") || 
               requestURI.contains("/css/") || 
               requestURI.contains("/js/") || 
               requestURI.contains("/images/") || 
               requestURI.contains("/favicon.ico") ||
               requestURI.contains("/data-analysis/") ||  // 跳过数据分析请求，避免循环干扰
               requestURI.endsWith(".css") ||
               requestURI.endsWith(".js") ||
               requestURI.endsWith(".png") ||
               requestURI.endsWith(".jpg") ||
               requestURI.endsWith(".gif") ||
               requestURI.endsWith(".ico");
    }
    
    /**
     * 获取客户端IP地址
     */
    private String getClientIpAddress(HttpServletRequest request) {
        String xForwardedFor = request.getHeader("X-Forwarded-For");
        if (xForwardedFor != null && !xForwardedFor.isEmpty() && !"unknown".equalsIgnoreCase(xForwardedFor)) {
            return xForwardedFor.split(",")[0].trim();
        }
        
        String xRealIp = request.getHeader("X-Real-IP");
        if (xRealIp != null && !xRealIp.isEmpty() && !"unknown".equalsIgnoreCase(xRealIp)) {
            return xRealIp;
        }
        
        return request.getRemoteAddr();
    }
    
    /**
     * 从URL中提取模块名称
     */
    private String extractModuleName(String requestURI) {
        if (requestURI.contains("/kechengxinxi")) {
            return "课程管理";
        } else if (requestURI.contains("/kechengzuoye")) {
            return "作业管理";
        } else if (requestURI.contains("/jiaoshi")) {
            return "教师管理";
        } else if (requestURI.contains("/xuesheng")) {
            return "学生管理";
        } else if (requestURI.contains("/xueshengchengji")) {
            return "成绩管理";
        } else if (requestURI.contains("/data-analysis")) {
            return "数据分析";
        } else if (requestURI.contains("/exampaper")) {
            return "考试管理";
        } else if (requestURI.contains("/users")) {
            return "用户管理";
        } else {
            return "系统模块";
        }
    }
    
    /**
     * 生成操作描述
     */
    private String generateOperationDesc(String method, String requestURI) {
        String module = extractModuleName(requestURI);
        
        switch (method.toUpperCase()) {
            case "GET":
                if (requestURI.contains("/list")) {
                    return "查询" + module + "列表";
                } else if (requestURI.contains("/info")) {
                    return "查看" + module + "详情";
                } else {
                    return "访问" + module;
                }
            case "POST":
                if (requestURI.contains("/save")) {
                    return "新增" + module;
                } else if (requestURI.contains("/login")) {
                    return "用户登录";
                } else {
                    return "操作" + module;
                }
            case "PUT":
                return "修改" + module;
            case "DELETE":
                return "删除" + module;
            default:
                return "操作" + module;
        }
    }
} 