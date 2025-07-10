// 权限配置
export const rolePermissions = {
  // 超级管理员
  'SUPER_ADMIN': {
    menus: ['*'], // 所有菜单
    operations: ['*'] // 所有操作
  },
  'users': {
    menus: ['*'], // 所有菜单
    operations: ['*'] // 所有操作
  },
  // 系统管理员
  'SYSTEM_ADMIN': {
    menus: [
      'config',
      'jiaoshi',
      'xuesheng',
      'kechengxinxi',
      'examquestion',
      'exampaper',
      'users',
      'role',
      'permission',
      'fenxi',
      'news'
    ],
    operations: ['view', 'add', 'edit', 'delete']
  },
  // 管理员（兼容旧的角色名称）
  '管理员': {
    menus: ['*'], // 所有菜单
    operations: ['*'] // 所有操作
  },
  // 院系管理员
  'DEPT_ADMIN': {
    menus: [
      'jiaoshi',
      'xuesheng',
      'kechengxinxi',
      'kechengzuoye',
      'xueshengxuanke',
      'xueshengzuoye',
      'xueshengchengji',
      'config',
      'news'
    ],
    operations: ['view', 'add', 'edit', 'delete']
  },
  // 教师
  'TEACHER': {
    menus: [
      'kechengxinxi',
      'kechengzuoye',
      'discusskechengxinxi',
      'discusskechengzuoye',
      'xueshengxuanke',
      'xueshengzuoye',
      'xueshengchengji',
      'exampaper',
      'examquestion',
      'examrecord',
      'examfailrecord',
      'jiaoshi',
      'xuesheng'
    ],
    operations: ['view', 'add', 'edit', 'delete']
  },
  'jiaoshi': {
    menus: [
      'kechengxinxi',
      'kechengzuoye',
      'discusskechengxinxi',
      'discusskechengzuoye',
      'xueshengxuanke',
      'xueshengzuoye',
      'xueshengchengji',
      'exampaper',
      'examquestion',
      'examrecord',
      'examfailrecord',
      'jiaoshi',
      'xuesheng'
    ],
    operations: ['view', 'add', 'edit', 'delete']
  },
  '教师': {
    menus: [
      'kechengxinxi',
      'kechengzuoye',
      'discusskechengxinxi',
      'discusskechengzuoye',
      'xueshengxuanke',
      'xueshengzuoye',
      'xueshengchengji',
      'exampaper',
      'examquestion',
      'examrecord',
      'examfailrecord',
      'jiaoshi',
      'xuesheng'
    ],
    operations: ['view', 'add', 'edit', 'delete']
  },
  // 学生
  'xuesheng': {
    menus: [
      'xueshengxuanke',
      'kechengxinxi',
      'kechengzuoye',
      'xueshengzuoye',
      'xueshengchengji',
      'examrecord',
      'examfailrecord',
      'storeup'
    ],
    operations: ['view', 'submit']
  },
  '学生': {
    menus: [
      'xueshengxuanke',
      'kechengxinxi',
      'kechengzuoye',
      'xueshengzuoye',
      'xueshengchengji',
      'examrecord',
      'examfailrecord',
      'storeup'
    ],
    operations: ['view', 'submit']
  }
}

// 检查权限方法
export function hasPermission(role, menu, operation) {
  // 如果是超级管理员，直接返回true
  if (role === 'SUPER_ADMIN' || role === 'users' || role === '管理员' || role === 'admin') {
    return true;
  }

  // 处理教师角色的多种可能值
  const teacherRoles = ['TEACHER', 'jiaoshi', '教师'];
  if (teacherRoles.includes(role)) {
    const teacherPermissions = rolePermissions['TEACHER'];
    // 检查菜单权限
    if (menu && !teacherPermissions.menus.includes(menu)) {
      return false;
    }
    // 检查操作权限
    if (operation && !teacherPermissions.operations.includes(operation) && !teacherPermissions.operations.includes('*')) {
      return false;
    }
    return true;
  }

  if (!role || !rolePermissions[role]) {
    return false;
  }
  
  const permissions = rolePermissions[role];
  
  // 检查是否有所有权限
  if (permissions.menus.includes('*')) {
    return true;
  }
  
  // 检查菜单权限
  if (menu && !permissions.menus.includes(menu)) {
    return false;
  }
  
  // 检查操作权限
  if (operation && !permissions.operations.includes(operation) && !permissions.operations.includes('*')) {
    return false;
  }
  
  return true;
}

// 获取角色可访问的菜单列表
export function getAccessibleMenus(role) {
  if (!role || !rolePermissions[role]) {
    return [];
  }
  
  if (rolePermissions[role].menus.includes('*')) {
    return Object.keys(rolePermissions).reduce((acc, curr) => {
      if (Array.isArray(rolePermissions[curr].menus)) {
        acc.push(...rolePermissions[curr].menus);
      }
      return acc;
    }, []);
  }
  
  return rolePermissions[role].menus;
} 