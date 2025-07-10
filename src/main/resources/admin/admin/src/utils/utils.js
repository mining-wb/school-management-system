import storage from './storage';
import menu from './menu';
import http from './http';

/**
 * 刷新用户权限
 */
export function refreshPermissions() {
    const sessionTable = storage.get('sessionTable');
    if (!sessionTable) {
        console.error('未找到用户类型信息');
        return Promise.reject('未找到用户类型信息');
    }
    
    return http({
        url: `${sessionTable}/permissions`,
        method: 'get'
    }).then(({ data }) => {
        if (data && data.code === 0 && data.permissions) {
            storage.set('permissions', data.permissions);
            return data.permissions;
        } else {
            console.error('获取权限失败:', data);
            return [];
        }
    }).catch(error => {
        console.error('刷新权限出错:', error);
        return [];
    });
}

/**
 * 是否有权限
 * @param {*} tableName
 * @param {*} key
 */
export function isAuth(tableName, key) {
    // 获取后端权限列表
    let permissions = storage.get('permissions') || [];
    
    // 如果权限列表为空，返回false
    if (!permissions || permissions.length === 0) {
        return false;
    }
    
    // 权限映射表：前端权限标识 -> 后端权限编码
    const permissionMap = {
        // 课程管理
        'kechengxinxi': {
            '查看': 'course:view',
            '新增': 'course:add',
            '修改': 'course:edit',
            '删除': 'course:delete',
            '管理': 'course:manage'
        },
        // 作业管理
        'kechengzuoye': {
            '查看': 'homework:view',
            '新增': 'homework:add',
            '修改': 'homework:edit',
            '删除': 'homework:delete',
            '管理': 'homework:manage'
        },
        // 课程评论管理
        'discusskechengxinxi': {
            '查看': 'comment:view',
            '新增': 'comment:add',
            '修改': 'comment:edit',
            '删除': 'comment:delete',
            '回复': 'comment:reply',
            '管理': 'comment:manage'
        },
        // 作业评论管理
        'discusskechengzuoye': {
            '查看': 'comment:view',
            '新增': 'comment:add',
            '修改': 'comment:edit',
            '删除': 'comment:delete',
            '回复': 'comment:reply',
            '管理': 'comment:manage'
        },
        // 试卷管理
        'exampaper': {
            '查看': 'exam:view',
            '新增': 'exam:add',
            '修改': 'exam:edit',
            '删除': 'exam:delete',
            '管理': 'exam:manage'
        },
        // 成绩管理
        'xueshengchengji': {
            '查看': 'grade:view',
            '新增': 'grade:add',
            '修改': 'grade:edit',
            '删除': 'grade:delete',
            '管理': 'grade:manage'
        },
        // 学生选课
        'xueshengxuanke': {
            '查看': 'course:select:view',
            '选课': 'course:select:add',
            '退课': 'course:select:cancel',
            '管理': 'course:select'
        },
        // 学生作业
        'xueshengzuoye': {
            '查看': 'homework:view',
            '提交': 'homework:submit',
            '管理': 'homework:manage'
        },
        // 考试记录
        'examrecord': {
            '查看': 'exam:view',
            '参加': 'exam:take',
            '提交': 'exam:submit'
        },
        // 错题本
        'examfailrecord': {
            '查看': 'exam:view'
        },
        // 收藏管理
        'storeup': {
            '查看': 'storeup:view',
            '收藏': 'storeup:add',
            '删除': 'storeup:delete'
        },
        // 用户管理
        'users': {
            '查看': 'user:view',
            '新增': 'user:add',
            '修改': 'user:edit',
            '删除': 'user:delete',
            '管理': 'user:manage'
        },
        // 角色管理
        'role': {
            '查看': 'role:view',
            '新增': 'role:add',
            '修改': 'role:edit',
            '删除': 'role:delete',
            '管理': 'role:manage'
        },
        // 权限管理
        'permission': {
            '查看': 'permission:view',
            '新增': 'permission:add',
            '修改': 'permission:edit',
            '删除': 'permission:delete',
            '管理': 'permission:manage'
        },
        // 数据监控分析
        'fenxi': {
            '查看': 'data:view',
            '分析': 'data:analyze',
            '导出': 'data:export',
            '管理': 'data:manage'
        },
        // 系统配置
        'config': {
            '查看': 'config:view',
            '修改': 'config:edit',
            '管理': 'config:manage'
        },
        // 公告管理
        'news': {
            '查看': 'news:view',
            '新增': 'news:add',
            '修改': 'news:edit',
            '删除': 'news:delete',
            '管理': 'news:manage'
        },
        // 教师管理
        'jiaoshi': {
            '查看': 'teacher:view',
            '新增': 'teacher:add',
            '修改': 'teacher:edit',
            '删除': 'teacher:delete',
            '管理': 'teacher:manage'
        },
        // 学生管理
        'xuesheng': {
            '查看': 'student:view',
            '新增': 'student:add',
            '修改': 'student:edit',
            '删除': 'student:delete',
            '管理': 'student:manage'
        },
        // 试题管理
        'examquestion': {
            '查看': 'question:view',
            '新增': 'question:add',
            '修改': 'question:edit',
            '删除': 'question:delete',
            '管理': 'question:manage'
        }
    };
    
    // 检查是否有对应的权限映射
    if (permissionMap[tableName] && permissionMap[tableName][key]) {
        const requiredPermission = permissionMap[tableName][key];
        return permissions.includes(requiredPermission);
    }
    
    // 如果没有找到映射，尝试直接匹配权限编码
    const directPermission = `${tableName}:${key}`;
    if (permissions.includes(directPermission)) {
        return true;
    }
    
    // 检查是否有管理权限（管理权限包含所有操作）
    const managePermission = `${tableName}:manage`;
    if (permissions.includes(managePermission)) {
        return true;
    }
    
    // 检查是否有系统管理权限
    if (permissions.includes('system:manage')) {
        return true;
    }
    
    // 兼容旧版本：检查角色
    let role = storage.get("role");
    if (!role) {
        role = '管理员';
    }
    
    // 超级管理员拥有所有权限
    if (role === 'SUPER_ADMIN' || role === 'users' || role === '管理员') {
        return true;
    }
    
    // 如果都没有匹配，返回false
    return false;
}

/**
 *  * 获取当前时间（yyyy-MM-dd hh:mm:ss）
 *   */
export function getCurDateTime() {
    let currentTime = new Date(),
    year = currentTime.getFullYear(),
    month = currentTime.getMonth() + 1 < 10 ? '0' + (currentTime.getMonth() + 1) : currentTime.getMonth() + 1,
    day = currentTime.getDate() < 10 ? '0' + currentTime.getDate() : currentTime.getDate(),
    hour = currentTime.getHours(),
    minute = currentTime.getMinutes(),
    second = currentTime.getSeconds();
    return year + "-" + month + "-" + day + " " +hour +":" +minute+":"+second;
}

/**
 *  * 获取当前日期（yyyy-MM-dd）
 *   */
export function getCurDate() {
    let currentTime = new Date(),
    year = currentTime.getFullYear(),
    month = currentTime.getMonth() + 1 < 10 ? '0' + (currentTime.getMonth() + 1) : currentTime.getMonth() + 1,
    day = currentTime.getDate() < 10 ? '0' + currentTime.getDate() : currentTime.getDate();
    return year + "-" + month + "-" + day;
}
