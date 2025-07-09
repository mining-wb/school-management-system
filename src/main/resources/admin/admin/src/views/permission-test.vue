<template>
  <div class="permission-test">
    <el-card>
      <div slot="header">
        <span>权限系统测试</span>
        <el-button style="float: right; padding: 3px 0" type="text" @click="refreshPermissions">
          刷新权限
        </el-button>
      </div>
      
      <el-row :gutter="20">
        <el-col :span="12">
          <h3>当前用户信息</h3>
          <el-descriptions :column="1" border>
            <el-descriptions-item label="用户名">{{ userInfo.username || '未获取' }}</el-descriptions-item>
            <el-descriptions-item label="角色">{{ userInfo.role || '未获取' }}</el-descriptions-item>
            <el-descriptions-item label="用户类型">{{ sessionTable || '未获取' }}</el-descriptions-item>
          </el-descriptions>
        </el-col>
        
        <el-col :span="12">
          <h3>权限列表</h3>
          <el-tag 
            v-for="permission in permissions" 
            :key="permission"
            style="margin: 2px"
            type="success"
          >
            {{ permission }}
          </el-tag>
          <div v-if="permissions.length === 0" style="color: #999;">
            暂无权限数据
          </div>
        </el-col>
      </el-row>
      
      <el-divider></el-divider>
      
      <h3>权限测试</h3>
      <el-row :gutter="20">
        <el-col :span="8">
          <el-card>
            <div slot="header">课程管理</div>
            <div>
              <el-button 
                v-if="isAuth('kechengxinxi', '查看')" 
                type="primary" 
                size="small"
              >
                查看课程
              </el-button>
              <el-button 
                v-if="isAuth('kechengxinxi', '新增')" 
                type="success" 
                size="small"
              >
                新增课程
              </el-button>
              <el-button 
                v-if="isAuth('kechengxinxi', '修改')" 
                type="warning" 
                size="small"
              >
                修改课程
              </el-button>
              <el-button 
                v-if="isAuth('kechengxinxi', '删除')" 
                type="danger" 
                size="small"
              >
                删除课程
              </el-button>
            </div>
          </el-card>
        </el-col>
        
        <el-col :span="8">
          <el-card>
            <div slot="header">作业管理</div>
            <div>
              <el-button 
                v-if="isAuth('kechengzuoye', '查看')" 
                type="primary" 
                size="small"
              >
                查看作业
              </el-button>
              <el-button 
                v-if="isAuth('kechengzuoye', '新增')" 
                type="success" 
                size="small"
              >
                新增作业
              </el-button>
              <el-button 
                v-if="isAuth('kechengzuoye', '修改')" 
                type="warning" 
                size="small"
              >
                修改作业
              </el-button>
              <el-button 
                v-if="isAuth('kechengzuoye', '删除')" 
                type="danger" 
                size="small"
              >
                删除作业
              </el-button>
            </div>
          </el-card>
        </el-col>
        
        <el-col :span="8">
          <el-card>
            <div slot="header">试卷管理</div>
            <div>
              <el-button 
                v-if="isAuth('exampaper', '查看')" 
                type="primary" 
                size="small"
              >
                查看试卷
              </el-button>
              <el-button 
                v-if="isAuth('exampaper', '新增')" 
                type="success" 
                size="small"
              >
                新增试卷
              </el-button>
              <el-button 
                v-if="isAuth('exampaper', '修改')" 
                type="warning" 
                size="small"
              >
                修改试卷
              </el-button>
              <el-button 
                v-if="isAuth('exampaper', '删除')" 
                type="danger" 
                size="small"
              >
                删除试卷
              </el-button>
            </div>
          </el-card>
        </el-col>
      </el-row>
      
      <el-row :gutter="20" style="margin-top: 20px;">
        <el-col :span="8">
          <el-card>
            <div slot="header">成绩管理</div>
            <div>
              <el-button 
                v-if="isAuth('xueshengchengji', '查看')" 
                type="primary" 
                size="small"
              >
                查看成绩
              </el-button>
              <el-button 
                v-if="isAuth('xueshengchengji', '新增')" 
                type="success" 
                size="small"
              >
                新增成绩
              </el-button>
              <el-button 
                v-if="isAuth('xueshengchengji', '修改')" 
                type="warning" 
                size="small"
              >
                修改成绩
              </el-button>
              <el-button 
                v-if="isAuth('xueshengchengji', '删除')" 
                type="danger" 
                size="small"
              >
                删除成绩
              </el-button>
            </div>
          </el-card>
        </el-col>
        
        <el-col :span="8">
          <el-card>
            <div slot="header">学生选课</div>
            <div>
              <el-button 
                v-if="isAuth('xueshengxuanke', '查看')" 
                type="primary" 
                size="small"
              >
                查看选课
              </el-button>
              <el-button 
                v-if="isAuth('xueshengxuanke', '选课')" 
                type="success" 
                size="small"
              >
                选课
              </el-button>
              <el-button 
                v-if="isAuth('xueshengxuanke', '退课')" 
                type="warning" 
                size="small"
              >
                退课
              </el-button>
            </div>
          </el-card>
        </el-col>
        
        <el-col :span="8">
          <el-card>
            <div slot="header">系统管理</div>
            <div>
              <el-button 
                v-if="isAuth('users', '查看')" 
                type="primary" 
                size="small"
              >
                用户管理
              </el-button>
              <el-button 
                v-if="isAuth('role', '查看')" 
                type="success" 
                size="small"
              >
                角色管理
              </el-button>
              <el-button 
                v-if="isAuth('permission', '查看')" 
                type="warning" 
                size="small"
              >
                权限管理
              </el-button>
            </div>
          </el-card>
        </el-col>
      </el-row>
    </el-card>
  </div>
</template>

<script>
import { isAuth, refreshPermissions } from '@/utils/utils'

export default {
  name: 'PermissionTest',
  data() {
    return {
      userInfo: {},
      sessionTable: '',
      permissions: []
    }
  },
  mounted() {
    this.loadUserInfo()
    this.loadPermissions()
  },
  methods: {
    isAuth,
    loadUserInfo() {
      this.userInfo = this.$storage.get('userInfo') || {}
      this.sessionTable = this.$storage.get('sessionTable') || ''
    },
    loadPermissions() {
      this.permissions = this.$storage.get('permissions') || []
    },
    refreshPermissions() {
      refreshPermissions().then(permissions => {
        this.permissions = permissions
        this.$message.success('权限刷新成功')
      }).catch(error => {
        this.$message.error('权限刷新失败: ' + error)
      })
    }
  }
}
</script>

<style scoped>
.permission-test {
  padding: 20px;
}
</style> 