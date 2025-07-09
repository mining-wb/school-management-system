<template>
  <div class="sidebar-container">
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
        <el-menu-item index="/index" @click="goto('/index')">
          <i class="el-icon-s-home"></i>
          <span slot="title">首页</span>
        </el-menu-item>

        <!-- 个人中心 -->
        <el-menu-item index="/index/center" @click="goto('/index/center')">
          <i class="el-icon-user"></i>
          <span slot="title">个人中心</span>
        </el-menu-item>

        <!-- 动态生成的菜单项 -->
        <template v-for="(menu, index) in menus">
          <!-- 带子菜单的导航项 -->
          <el-submenu v-if="menu.children && menu.children.length > 0" 
                     :index="menu.menuId + ''" 
                     :key="menu.menuId">
            <template slot="title">
              <i :class="menu.icon || 'el-icon-folder'"></i>
              <span>{{ menu.name }}</span>
            </template>
            
            <el-menu-item v-for="child in menu.children"
                         :key="child.menuId"
                         :index="child.menuId + ''"
                         @click="goto(child.url)">
              <i :class="child.icon || 'el-icon-document'"></i>
              <span>{{ child.name }}</span>
            </el-menu-item>
          </el-submenu>

          <!-- 无子菜单的导航项 -->
          <el-menu-item v-else
                       :index="menu.menuId + ''"
                       :key="menu.menuId"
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
export default {
  data() {
    return {
      activeIndex: '/index',
      isCollapse: false,
      menus: []
    }
  },
  created() {
    this.getMenuList()
  },
  methods: {
    async getMenuList() {
      // 获取菜单列表的逻辑
      let menus = await this.$http.get('menu/list')
      this.menus = menus.data || []
    },
    goto(url) {
      this.$router.push(url)
      this.activeIndex = url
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
  height: 100%;
  background-color: #304156;
  position: relative;
  transition: width 0.3s;
  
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
    height: calc(100% - 60px);
    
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
  height: calc(100% - 60px);
  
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
