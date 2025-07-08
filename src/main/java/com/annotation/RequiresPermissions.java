package com.annotation;

import java.lang.annotation.*;

/**
 * 权限检查注解
 */
@Target({ElementType.TYPE, ElementType.METHOD})
@Retention(RetentionPolicy.RUNTIME)
@Documented
public @interface RequiresPermissions {
    /**
     * 需要的权限编码
     */
    String[] value();

    /**
     * 逻辑类型：AND | OR
     * AND: 需要满足所有权限
     * OR: 满足任一权限即可
     */
    Logical logical() default Logical.AND;

    /**
     * 是否检查动态权限
     */
    boolean checkDynamic() default true;
} 