<template>
  <div class="breadcrumb-container" :class="{ 'has-background': hasBackground }">
    <el-breadcrumb separator="/">
      <transition-group name="breadcrumb">
        <el-breadcrumb-item v-for="(item, index) in levelList" :key="item.path">
          <span v-if="index === levelList.length - 1" class="no-redirect">{{ item.meta.title }}</span>
          <a v-else class="redirect" @click.prevent="handleLink(item)">{{ item.meta.title }}</a>
        </el-breadcrumb-item>
      </transition-group>
    </el-breadcrumb>
  </div>
</template>

<script>
export default {
  name: 'BreadCrumbs',
  props: {
    hasBackground: {
      type: Boolean,
      default: true
    }
  },
  data() {
    return {
      levelList: []
    }
  },
  watch: {
    $route: {
      handler(route) {
        this.getBreadcrumb()
      },
      immediate: true
    }
  },
  methods: {
    getBreadcrumb() {
      let matched = this.$route.matched.filter(item => item.meta && item.meta.title)
      const first = matched[0]
      
      if (!this.isDashboard(first)) {
        matched = [{ path: '/dashboard', meta: { title: '首页' } }].concat(matched)
      }
      
      this.levelList = matched
    },
    isDashboard(route) {
      const name = route && route.name
      if (!name) {
        return false
      }
      return name.trim().toLowerCase() === 'dashboard'
    },
    handleLink(item) {
      const { redirect, path } = item
      if (redirect) {
        this.$router.push(redirect)
        return
      }
      this.$router.push(path)
    }
  }
}
</script>

<style lang="scss" scoped>
.breadcrumb-container {
  padding: 15px 20px;
  background: transparent;
  transition: all 0.3s;
  
  &.has-background {
    background: #fff;
    box-shadow: 0 1px 4px rgba(0,21,41,.08);
  }
  
  .el-breadcrumb {
    display: inline-block;
    font-size: 14px;
    line-height: 1.5;
    
    .redirect {
      color: #666;
      font-weight: 600;
      cursor: pointer;
      transition: color 0.3s;
      
      &:hover {
        color: #409EFF;
      }
    }
    
    .no-redirect {
      color: #97a8be;
      cursor: text;
    }
  }
}

/* 面包屑动画 */
.breadcrumb-enter-active,
.breadcrumb-leave-active {
  transition: all .5s;
}

.breadcrumb-enter,
.breadcrumb-leave-active {
  opacity: 0;
  transform: translateX(20px);
}

.breadcrumb-move {
  transition: all .5s;
}

.breadcrumb-leave-active {
  position: absolute;
}

/* 响应式布局 */
@media screen and (max-width: 768px) {
  .breadcrumb-container {
    padding: 10px;
    
    .el-breadcrumb {
      font-size: 12px;
    }
  }
}
</style>
