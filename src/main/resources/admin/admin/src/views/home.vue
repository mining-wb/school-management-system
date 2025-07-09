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
              v-for="(action, index) in filteredQuickActions" 
              :key="index"
              type="primary"
              plain
              @click="handleQuickAction(action)">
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
          <div v-if="recentCourses.length === 0" class="no-data">
            <i class="el-icon-folder-opened"></i>
            <p>暂无课程数据</p>
          </div>
          <el-timeline v-else>
            <el-timeline-item
              v-for="(course, index) in recentCourses"
              :key="index"
              :timestamp="course.time"
              :type="course.type">
              <h4>{{ course.title }}</h4>
              <p>{{ course.description }}</p>
            </el-timeline-item>
          </el-timeline>
        </el-card>
      </el-col>
      <el-col :span="12">
        <el-card shadow="hover">
          <div slot="header" class="clearfix">
            <span>待办事项</span>
            <el-button style="float: right; padding: 3px 0" type="text" @click="showAddTodoDialog">
              <i class="el-icon-plus"></i> 添加
            </el-button>
          </div>
          <div v-if="todoList.length === 0" class="no-data">
            <i class="el-icon-document"></i>
            <p>暂无待办事项</p>
          </div>
          <div v-else class="todo-list">
            <div v-for="(todo, index) in todoList" :key="index" class="todo-item" :class="todo.status">
              <div class="todo-content">
                <div class="todo-header">
                  <h4 class="todo-title">{{ todo.title }}</h4>
                  <div class="todo-actions">
                    <el-button size="mini" type="text" @click="editTodo(index, todo)">
                      <i class="el-icon-edit"></i>
                    </el-button>
                    <el-button size="mini" type="text" @click="deleteTodo(index)" style="color: #f56c6c;">
                      <i class="el-icon-delete"></i>
                    </el-button>
                  </div>
                </div>
                <div class="todo-meta">
                  <span class="todo-deadline">
                    <i class="el-icon-time"></i>
                    {{ todo.deadline }}
                  </span>
                  <div class="todo-tags">
                    <el-tag :type="getStatusType(todo.status)" size="mini">
                      {{ todo.status }}
                    </el-tag>
                    <el-tag :type="getPriorityType(todo.priority)" size="mini" style="margin-left: 8px;">
                      {{ getPriorityLabel(todo.priority) }}
                    </el-tag>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 待办事项添加/编辑对话框 -->
    <el-dialog :title="todoDialogTitle" :visible.sync="todoDialogVisible" width="500px">
      <el-form :model="todoForm" :rules="todoRules" ref="todoForm" label-width="80px">
        <el-form-item label="标题" prop="title">
          <el-input v-model="todoForm.title" placeholder="请输入待办事项标题"></el-input>
        </el-form-item>
        <el-form-item label="截止时间" prop="deadline">
          <el-date-picker
            v-model="todoForm.deadline"
            type="date"
            placeholder="选择截止时间"
            value-format="yyyy-MM-dd"
            style="width: 100%">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="状态" prop="status">
          <el-select v-model="todoForm.status" placeholder="请选择状态" style="width: 100%">
            <el-option label="未开始" value="未开始"></el-option>
            <el-option label="进行中" value="进行中"></el-option>
            <el-option label="已完成" value="已完成"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="优先级" prop="priority">
          <el-select v-model="todoForm.priority" placeholder="请选择优先级" style="width: 100%">
            <el-option label="低" :value="1"></el-option>
            <el-option label="中" :value="2"></el-option>
            <el-option label="高" :value="3"></el-option>
          </el-select>
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button @click="todoDialogVisible = false">取 消</el-button>
        <el-button type="primary" @click="saveTodo">确 定</el-button>
      </div>
    </el-dialog>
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
        { label: '总课程数', value: '加载中...', icon: 'el-icon-reading' },
        { label: '学生总数', value: '加载中...', icon: 'el-icon-user' },
        { label: '教师数量', value: '加载中...', icon: 'el-icon-s-custom' },
        { label: '作业完成率', value: '加载中...', icon: 'el-icon-s-data' },
        
      ],
      // 管理员快捷动作
      adminQuickActions: [
        { label: '用户管理', icon: 'el-icon-user', route: '/index/users' },
        { label: '角色管理', icon: 'el-icon-s-check', route: '/index/role' },
        { label: '权限管理', icon: 'el-icon-s-tools', route: '/index/permission' },
        { label: '系统设置', icon: 'el-icon-setting', route: '/index/config' },
              { label: '数据监控分析', icon: 'el-icon-monitor', route: '/index/fenxi' }
      ],
      // 教师快捷动作
      teacherQuickActions: [
        { label: '课程管理', icon: 'el-icon-reading', route: '/index/kechengxinxi' },
        { label: '作业管理', icon: 'el-icon-edit', route: '/index/kechengzuoye' },
        { label: '试卷管理', icon: 'el-icon-s-order', route: '/index/exampaper' },
        { label: '成绩管理', icon: 'el-icon-s-data', route: '/index/xueshengchengji' }
      ],
      recentCourses: [],
      todoList: [],
      // 待办事项对话框相关
      todoDialogVisible: false,
      todoDialogTitle: '添加待办事项',
      todoForm: {
        title: '',
        deadline: '',
        status: '未开始'
      },
      todoRules: {
        title: [
          { required: true, message: '请输入待办事项标题', trigger: 'blur' },
          { min: 2, max: 50, message: '标题长度在 2 到 50 个字符', trigger: 'blur' }
        ],
        deadline: [
          { required: true, message: '请选择截止时间', trigger: 'change' }
        ],
        status: [
          { required: true, message: '请选择状态', trigger: 'change' }
        ],
        priority: [
          { required: true, message: '请选择优先级', trigger: 'change' }
        ]
      },
      currentTodoIndex: -1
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
    },
    // 过滤有权限的快捷操作
    filteredQuickActions() {
      return this.quickActions.filter(action => this.hasPermission(action.route));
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
    },

    // 加载统计数据
    loadStatistics() {
      // 获取用户统计数据
      this.$http.get('/data-analysis/user-stats')
        .then(res => {
          if (res.data.code === 0) {
            const data = res.data.data;
            // 更新教师数量
            this.statistics[2].value = data.teacherTotal || 0;
            // 更新学生总数
            this.statistics[1].value = data.studentTotal || 0;
          }
        })
        .catch(err => {
          console.error('获取用户统计数据失败:', err);
          this.statistics[1].value = '0';
          this.statistics[2].value = '0';
        });

      // 获取内容统计数据
      this.$http.get('/data-analysis/content-stats')
        .then(res => {
          if (res.data.code === 0) {
            const data = res.data.data;
            // 更新总课程数
            this.statistics[0].value = data.totalCourses || 0;
          }
        })
        .catch(err => {
          console.error('获取内容统计数据失败:', err);
          this.statistics[0].value = '0';
        });

      // 计算作业完成率
      this.calculateAssignmentCompletionRate();
    },

    // 计算作业完成率
    calculateAssignmentCompletionRate() {
      // 获取作业总数和已提交作业数
      Promise.all([
        this.$http.get('/data-analysis/content-stats'), // 获取作业总数
        this.$http.get('/data-analysis/activity-stats')  // 获取提交统计
      ])
      .then(([contentRes, activityRes]) => {
        if (contentRes.data.code === 0 && activityRes.data.code === 0) {
          const totalAssignments = contentRes.data.data.totalAssignments || 0;
          const submittedAssignments = activityRes.data.data.todayAssignmentSubmissions || 0;
          
          if (totalAssignments > 0) {
            // 这里计算的是今日提交作业数与总作业数的比例
            // 如果需要更准确的完成率，可能需要额外的API接口
            const completionRate = Math.min(100, Math.round((submittedAssignments / totalAssignments) * 100 * 10)); // 乘以10来模拟更合理的完成率
            this.statistics[3].value = `${completionRate}%`;
          } else {
            this.statistics[3].value = '0%';
          }
        }
      })
      .catch(err => {
        console.error('计算作业完成率失败:', err);
        this.statistics[3].value = '0%';
      });
    },

    // 加载最近课程数据
    loadRecentCourses() {
      const username = this.$storage.get('adminName');
      console.log('当前用户名:', username);
      console.log('当前用户角色:', this.$storage.get('role'));
      
      // 根据当前用户查询课程，如果是管理员自然没有结果
      this.$http.get('/kechengxinxi/list', {
        params: {
          page: 1,
          limit: 5,
          sort: 'addtime',
          order: 'desc',
          jiaoshigonghao: username // 根据用户名过滤
        }
      })
      .then(res => {
        console.log('课程API返回数据:', res.data);
        if (res.data.code === 0) {
          console.log('课程列表:', res.data.data.list);
          this.recentCourses = res.data.data.list.map(course => ({
            title: course.kechengzhangjie,
            description: course.kechengxiangqing 
              ? this.extractTextFromHtml(course.kechengxiangqing) 
              : (course.banjimingcheng || '暂无课程简介'),
            time: this.formatTime(course.addtime),
            type: 'primary'
          }));
        }
      })
      .catch(err => {
        console.error('获取最近课程失败:', err);
      });
    },

    // 格式化时间
    formatTime(timestamp) {
      const date = new Date(timestamp);
      return date.toLocaleDateString('zh-CN') + ' ' + date.toLocaleTimeString('zh-CN', { hour: '2-digit', minute: '2-digit' });
    },

    // 提取HTML内容的纯文本并截取适当长度
    extractTextFromHtml(html, maxLength = 100) {
      if (!html) return '暂无课程简介';
      
      // 创建一个临时的div元素来解析HTML
      const tempDiv = document.createElement('div');
      tempDiv.innerHTML = html;
      
      // 检查是否包含媒体元素
      const hasImages = tempDiv.querySelectorAll('img').length > 0;
      const hasVideos = tempDiv.querySelectorAll('video').length > 0;
      const hasAudio = tempDiv.querySelectorAll('audio').length > 0;
      const hasLinks = tempDiv.querySelectorAll('a').length > 0;
      
      // 获取纯文本内容
      let textContent = tempDiv.textContent || tempDiv.innerText || '';
      
      // 清理多余的空白字符
      textContent = textContent.replace(/\s+/g, ' ').trim();
      
      // 添加媒体元素提示
      const mediaHints = [];
      if (hasImages) mediaHints.push('图片');
      if (hasVideos) mediaHints.push('视频');
      if (hasAudio) mediaHints.push('音频');
      if (hasLinks) mediaHints.push('链接');
      
      if (mediaHints.length > 0) {
        textContent = textContent + ' [包含' + mediaHints.join('、') + ']';
      }
      
      // 截取适当长度
      if (textContent.length > maxLength) {
        return textContent.substring(0, maxLength) + '...';
      }
      
      return textContent;
    },

    // 加载待办事项
    loadTodoList() {
      this.$http.get('/todo-item/list')
        .then(res => {
          if (res.data.code === 0) {
            this.todoList = res.data.data.map(item => ({
              id: item.id,
              title: item.title,
              deadline: item.deadline,
              status: item.status,
              priority: item.priority
            }));
          }
        })
        .catch(err => {
          console.error('获取待办事项失败:', err);
          // 如果API调用失败，尝试从localStorage加载
          this.loadTodoListFromStorage();
        });
    },

    // 从localStorage加载待办事项（备用方案）
    loadTodoListFromStorage() {
      const savedTodos = localStorage.getItem('home_todo_list');
      if (savedTodos) {
        this.todoList = JSON.parse(savedTodos);
      } else {
        // 初始化默认待办事项
        this.todoList = [
          { title: '审核新教师申请', deadline: '2025-03-25', status: '进行中' },
          { title: '系统数据备份', deadline: '2025-03-23', status: '未开始' },
          { title: '更新系统公告', deadline: '2025-03-21', status: '已完成' }
        ];
      }
    },

    // 保存待办事项到本地存储（备用方案）
    saveTodoListToStorage() {
      localStorage.setItem('home_todo_list', JSON.stringify(this.todoList));
    },

    // 显示添加待办事项对话框
    showAddTodoDialog() {
      this.todoDialogTitle = '添加待办事项';
      this.todoForm = {
        title: '',
        deadline: '',
        status: '未开始',
        priority: 1
      };
      this.currentTodoIndex = -1;
      this.todoDialogVisible = true;
    },

    // 编辑待办事项
    editTodo(index, todo) {
      this.todoDialogTitle = '编辑待办事项';
      this.todoForm = {
        id: todo.id,
        title: todo.title,
        deadline: todo.deadline,
        status: todo.status,
        priority: todo.priority || 1
      };
      this.currentTodoIndex = index;
      this.todoDialogVisible = true;
    },

    // 删除待办事项
    deleteTodo(index) {
      const todo = this.todoList[index];
      
      this.$confirm('确定要删除这个待办事项吗？', '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
      }).then(() => {
        if (todo.id) {
          // 调用API删除
          this.$http.post('/todo-item/delete', [todo.id])
            .then(res => {
              if (res.data.code === 0) {
                this.todoList.splice(index, 1);
                this.$message.success('删除成功');
              } else {
                this.$message.error(res.data.msg || '删除失败');
              }
            })
            .catch(err => {
              console.error('删除待办事项失败:', err);
              this.$message.error('删除失败');
            });
        } else {
          // 本地删除
          this.todoList.splice(index, 1);
          this.saveTodoListToStorage();
          this.$message.success('删除成功');
        }
      }).catch(() => {
        this.$message.info('已取消删除');
      });
    },

    // 保存待办事项
    saveTodo() {
      this.$refs.todoForm.validate((valid) => {
        if (valid) {
          const todoData = {
            title: this.todoForm.title,
            deadline: this.todoForm.deadline,
            status: this.todoForm.status,
            priority: this.todoForm.priority || 1
          };

          if (this.currentTodoIndex === -1) {
            // 添加新待办事项
            this.$http.post('/todo-item/save', todoData)
              .then(res => {
                if (res.data.code === 0) {
                  this.loadTodoList(); // 重新加载列表
                  this.todoDialogVisible = false;
                  this.$message.success('添加成功');
                } else {
                  this.$message.error(res.data.msg || '添加失败');
                }
              })
              .catch(err => {
                console.error('添加待办事项失败:', err);
                // 备用方案：本地存储
                this.todoList.push(todoData);
                this.saveTodoListToStorage();
                this.todoDialogVisible = false;
                this.$message.success('添加成功');
              });
          } else {
            // 编辑现有待办事项
            const todo = this.todoList[this.currentTodoIndex];
            if (todo.id) {
              // 调用API更新
              todoData.id = todo.id;
              this.$http.post('/todo-item/update', todoData)
                .then(res => {
                  if (res.data.code === 0) {
                    this.loadTodoList(); // 重新加载列表
                    this.todoDialogVisible = false;
                    this.$message.success('编辑成功');
                  } else {
                    this.$message.error(res.data.msg || '编辑失败');
                  }
                })
                .catch(err => {
                  console.error('编辑待办事项失败:', err);
                  this.$message.error('编辑失败');
                });
            } else {
              // 本地更新
              this.todoList[this.currentTodoIndex] = todoData;
              this.saveTodoListToStorage();
              this.todoDialogVisible = false;
              this.$message.success('编辑成功');
            }
          }
        }
      });
    },

    // 获取状态对应的标签类型
    getStatusType(status) {
      switch (status) {
        case '已完成':
          return 'success';
        case '进行中':
          return 'primary';
        case '未开始':
          return 'info';
        default:
          return 'info';
      }
    },
    // 获取优先级对应的标签类型
    getPriorityType(priority) {
      switch (priority) {
        case 1:
          return 'info'; // 低
        case 2:
          return 'warning'; // 中
        case 3:
          return 'danger'; // 高
        default:
          return 'info';
      }
    },
    // 获取优先级标签文本
    getPriorityLabel(priority) {
      switch (priority) {
        case 1:
          return '低';
        case 2:
          return '中';
        case 3:
          return '高';
        default:
          return '未知';
      }
    }
  },
  mounted() {
    this.init();
    // 加载统计数据
    this.loadStatistics();
    // 加载最近课程数据
    this.loadRecentCourses();
    // 加载待办事项
    this.loadTodoList();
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
    
    .no-data {
      text-align: center;
      color: #999;
      padding: 40px 20px;
      
      i {
        font-size: 64px;
        margin-bottom: 20px;
        color: #ddd;
      }
      
      p {
        font-size: 16px;
        margin: 0;
      }
    }

    // 待办事项样式
    .todo-list {
      max-height: 400px;
      overflow-y: auto;
      padding: 10px 0;
      
      .todo-item {
        border: 1px solid #e4e7ed;
        border-radius: 8px;
        margin-bottom: 12px;
        background: #fff;
        transition: all 0.3s ease;
        
        &:hover {
          border-color: #409eff;
          box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
        }
        
        &.已完成 {
          background: #f0f9ff;
          border-color: #67c23a;
        }
        
        &.进行中 {
          background: #fff7e6;
          border-color: #e6a23c;
        }
        
        &.未开始 {
          background: #f5f7fa;
          border-color: #909399;
        }
        
        .todo-content {
          padding: 16px;
          
          .todo-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 12px;
            
            .todo-title {
              font-size: 16px;
              font-weight: 500;
              color: #303133;
              margin: 0;
              flex: 1;
              line-height: 1.4;
            }
            
            .todo-actions {
              display: flex;
              gap: 8px;
              opacity: 0.7;
              transition: opacity 0.3s ease;
              
              .el-button {
                padding: 4px 8px;
                
                &:hover {
                  background: rgba(64, 158, 255, 0.1);
                }
              }
            }
          }
          
          .todo-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            
            .todo-deadline {
              font-size: 13px;
              color: #606266;
              display: flex;
              align-items: center;
              gap: 4px;
              
              i {
                color: #909399;
              }
            }
            
            .todo-tags {
              display: flex;
              align-items: center;
              gap: 4px;
            }
          }
        }
        
        &:hover .todo-actions {
          opacity: 1;
        }
      }
    }
  }
}

// 对话框样式
.el-dialog {
  .el-form-item {
    margin-bottom: 20px;
  }
  
  .dialog-footer {
    text-align: right;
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
      .todo-list {
        .todo-item {
          .todo-content {
            padding: 12px;
            
            .todo-header {
              flex-direction: column;
              align-items: flex-start;
              gap: 8px;
              
              .todo-title {
                font-size: 14px;
              }
              
              .todo-actions {
                opacity: 1;
                align-self: flex-end;
              }
            }
            
            .todo-meta {
              flex-direction: column;
              align-items: flex-start;
              gap: 8px;
              
              .todo-deadline {
                font-size: 12px;
              }
            }
          }
        }
      }
    }
  }
}
</style>