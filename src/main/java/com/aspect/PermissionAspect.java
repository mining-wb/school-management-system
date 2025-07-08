package com.aspect;

import com.annotation.Logical;
import com.annotation.RequiresPermissions;
import com.entity.EIException;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.reflect.MethodSignature;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import javax.servlet.http.HttpServletRequest;
import java.util.Arrays;
import java.util.Set;

/**
 * 权限检查切面
 */
@Aspect
@Component
public class PermissionAspect {

    @Around("@annotation(com.annotation.RequiresPermissions)")
    public Object checkPermission(ProceedingJoinPoint point) throws Throwable {
        MethodSignature signature = (MethodSignature) point.getSignature();
        RequiresPermissions requiresPermissions = signature.getMethod().getAnnotation(RequiresPermissions.class);
        
        if (requiresPermissions == null) {
            return point.proceed();
        }

        // 获取当前请求
        HttpServletRequest request = ((ServletRequestAttributes) RequestContextHolder.getRequestAttributes()).getRequest();
        
        // 获取用户角色权限
        String role = (String) request.getSession().getAttribute("role");
        if (role == null) {
            throw new EIException("未登录或会话已过期", 401);
        }

        // 获取动态权限
        @SuppressWarnings("unchecked")
        Set<String> dynamicPermissions = (Set<String>) request.getSession().getAttribute("dynamicPermissions");
        
        // 所需权限
        String[] requiredPermissions = requiresPermissions.value();
        Logical logical = requiresPermissions.logical();
        boolean checkDynamic = requiresPermissions.checkDynamic();
        
        // 权限检查
        boolean hasPermission = false;
        if (logical == Logical.AND) {
            // 需要满足所有权限
            hasPermission = Arrays.stream(requiredPermissions).allMatch(permission -> 
                checkPermission(permission, role, dynamicPermissions, checkDynamic));
        } else {
            // 满足任一权限即可
            hasPermission = Arrays.stream(requiredPermissions).anyMatch(permission -> 
                checkPermission(permission, role, dynamicPermissions, checkDynamic));
        }

        if (!hasPermission) {
            throw new EIException("没有操作权限", 403);
        }

        return point.proceed();
    }

    /**
     * 检查单个权限
     */
    private boolean checkPermission(String permission, String role, Set<String> dynamicPermissions, boolean checkDynamic) {
        // 系统管理员默认拥有所有权限
        if ("管理员".equals(role)) {
            return true;
        }

        // 检查动态权限
        if (checkDynamic && dynamicPermissions != null && dynamicPermissions.contains(permission)) {
            return true;
        }

        // TODO: 检查静态权限（从数据库或缓存中获取角色的权限列表）
        return false;
    }
} 