<template>
  <div class="sidebar-container" :class="{'is-collapse': isCollapse}">
    <!-- Logo区域 -->
    <div class="logo-container">
      <img src="../../../../../front/front/img/logo.png" class="logo-img" alt="Logo">
      <span class="logo-text">教育管理平台</span>
    </div>

    <!-- 导航菜单 -->
    <el-scrollbar wrap-class="scrollbar-wrapper">
      <el-menu
        :default-active="activeIndex"
        class="sidebar-menu"
        :collapse="isCollapse"
        background-color="#304156"
        text-color="#fff"
        active-text-color="#409EFF">
        
        <!-- 首页 -->
        <el-menu-item index="/index" @click="gotoHome">
          <i class="el-icon-s-home"></i>
          <span slot="title">首页</span>
        </el-menu-item>

        <!-- 个人中心 -->
        <el-menu-item index="/index/center" @click="gotoCenter">
          <i class="el-icon-user"></i>
          <span slot="title">个人中心</span>
        </el-menu-item>

        <!-- 动态生成的菜单项 -->
        <template v-for="menu in filteredMenus">
          <!-- 带子菜单的导航项 -->
          <el-submenu v-if="menu.children && menu.children.length > 0" 
                     :index="getMenuPath(menu.url)" 
                     :key="'submenu-' + menu.menuId">
            <template slot="title">
              <i :class="menu.icon || 'el-icon-folder'"></i>
              <span>{{ menu.name }}</span>
            </template>
            
            <el-menu-item v-for="child in menu.children"
                         :key="child.menuId"
                         :index="getMenuPath(child.url)"
                         @click="goto(child.url)">
              <i :class="child.icon || 'el-icon-document'"></i>
              <span>{{ child.name }}</span>
            </el-menu-item>
          </el-submenu>

          <!-- 无子菜单的导航项 -->
          <el-menu-item v-else
                       :index="getMenuPath(menu.url)"
                       :key="'item-' + menu.menuId"
                       @click="goto(menu.url)">
            <i :class="menu.icon || 'el-icon-document'"></i>
            <span slot="title">{{ menu.name }}</span>
          </el-menu-item>
        </template>
      </el-menu>
    </el-scrollbar>

    <!-- 折叠按钮 -->
    <div class="collapse-btn" @click="toggleCollapse">
      <i :class="isCollapse ? 'el-icon-s-unfold' : 'el-icon-s-fold'"></i>
    </div>
  </div>
</template>

<script>
import { hasPermission } from '@/utils/permission'

export default {
  data() {
    return {
      activeIndex: '/index',
      isCollapse: false,
      menus: [],
      userRole: '',
      userTable: '',
      permissions: []
    }
  },
  computed: {
    // 根据用户权限筛选菜单
    filteredMenus() {
      return this.menus.filter(menu => {
        // 检查用户是否有权限访问这个菜单
        return this.hasMenuPermission(menu)
      })
    }
  },
  created() {
    this.initUserInfo()
    // 延迟获取菜单，确保用户信息已经设置
    this.$nextTick(() => {
      setTimeout(() => {
        this.getMenuList()
      }, 100)
    })
  },
  mounted() {
    // 设置初始激活状态
    this.updateActiveIndex()
  },
  watch: {
    // 监听路由变化
    '$route'(to, from) {
      this.updateActiveIndex()
    }
  },
  methods: {
    // 初始化用户信息
    initUserInfo() {
      this.userRole = this.$storage.get('role') || ''
      this.userTable = this.$storage.get('userTable') || this.$storage.get('sessionTable') || ''
      this.permissions = this.$storage.get('permissions') || []
      
      console.log('用户角色:', this.userRole)
      console.log('用户表:', this.userTable)
      console.log('用户权限:', this.permissions)
    },
    
    // 检查菜单权限
    hasMenuPermission(menu) {
      // 如果是超级管理员，显示所有菜单
      if (this.userRole === 'SUPER_ADMIN' || this.userRole === 'users' || this.userRole === '管理员' || this.userTable === 'users') {
        return true
      }
      
      // 根据菜单的url判断权限
      const menuUrl = menu.url
      if (!menuUrl) return false
      
      // 使用权限检查函数
      const hasAuth = hasPermission(this.userRole, menuUrl)
      if (hasAuth) {
        return true
      }
      
      // 针对不同角色的特定菜单权限
      if (this.userRole === 'TEACHER' || this.userRole === 'jiaoshi' || this.userRole === '教师' || this.userTable === 'jiaoshi') {
        // 教师权限菜单
        const teacherMenus = [
          'kechengxinxi',      // 课程管理
          'kechengzuoye',      // 作业管理
          'discusskechengxinxi', // 课程评论
          'discusskechengzuoye', // 作业评论
          'xueshengxuanke',    // 学生选课
          'xueshengzuoye',     // 学生作业
          'xueshengchengji',   // 学生成绩
          'exampaper',         // 试卷管理
          'examquestion',      // 试题管理
          'examrecord',        // 考试记录
          'examfailrecord'     // 错题本
        ]
        return teacherMenus.includes(menuUrl)
      }
      
      if (this.userRole === 'STUDENT' || this.userRole === 'xuesheng' || this.userRole === '学生' || this.userTable === 'xuesheng') {
        // 学生权限菜单
        const studentMenus = [
          'kechengxinxi',      // 查看课程
          'kechengzuoye',      // 查看作业
          'xueshengxuanke',    // 学生选课
          'xueshengzuoye',     // 学生作业
          'xueshengchengji',   // 学生成绩
          'examrecord',        // 考试记录
          'examfailrecord',    // 错题本
          'storeup'            // 收藏管理
        ]
        return studentMenus.includes(menuUrl)
      }
      
      return false
    },
    
    async getMenuList(retryCount = 0) {
      try {
        // 获取菜单列表的逻辑
        let response = await this.$http.get('menu/list')
        console.log('菜单数据:', response.data)
        this.menus = response.data.data || []
        
        // 如果菜单为空且重试次数少于3次，则重试
        if (this.menus.length === 0 && retryCount < 3) {
          console.log('菜单为空，正在重试...', retryCount + 1)
          setTimeout(() => {
            this.getMenuList(retryCount + 1)
          }, 500)
        }
      } catch (error) {
        console.error('获取菜单失败:', error)
        this.menus = []
        
        // 如果获取失败且重试次数少于3次，则重试
        if (retryCount < 3) {
          console.log('获取菜单失败，正在重试...', retryCount + 1)
          setTimeout(() => {
            this.getMenuList(retryCount + 1)
          }, 1000)
        }
      }
    },
    
    goto(url) {
      // 确保路由路径正确
      const fullPath = url.startsWith('/') ? url : `/index/${url}`
      console.log('跳转到:', fullPath)
      this.$router.push(fullPath)
      // 不需要手动设置 activeIndex，路由变化时会自动更新
    },
    
    // 更新激活状态
    updateActiveIndex() {
      const currentPath = this.$route.path
      console.log('当前路径:', currentPath)
      this.activeIndex = currentPath
    },
    
    // 跳转到首页
    gotoHome() {
      this.$router.push('/index')
    },
    
    // 跳转到个人中心
    gotoCenter() {
      this.$router.push('/index/center')
    },
    
    // 获取菜单项的完整路径
    getMenuPath(url) {
      if (!url) return ''
      // 如果URL已经是完整路径，直接返回
      if (url.startsWith('/')) {
        return url
      }
      // 否则添加前缀
      return `/index/${url}`
    },
    
    toggleCollapse() {
      this.isCollapse = !this.isCollapse
      this.$emit('collapse-change', this.isCollapse)
    }
  }
}
</script>

<style lang="scss" scoped>
.sidebar-container {
  width: 240px;
  height: 100%;
  background-color: #304156;
  position: relative;
  transition: width 0.3s;
  display: flex;
  flex-direction: column;
  overflow: hidden;
  
  .logo-container {
    height: 60px;
    padding: 10px;
    display: flex;
    align-items: center;
    background: #2b3648;
    
    .logo-img {
      width: 40px;
      height: 40px;
      margin-right: 10px;
      transition: all 0.3s;
    }
    
    .logo-text {
      color: #fff;
      font-size: 18px;
      font-weight: 600;
      white-space: nowrap;
      opacity: 1;
      transition: opacity 0.3s;
    }
  }
  
  .sidebar-menu {
    border: none;
    
    &:not(.el-menu--collapse) {
      width: 240px;
    }
    
    .el-menu-item, .el-submenu__title {
      height: 50px;
      line-height: 50px;
      padding: 0 20px !important;
      
      &:hover {
        background-color: #263445 !important;
      }
      
      i {
        margin-right: 10px;
        font-size: 18px;
        transition: all 0.3s;
      }
    }
    
    .el-menu-item.is-active {
      background-color: #263445 !important;
      border-right: 3px solid #409EFF;
      
      &::before {
        content: '';
        position: absolute;
        left: 0;
        top: 0;
        bottom: 0;
        width: 3px;
        background: #409EFF;
        transition: all 0.3s;
      }
    }
  }
  
  .collapse-btn {
    position: absolute;
    bottom: 20px;
    left: 50%;
    transform: translateX(-50%);
    width: 40px;
    height: 40px;
    line-height: 40px;
    text-align: center;
    background: #263445;
    color: #fff;
    border-radius: 50%;
    cursor: pointer;
    transition: all 0.3s;
    
    &:hover {
      background: #409EFF;
    }
    
    i {
      font-size: 20px;
    }
  }
}

/* 滚动条样式 */
.scrollbar-wrapper {
  flex: 1;
  overflow: hidden;
  
  .el-scrollbar__wrap {
    overflow-x: hidden !important;
  }
  
  .el-scrollbar__thumb {
    background-color: rgba(255, 255, 255, 0.3);
    
    &:hover {
      background-color: rgba(255, 255, 255, 0.5);
    }
  }
}

/* 折叠状态样式 */
.sidebar-container.is-collapse {
  width: 64px;
  
  .logo-container {
    padding: 10px;
    justify-content: center;
    
    .logo-img {
      margin: 0;
    }
    
    .logo-text {
      display: none;
    }
  }
  
  .sidebar-menu {
    width: 64px;
  }
}

/* 响应式布局 */
@media screen and (max-width: 768px) {
  .sidebar-container {
    position: fixed;
    z-index: 1001;
    transform: translateX(-100%);
    transition: transform 0.3s;
    
    &.is-visible {
      transform: translateX(0);
    }
  }
}
</style>
