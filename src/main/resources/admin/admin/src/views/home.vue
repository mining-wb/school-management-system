<!-- 首页 -->
<template>
  <div class="home">
    <!-- 欢迎区域 -->
    <el-row :gutter="20" class="welcome-section">
      <el-col :span="24">
        <el-card class="welcome-card" shadow="hover">
          <div class="welcome-content">
            <h1 class="welcome-title">欢迎使用虚拟仿真实训教学管理平台</h1>
            <p class="welcome-subtitle">今天是 {{ currentDate }}, 祝您工作愉快!</p>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 数据概览 -->
    <el-row :gutter="20" class="stats-section">
      <el-col :xs="24" :sm="12" :md="6" v-for="(stat, index) in statistics" :key="index">
        <el-card class="stat-card" shadow="hover">
          <div class="stat-content">
            <i :class="stat.icon"></i>
            <div class="stat-info">
              <div class="stat-value">{{ stat.value }}</div>
              <div class="stat-label">{{ stat.label }}</div>
            </div>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 快捷操作 -->
    <el-row :gutter="20" class="quick-actions">
      <el-col :span="24">
        <el-card shadow="hover">
          <div slot="header" class="clearfix">
            <span>快捷操作</span>
          </div>
          <div class="action-buttons">
            <el-button 
              v-for="(action, index) in quickActions" 
              :key="index"
              type="primary"
              plain
              @click="handleQuickAction(action)"
              v-if="hasPermission(action.route)">
              <i :class="action.icon"></i>
              {{ action.label }}
            </el-button>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 最近活动 -->
    <el-row :gutter="20" class="recent-activities">
      <el-col :span="12">
        <el-card shadow="hover">
          <div slot="header" class="clearfix">
            <span>最近课程</span>
          </div>
          <el-timeline>
            <el-timeline-item
              v-for="(activity, index) in recentCourses"
              :key="index"
              :timestamp="activity.time"
              :type="activity.type">
              {{ activity.content }}
            </el-timeline-item>
          </el-timeline>
        </el-card>
      </el-col>
      <el-col :span="12">
        <el-card shadow="hover">
          <div slot="header" class="clearfix">
            <span>待办事项</span>
          </div>
          <el-table :data="todoList" style="width: 100%">
            <el-table-column prop="title" label="标题"></el-table-column>
            <el-table-column prop="deadline" label="截止时间" width="180"></el-table-column>
            <el-table-column prop="status" label="状态" width="100">
              <template slot-scope="scope">
                <el-tag :type="scope.row.status === '已完成' ? 'success' : 'warning'">
                  {{ scope.row.status }}
                </el-tag>
              </template>
            </el-table-column>
          </el-table>
        </el-card>
      </el-col>
    </el-row>
</div>
</template>

<script>
import router from '@/router/router-static'
import { hasPermission } from '@/utils/permission'
import storage from '@/utils/storage'

export default {
  data() {
    return {
      currentDate: new Date().toLocaleDateString('zh-CN', { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' }),
      statistics: [
        { label: '总课程数', value: '125', icon: 'el-icon-reading' },
        { label: '在线学生', value: '1,234', icon: 'el-icon-user' },
        { label: '教师数量', value: '45', icon: 'el-icon-s-custom' },
        { label: '完成作业', value: '89%', icon: 'el-icon-s-data' }
      ],
      // 管理员快捷动作
      adminQuickActions: [
        { label: '用户管理', icon: 'el-icon-user', route: '/index/users' },
        { label: '角色管理', icon: 'el-icon-s-check', route: '/index/role' },
        { label: '权限管理', icon: 'el-icon-s-tools', route: '/index/permission' },
        { label: '系统设置', icon: 'el-icon-setting', route: '/index/config' }
      ],
      // 教师快捷动作
      teacherQuickActions: [
        { label: '课程管理', icon: 'el-icon-reading', route: '/index/kechengxinxi' },
        { label: '作业管理', icon: 'el-icon-edit', route: '/index/kechengzuoye' },
        { label: '试卷管理', icon: 'el-icon-s-order', route: '/index/exampaper' },
        { label: '成绩管理', icon: 'el-icon-s-data', route: '/index/xueshengchengji' }
      ],
      recentCourses: [
        { content: '新增教师账号', time: '2024-03-20 10:00', type: 'primary' },
        { content: '更新系统配置', time: '2024-03-19 14:30', type: 'success' },
        { content: '修改权限设置', time: '2024-03-18 16:00', type: 'warning' }
      ],
      todoList: [
        { title: '审核新教师申请', deadline: '2024-03-25', status: '进行中' },
        { title: '系统数据备份', deadline: '2024-03-23', status: '未开始' },
        { title: '更新系统公告', deadline: '2024-03-21', status: '已完成' }
      ]
    }
  },
  computed: {
    // 根据角色返回对应的快捷动作
    quickActions() {
      const role = this.$storage.get('role');
      const userTable = this.$storage.get('userTable');
      
      // 检查是否是管理员
      if (role === 'users' || role === '管理员' || userTable === 'users') {
        return this.adminQuickActions;
      }
      
      // 检查是否是教师
      if (role === 'jiaoshi' || role === '教师' || role === 'TEACHER' || userTable === 'jiaoshi') {
        return this.teacherQuickActions;
      }
      
      return [];
    }
  },
  methods: {
    hasPermission(route) {
      const role = this.$storage.get('role');
      const userTable = this.$storage.get('userTable');
      const routePath = route.split('/')[2];
      
      // 管理员拥有所有权限
      if (role === 'users' || role === '管理员' || userTable === 'users') {
        return true;
      }
      
      // 教师权限检查
      if (role === 'jiaoshi' || role === '教师' || role === 'TEACHER' || userTable === 'jiaoshi') {
        const teacherPermissions = [
          'kechengxinxi',
          'kechengzuoye',
          'exampaper',
          'examquestion',
          'xueshengchengji'
        ];
        return teacherPermissions.includes(routePath);
      }
      
      return false;
    },
    handleQuickAction(action) {
      this.$router.push(action.route);
    },
    init() {
      if(this.$storage.get('Token')){
        this.$http({
          url: `${this.$storage.get('sessionTable')}/session`,
          method: "get"
        }).then(({ data }) => {
          if (data && data.code != 0) {
            this.$router.push({ name: 'login' });
          }
        });
      } else {
        this.$router.push({ name: 'login' });
      }
    }
  },
  mounted() {
    this.init();
  }
};
</script>

<style lang="scss" scoped>
.home {
  padding: 20px;
  
  .welcome-section {
    margin-bottom: 30px;
    
    .welcome-card {
      background: linear-gradient(120deg, #409EFF, #36D1DC);
      color: white;
      
      .welcome-content {
        text-align: center;
        padding: 30px;
        
        .welcome-title {
          font-size: 28px;
          margin-bottom: 10px;
        }
        
        .welcome-subtitle {
          font-size: 16px;
          opacity: 0.9;
        }
      }
    }
  }
  
  .stats-section {
    margin-bottom: 30px;
    
    .stat-card {
      .stat-content {
  display: flex;
  align-items: center;
        padding: 20px;
        
        i {
          font-size: 48px;
          margin-right: 20px;
          color: #409EFF;
  }
        
        .stat-info {
          .stat-value {
    font-size: 24px;
    font-weight: bold;
    color: #333;
            margin-bottom: 5px;
          }
          
          .stat-label {
            font-size: 14px;
            color: #666;
          }
        }
      }
    }
  }
  
  .quick-actions {
    margin-bottom: 30px;
    
    .action-buttons {
      display: flex;
      flex-wrap: wrap;
      gap: 10px;
      
      .el-button {
        margin: 0;
        
        i {
          margin-right: 5px;
        }
      }
    }
  }
  
  .recent-activities {
    .el-timeline {
      padding: 20px;
    }
    
    .el-table {
      margin: 20px 0;
    }
  }
}

@media screen and (max-width: 768px) {
  .home {
    padding: 10px;
    
    .welcome-section {
      .welcome-card {
        .welcome-content {
          padding: 20px;
          
          .welcome-title {
            font-size: 24px;
          }
        }
      }
    }
    
    .stats-section {
      .stat-card {
        margin-bottom: 20px;
      }
    }
    
    .quick-actions {
      .action-buttons {
        flex-direction: column;
        
        .el-button {
          width: 100%;
        }
      }
    }
    
    .recent-activities {
      .el-col {
        margin-bottom: 20px;
      }
    }
  }
}
</style>