import router from './router/router-static'
import storage from '@/utils/storage'
import { hasPermission } from '@/utils/permission'

// 路由守卫
router.beforeEach((to, from, next) => {
  // 登录页面和入口页面不需要验证
  if (to.path === '/login' || to.path === '/register' || to.path === '/entry') {
    next()
    return
  }

  // 获取token
  const token = storage.get('Token')
  if (!token) {
    next('/login')
    return
  }

  // 获取用户信息和角色
  const role = storage.get('role')
  const userInfo = storage.get('userInfo')

  // 个人中心页面对所有登录用户开放
  if (to.path === '/index/center' || to.name === 'center') {
    next()
    return
  }

  // 如果路由需要权限验证
  if (to.meta.requiresAuth) {
    // 检查是否有权限访问该菜单
    if (to.meta.menu && !hasPermission(role, to.meta.menu)) {
      next('/404')
      return
    }
  }

  next()
}) 