<template>
  <div class="sidebar">
    <el-menu
      class="sidebar-menu"
      :default-active="activeMenu"
      background-color="#304156"
      text-color="#bfcbd9"
      active-text-color="#409EFF"
      :collapse="isCollapse"
      :unique-opened="true"
      mode="vertical"
    >
      <template v-for="menu in accessibleMenus">
        <el-menu-item
          v-if="!menu.children"
          :key="menu.path"
          :index="menu.path"
          @click="handleMenuClick(menu)"
        >
          <i :class="menu.icon"></i>
          <span slot="title">{{ menu.name }}</span>
        </el-menu-item>

        <el-submenu
          v-else
          :key="menu.path"
          :index="menu.path"
        >
          <template slot="title">
            <i :class="menu.icon"></i>
            <span>{{ menu.name }}</span>
          </template>
          
          <el-menu-item
            v-for="child in menu.children"
            :key="child.path"
            :index="child.path"
            @click="handleMenuClick(child)"
          >
            {{ child.name }}
          </el-menu-item>
        </el-submenu>
      </template>
    </el-menu>
  </div>
</template>

<script>
import { mapGetters } from 'vuex'
import { getAccessibleMenus } from '@/utils/permission'
import storage from '@/utils/storage'

export default {
  name: 'Sidebar',
  
  data() {
    return {
      isCollapse: false,
      activeMenu: '',
      menus: [
        {
          name: '首页',
          path: '/',
          icon: 'el-icon-s-home'
        },
        {
          name: '课程管理',
          path: '/course',
          icon: 'el-icon-reading',
          children: [
            {
              name: '课程信息',
              path: '/kechengxinxi'
            },
            {
              name: '课程作业',
              path: '/kechengzuoye'
            }
          ]
        },
        {
          name: '评论管理',
          path: '/comment',
          icon: 'el-icon-chat-line-square',
          children: [
            {
              name: '课程评论',
              path: '/discusskechengxinxi'
            },
            {
              name: '作业评论',
              path: '/discusskechengzuoye'
            }
          ]
        },
        {
          name: '考试管理',
          path: '/exam',
          icon: 'el-icon-edit-outline',
          children: [
            {
              name: '试题管理',
              path: '/examquestion'
            },
            {
              name: '试卷管理',
              path: '/exampaper'
            },
            {
              name: '考试记录',
              path: '/examrecord'
            }
          ]
        },
        {
          name: '学生管理',
          path: '/student',
          icon: 'el-icon-user',
          children: [
            {
              name: '学生信息',
              path: '/xuesheng'
            },
            {
              name: '学生选课',
              path: '/xueshengxuanke'
            },
            {
              name: '学生作业',
              path: '/xueshengzuoye'
            },
            {
              name: '学生成绩',
              path: '/xueshengchengji'
            }
          ]
        },
        {
          name: '教师管理',
          path: '/teacher',
          icon: 'el-icon-s-custom',
          children: [
            {
              name: '教师信息',
              path: '/jiaoshi'
            }
          ]
        },
        {
          name: '系统管理',
          path: '/system',
          icon: 'el-icon-setting',
          children: [
            {
              name: '轮播图管理',
              path: '/config'
            },
            {
              name: '公告信息',
              path: '/news'
            }
          ]
        }
      ]
    }
  },

  computed: {
    accessibleMenus() {
      const userInfo = storage.get('userInfo')
      const role = userInfo ? userInfo.role : null
      const accessiblePaths = getAccessibleMenus(role)
      
      return this.filterMenus(this.menus, accessiblePaths)
    }
  },

  methods: {
    handleMenuClick(menu) {
      this.$router.push(menu.path)
    },

    filterMenus(menus, accessiblePaths) {
      return menus.filter(menu => {
        if (menu.children) {
          menu.children = this.filterMenus(menu.children, accessiblePaths)
          return menu.children.length > 0
        }
        return accessiblePaths.includes(menu.path.slice(1))
      })
    }
  },

  created() {
    this.activeMenu = this.$route.path
  }
}
</script>

<style scoped>
.sidebar {
  height: 100%;
  background-color: #304156;
}

.sidebar-menu {
  border: none;
}

.el-menu-item, .el-submenu__title {
  height: 50px;
  line-height: 50px;
}

.el-menu-item i, .el-submenu__title i {
  margin-right: 12px;
}
</style> 