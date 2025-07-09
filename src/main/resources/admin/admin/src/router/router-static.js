import Vue from 'vue';
//配置路由
import VueRouter from 'vue-router'
import storage from '@/utils/storage'
import { hasPermission } from '@/utils/permission'

Vue.use(VueRouter);
//1.创建组件
import Index from '@/views/index'
import Home from '@/views/home'
import Login from '@/views/login'
import Entry from '@/views/entry'
import NotFound from '@/views/404'
import UpdatePassword from '@/views/update-password'
import pay from '@/views/pay'
import register from '@/views/register'
import center from '@/views/center'
import adminexam from '@/views/modules/exampaperlist/exam'
import permissionTest from '@/views/permission-test'
    import news from '@/views/modules/news/list'
    import examfailrecord from '@/views/modules/examfailrecord/list'
    import kechengzuoye from '@/views/modules/kechengzuoye/list'
    import xueshengxuanke from '@/views/modules/xueshengxuanke/list'
    import xuesheng from '@/views/modules/xuesheng/list'
    import discusskechengzuoye from '@/views/modules/discusskechengzuoye/list'
    import examquestion from '@/views/modules/examquestion/list'
    import xueshengzuoye from '@/views/modules/xueshengzuoye/list'
    import jiaoshi from '@/views/modules/jiaoshi/list'
    import xueshengchengji from '@/views/modules/xueshengchengji/list'
    import exampaper from '@/views/modules/exampaper/list'
    import storeup from '@/views/modules/storeup/list'
    import discusskechengxinxi from '@/views/modules/discusskechengxinxi/list'
    import kechengxinxi from '@/views/modules/kechengxinxi/list'
    import config from '@/views/modules/config/list'
    import examrecord from '@/views/modules/examrecord/list'
import role from '@/views/modules/role/list'
import permission from '@/views/modules/permission/list'
import users from '@/views/modules/users/list'
import fenxi from '@/views/modules/fenxi/fenxi.vue'


//2.配置路由   注意：名字
const routes = [{
    path: '/index',
    component: Index,
    children: [{
      path: '',
      name: 'home',
      component: Home,
      meta: {icon:'', title:'center'}
    }, {
      path: 'updatePassword',
      name: 'updatePassword',
      component: UpdatePassword,
      meta: {icon:'', title:'updatePassword'}
    }, {
      path: 'pay',
      name: 'pay',
      component: pay,
      meta: {icon:'', title:'pay'}
    }
    ,{
        path: 'fenxi',
        name: 'fenxi',
        component: fenxi,
        meta: { requiresAuth: true, menu: 'fenxi' }
      }
    , {
      path: 'center',
      name: 'center',
      component: center,
      meta: {icon:'', title:'center'}
    }, {
      path: 'permission-test',
      name: 'permission-test',
      component: permissionTest,
      meta: {icon:'', title:'权限测试'}
    }
      ,{
	path: 'news',
        name: 'news',
        component: news,
        meta: { requiresAuth: true, menu: 'news' }
      }
      ,{
	path: 'examfailrecord',
        name: 'examfailrecord',
        component: examfailrecord,
        meta: { requiresAuth: true, menu: 'examfailrecord' }
      }
      ,{
	path: 'kechengzuoye',
        name: 'kechengzuoye',
        component: kechengzuoye,
        meta: { requiresAuth: true, menu: 'kechengzuoye' }
      }
      ,{
	path: 'xueshengxuanke',
        name: 'xueshengxuanke',
        component: xueshengxuanke,
        meta: { requiresAuth: true, menu: 'xueshengxuanke' }
      }
      ,{
	path: 'xuesheng',
        name: 'xuesheng',
        component: xuesheng,
        meta: { requiresAuth: true, menu: 'xuesheng' }
      }
      ,{
	path: 'discusskechengzuoye',
        name: 'discusskechengzuoye',
        component: discusskechengzuoye,
        meta: { requiresAuth: true, menu: 'discusskechengzuoye' }
      }
      ,{
	path: 'examquestion',
        name: 'examquestion',
        component: examquestion,
        meta: { requiresAuth: true, menu: 'examquestion' }
      }
      ,{
	path: 'xueshengzuoye',
        name: 'xueshengzuoye',
        component: xueshengzuoye,
        meta: { requiresAuth: true, menu: 'xueshengzuoye' }
      }
      ,{
	path: 'jiaoshi',
        name: 'jiaoshi',
        component: jiaoshi,
        meta: { requiresAuth: true, menu: 'jiaoshi' }
      }
      ,{
	path: 'xueshengchengji',
        name: 'xueshengchengji',
        component: xueshengchengji,
        meta: { requiresAuth: true, menu: 'xueshengchengji' }
      }
      ,{
	path: 'exampaper',
        name: 'exampaper',
        component: exampaper,
        meta: { requiresAuth: true, menu: 'exampaper' }
      }
      ,{
	path: 'storeup',
        name: 'storeup',
        component: storeup,
        meta: { requiresAuth: true, menu: 'storeup' }
      }
      ,{
	path: 'discusskechengxinxi',
        name: 'discusskechengxinxi',
        component: discusskechengxinxi,
        meta: { requiresAuth: true, menu: 'discusskechengxinxi' }
      }
      ,{
	path: 'kechengxinxi',
        name: 'kechengxinxi',
        component: kechengxinxi,
        meta: { requiresAuth: true, menu: 'kechengxinxi' }
      }
      ,{
	path: 'config',
        name: 'config',
        component: config,
        meta: { requiresAuth: true, menu: 'config' }
      }
      ,{
	path: 'examrecord',
        name: 'examrecord',
        component: examrecord,
        meta: { requiresAuth: true, menu: 'examrecord' }
      }
      ,{
	path: 'role',
        name: 'role',
        component: role,
        meta: { requiresAuth: true, menu: 'role' }
      }
      ,{
	path: 'permission',
        name: 'permission',
        component: permission,
        meta: { requiresAuth: true, menu: 'permission' }
      }
      ,{
	path: 'users',
        name: 'users',
        component: users,
        meta: { requiresAuth: true, menu: 'users' }
      }
    ]
  },
  {
    path: '/adminexam',
    name: 'adminexam',
    component: adminexam,
    meta: {icon:'', title:'adminexam', requiresAuth: true}
  },
  {
    path: '/login',
    name: 'login',
    component: Login,
    meta: {icon:'', title:'login'}
  },
  {
    path: '/register',
    name: 'register',
    component: register,
    meta: {icon:'', title:'register'}
  },
  {
    path: '/entry',
    name: 'entry',
    component: Entry,
    meta: {icon:'', title:'entry'}
  },
  {
    path: '/',
    redirect: '/entry'
  }, /*默认跳转路由*/
  {
    path: '*',
    component: NotFound
  }
]

//3.实例化VueRouter  注意：名字
const router = new VueRouter({
    routes
})

// 全局前置守卫 - 注释掉，因为permission.js中已经有路由守卫了
// router.beforeEach((to, from, next) => {
//     let token = storage.get("Token");
//     let role = storage.get("role") || storage.get("userTable");
    
//     // 不需要权限的路由
//     const publicPages = ['/login', '/register', '/entry'];
//     const authRequired = !publicPages.includes(to.path);
    
//     if (authRequired) {
//         if (!token) {
//             // 未登录，跳转到登录页
//             next('/login');
//             return;
//         }
        
//         if (to.meta.requiresAuth) {
//             // 检查是否有访问该菜单的权限
//             if (hasPermission(role, to.meta.menu)) {
//                 next();
//             } else {
//                 // 无权限访问，跳转到首页
//                 next('/index');
//             }
//         } else {
//             next();
//         }
//     } else {
//         next();
//     }
// });

export default router;
