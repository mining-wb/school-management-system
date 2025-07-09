<template>
  <div class="dashboard-container">
    <!-- 标题和刷新按钮 -->
    <div class="dashboard-header">
      <h2>数据监控分析</h2>
      <el-button type="primary" icon="el-icon-refresh" @click="refreshData">刷新数据</el-button>
    </div>

    <!-- 实时看板 -->
    <div class="dashboard-panels">
      <!-- 用户数据 -->
      <!-- 用户数据 - 修改为特殊样式 -->
      <el-card class="dashboard-card user-data-card">
        <div slot="header" class="clearfix card-header-special">
          <span><i class="el-icon-user-solid"></i> 用户数据</span>
        </div>
        <div class="panel-content user-data-content">
          <div class="data-main-item">
            <div class="data-main-value">{{ totalUsers }}</div>
            <div class="data-main-label">总用户数</div>
            <div class="data-main-value" v-html="`${teacherTotal}&nbsp;&nbsp;&nbsp;&nbsp;${studentTotal}&nbsp;&nbsp;&nbsp;&nbsp;${adminTotal}`">
            </div>
            <div class="data-main-label">教师总数    学生总数    管理员总数</div>
            <div class="data-change-tag" :class="userData.userChange >= 0 ? 'positive' : 'negative'">
              {{ userData.userChange >= 0 ? '+' : '' }}{{ userData.userChange }}%
              <i :class="userData.userChange >= 0 ? 'el-icon-top' : 'el-icon-bottom'"></i>
            </div>
          </div>
          <div class="data-secondary-items">
            <div class="data-secondary-item">
              <div class="data-secondary-value">{{ userData.activeUsers }}</div>
              <div class="data-secondary-label">活跃用户</div>
            </div>
            <div class="data-secondary-item">
              <div class="data-secondary-value">{{ userData.newUsers }}</div>
              <div class="data-secondary-label">新增用户</div>
            </div>
          </div>
        </div>
      </el-card>

      <!-- 内容数据 - 修改为特殊样式 -->
      <el-card class="dashboard-card content-data-card">
        <div slot="header" class="clearfix card-header-special">
          <span><i class="el-icon-notebook-2"></i> 内容数据</span>
        </div>
        <div class="panel-content content-data-content">
          <div class="content-data-grid">
            <div class="content-data-item">
              <div class="content-data-icon course-icon">
                <i class="el-icon-collection"></i>
              </div>
              <div class="content-data-info">
                <div class="content-data-value">{{ contentData.totalCourses }}</div>
                <div class="content-data-label">总课程数</div>
              </div>
            </div>
            <div class="content-data-item">
              <div class="content-data-icon assignment-icon">
                <i class="el-icon-document"></i>
              </div>
              <div class="content-data-info">
                <div class="content-data-value">{{ contentData.totalAssignments }}</div>
                <div class="content-data-label">总作业数</div>
              </div>
            </div>
            <div class="content-data-item">
              <div class="content-data-icon exam-icon">
                <i class="el-icon-edit-outline"></i>
              </div>
              <div class="content-data-info">
                <div class="content-data-value">{{ contentData.totalExams }}</div>
                <div class="content-data-label">总考试数</div>
              </div>
            </div>
          </div>
        </div>
      </el-card>
      <!-- 活动数据 -->

      <el-card class="dashboard-card">
        <div slot="header" class="clearfix">
          <span>活动数据</span>
        </div>
        <div class="panel-content">
          <div class="data-item">
            <div class="data-label">今日作业提交</div>
            <div class="data-value">{{ activityData.submittedAssignments }}</div>
          </div>
          <div class="data-item">
            <div class="data-label">今日考试参与</div>
            <div class="data-value">{{ activityData.examParticipants }}</div>
          </div>
        </div>
      </el-card>

      <!-- 成绩数据 -->
      <el-card class="dashboard-card">
        <div slot="header" class="clearfix">
          <span>成绩数据</span>
        </div>
        <div class="panel-content">
          <div class="data-item">
            <div class="data-label">平均成绩</div>
            <div class="data-value">{{ scoreData.averageScore }}</div>
          </div>
          <div class="data-item">
            <div class="data-label">及格率</div>
            <div class="data-value">{{ scoreData.passRate }}%</div>
          </div>
          <div class="data-item">
            <div class="data-label">优秀率</div>
            <div class="data-value">{{ scoreData.excellentRate }}%</div>
          </div>
        </div>
      </el-card>

      <!-- 系统数据 -->
      <el-card class="dashboard-card">
        <div slot="header" class="clearfix">
          <span>系统数据</span>
        </div>
        <div class="panel-content">
          <div class="data-item">
            <div class="data-label">响应时间</div>
            <div class="data-value">{{ systemData.responseTime }}ms</div>
          </div>
          <div class="data-item">
            <div class="data-label">错误率</div>
            <div class="data-value">{{ systemData.errorRate }}%</div>
          </div>
          <div class="data-item">
            <div class="data-label">在线用户</div>
            <div class="data-value">{{ systemData.onlineUsers }}</div>
          </div>
        </div>
      </el-card>
    </div>

    <!-- 趋势图表 -->
    <div class="dashboard-charts">
      <el-card class="chart-card">
        <div slot="header" class="clearfix">
          <span>用户活跃趋势 (最近7天)</span>
        </div>
        <div class="chart-container" ref="userTrendChart"></div>
      </el-card>

      <el-card class="chart-card">
        <div slot="header" class="clearfix">
          <span>活动数据趋势 (最近7天)</span>
        </div>
        <div class="chart-container" ref="activityTrendChart"></div>
      </el-card>

      <el-card class="chart-card">
        <div slot="header" class="clearfix">
          <span>系统性能趋势 (最近7天)</span>
        </div>
        <div class="chart-container" ref="systemTrendChart"></div>
      </el-card>
    </div>

    <!-- 异常提醒 -->
    <div class="dashboard-alerts">
      <el-card>
        <div slot="header" class="clearfix">
          <span>系统异常提醒</span>
          <el-button style="float: right; padding: 3px 0" type="text" @click="clearAlerts">清空</el-button>
        </div>
        <el-alert
            v-for="(alert, index) in alerts"
            :key="index"
            :title="alert.title"
            :type="alert.type"
            :description="alert.description"
            :closable="false"
            show-icon>
        </el-alert>
        <div v-if="alerts.length === 0" class="no-alerts">
          暂无异常提醒
        </div>
      </el-card>
    </div>
  </div>
</template>

<script>
export default {
  name: 'Dashboard',
  data() {
    return {
      // 用户数据
      teacherTotal: 0,
      studentTotal: 0,
      adminTotal: 0,
      userData: {
        totalUsers: 0,
        activeUsers: 0,
        newUsers: 0,
        userChange: 0
      },
      // 内容数据
      contentData: {
        totalCourses: 0,
        totalAssignments: 0,
        totalExams: 0
      },
      // 活动数据
      activityData: {
        submittedAssignments: 0,
        examParticipants: 0
      },
      // 成绩数据
      scoreData: {
        averageScore: 0,
        passRate: 0,
        excellentRate: 0
      },
      // 系统数据
      systemData: {
        responseTime: 0,
        errorRate: 0,
        onlineUsers: 0
      },
      // 异常提醒
      alerts: [],
      // 图表实例
      userTrendChart: null,
      activityTrendChart: null,
      systemTrendChart: null
    }
  },
  computed: {
    // 计算三个用户类型的总和
    totalUsers() {
      return this.teacherTotal + this.studentTotal + this.adminTotal;
    }
  },
  mounted() {
    this.initData()
    this.initCharts()
    this.fetchTeacherTotal()
    this.fetchxueshengTotal()
    this.fetchusersTotal()
    // 模拟实时数据更新
    this.dataUpdateInterval = setInterval(() => {
      this.updateRandomData()
    }, 30000)
    // 窗口大小变化时重新调整图表大小
    window.addEventListener('resize', this.handleResize)
  },
  beforeDestroy() {
    clearInterval(this.dataUpdateInterval)
    window.removeEventListener('resize', this.handleResize)
    if (this.userTrendChart) {
      this.userTrendChart.dispose()
    }
    if (this.activityTrendChart) {
      this.activityTrendChart.dispose()
    }
    if (this.systemTrendChart) {
      this.systemTrendChart.dispose()
    }
  },
  methods: {
    // 初始化数据
    fetchTeacherTotal() {
      this.$http.get('/jiaoshi/page?page=1&limit=1')
          .then(res => {
            this.teacherTotal = res.data.data.total // 注意层级结构
            console.log('获取到的总数:', this.teacherTotal) // 调试用
          })
          .catch(err => {
            console.error('请求失败:', err)
          })
    },
    fetchxueshengTotal() {
      this.$http.get('/xuesheng/page?page=1&limit=1')
          .then(res => {
            this.studentTotal = res.data.data.total // 注意层级结构
            console.log('获取到的总数:', this.studentTotal) // 调试用
          })
          .catch(err => {
            console.error('请求失败:', err)
          })
    },
    fetchusersTotal() {
      this.$http.get('/users/page?page=1&limit=1')
          .then(res => {
            this.adminTotal = res.data.data.total // 注意层级结构
            console.log('获取到的总数:', this.adminTotal) // 调试用
          })
          .catch(err => {
            console.error('请求失败:', err)
          })
    },
    initData() {
      // 使用真实API获取数据
      this.fetchDashboardData()
    },

          // 获取综合仪表板数据
      fetchDashboardData() {
        this.$http.get('/data-analysis/dashboard')
          .then(res => {
            const data = res.data.data;
            
            // 用户数据
            this.userData = {
              totalUsers: data.userStats.teacherTotal + data.userStats.studentTotal + data.userStats.adminTotal,
              activeUsers: data.userStats.activeUsers,
              newUsers: data.userStats.newUsers,
              userChange: data.userStats.userGrowthRate
            }
            
            // 内容数据
            this.contentData = {
              totalCourses: data.contentStats.totalCourses,
              totalAssignments: data.contentStats.totalAssignments,
              totalExams: data.contentStats.totalExams
            }
            
            // 活动数据
            this.activityData = {
              submittedAssignments: data.activityStats.todayAssignmentSubmissions,
              examParticipants: data.activityStats.todayExamParticipations
            }
            
            // 成绩数据
            this.scoreData = {
              averageScore: data.scoreStats.averageScore,
              passRate: data.scoreStats.passRate,
              excellentRate: data.scoreStats.excellentRate
            }
            
            // 系统数据
            this.systemData = {
              responseTime: data.systemStats.averageResponseTime,
              errorRate: data.systemStats.errorRate,
              onlineUsers: data.systemStats.onlineUsers
            }
            
            // 预警信息
            this.alerts = data.alerts
          })
          .catch(err => {
            console.error('获取仪表板数据失败:', err)
            // 使用模拟数据作为fallback
            this.userData = {
              totalUsers: 2458,
              activeUsers: 3,
              newUsers: 2,
              userChange: 2.5
            }
            this.contentData = {
              totalCourses: 156,
              totalAssignments: 892,
              totalExams: 78
            }
            this.activityData = {
              submittedAssignments: 376,
              examParticipants: 128
            }
            this.scoreData = {
              averageScore: 78.5,
              passRate: 86.2,
              excellentRate: 23.7
            }
            this.systemData = {
              responseTime: 142,
              errorRate: 0.3,
              onlineUsers: 287
            }
            this.alerts = [
              {
                title: '系统响应时间异常',
                description: '系统平均响应时间超过200ms，请检查服务器负载',
                type: 'warning'
              }
            ]
          })
      },

    // 初始化图表
    initCharts() {
      // 获取用户趋势数据
      this.fetchUserTrend()
      // 获取活动趋势数据
      this.fetchActivityTrend()
      // 获取系统趋势数据
      this.fetchSystemTrend()
    },

    // 获取用户趋势数据
    fetchUserTrend() {
      this.$http.get('/data-analysis/user-trend')
        .then(res => {
          const data = res.data.data[0];
          
          // 用户趋势图表
          this.userTrendChart = this.$echarts.init(this.$refs.userTrendChart, 'macarons')
          this.userTrendChart.setOption({
            tooltip: {
              trigger: 'axis'
            },
            legend: {
              data: ['总用户数', '活跃用户数', '新增用户数']
            },
            grid: {
              left: '3%',
              right: '4%',
              bottom: '3%',
              containLabel: true
            },
            xAxis: {
              type: 'category',
              boundaryGap: false,
              data: this.getLast7Days()
            },
            yAxis: {
              type: 'value'
            },
            series: [
              {
                name: '总用户数',
                type: 'line',
                smooth: true,
                data: this.extractChartData(data.totalUsers, 'totalUsers')
              },
              {
                name: '活跃用户数',
                type: 'line',
                smooth: true,
                data: this.extractChartData(data.activeUsers, 'activeUsers')
              },
              {
                name: '新增用户数',
                type: 'line',
                smooth: true,
                data: this.extractChartData(data.newUsers, 'newUsers')
              }
            ]
          })
        })
        .catch(err => {
          console.error('获取用户趋势数据失败:', err)
          // 使用默认数据
          this.userTrendChart = this.$echarts.init(this.$refs.userTrendChart, 'macarons')
          this.userTrendChart.setOption({
            tooltip: {
              trigger: 'axis'
            },
            legend: {
              data: ['总用户数', '活跃用户数', '新增用户数']
            },
            grid: {
              left: '3%',
              right: '4%',
              bottom: '3%',
              containLabel: true
            },
            xAxis: {
              type: 'category',
              boundaryGap: false,
              data: this.getLast7Days()
            },
            yAxis: {
              type: 'value'
            },
            series: [
              {
                name: '总用户数',
                type: 'line',
                smooth: true,
                data: [2100, 2150, 2200, 2250, 2300, 2350, 2400]
              },
              {
                name: '活跃用户数',
                type: 'line',
                smooth: true,
                data: [420, 450, 470, 490, 510, 520, 530]
              },
              {
                name: '新增用户数',
                type: 'line',
                smooth: true,
                data: [15, 18, 20, 22, 25, 27, 28]
              }
            ]
          })
        })
    },

    // 获取活动趋势数据
    fetchActivityTrend() {
      this.$http.get('/data-analysis/activity-stats')
        .then(res => {
          const data = res.data.data.last7DaysActivity[0];
          
          // 活动趋势图表
          this.activityTrendChart = this.$echarts.init(this.$refs.activityTrendChart, 'macarons')
          this.activityTrendChart.setOption({
            tooltip: {
              trigger: 'axis'
            },
            legend: {
              data: ['作业提交数', '考试参与数']
            },
            grid: {
              left: '3%',
              right: '4%',
              bottom: '3%',
              containLabel: true
            },
            xAxis: {
              type: 'category',
              boundaryGap: false,
              data: this.getLast7Days()
            },
            yAxis: {
              type: 'value'
            },
            series: [
              {
                name: '作业提交数',
                type: 'line',
                smooth: true,
                data: this.extractChartData(data.assignments, 'count')
              },
              {
                name: '考试参与数',
                type: 'line',
                smooth: true,
                data: this.extractChartData(data.exams, 'count')
              }
            ]
          })
        })
        .catch(err => {
          console.error('获取活动趋势数据失败:', err)
          // 使用默认数据
          this.activityTrendChart = this.$echarts.init(this.$refs.activityTrendChart, 'macarons')
          this.activityTrendChart.setOption({
            tooltip: {
              trigger: 'axis'
            },
            legend: {
              data: ['作业提交数', '考试参与数']
            },
            grid: {
              left: '3%',
              right: '4%',
              bottom: '3%',
              containLabel: true
            },
            xAxis: {
              type: 'category',
              boundaryGap: false,
              data: this.getLast7Days()
            },
            yAxis: {
              type: 'value'
            },
            series: [
              {
                name: '作业提交数',
                type: 'line',
                smooth: true,
                data: [280, 300, 320, 340, 360, 370, 375]
              },
              {
                name: '考试参与数',
                type: 'line',
                smooth: true,
                data: [90, 100, 110, 115, 120, 125, 130]
              }
            ]
          })
        })
    },

    // 获取系统趋势数据
    fetchSystemTrend() {
      this.$http.get('/data-analysis/system-trend')
        .then(res => {
          const data = res.data.data[0];
          
          // 系统趋势图表
          this.systemTrendChart = this.$echarts.init(this.$refs.systemTrendChart, 'macarons')
          this.systemTrendChart.setOption({
            tooltip: {
              trigger: 'axis',
              axisPointer: {
                type: 'cross',
                label: {
                  backgroundColor: '#6a7985'
                }
              }
            },
            legend: {
              data: ['响应时间(ms)', '错误率(%)', '在线用户数']
            },
            grid: {
              left: '3%',
              right: '4%',
              bottom: '3%',
              containLabel: true
            },
            xAxis: {
              type: 'category',
              boundaryGap: false,
              data: this.getLast7Days()
            },
            yAxis: [
              {
                type: 'value',
                name: '响应时间(ms)',
                position: 'left'
              },
              {
                type: 'value',
                name: '错误率(%)',
                position: 'right',
                axisLabel: {
                  formatter: '{value}%'
                }
              }
            ],
            series: [
              {
                name: '响应时间(ms)',
                type: 'line',
                smooth: true,
                data: this.extractChartData(data.responseTime, 'averageResponseTime')
              },
              {
                name: '错误率(%)',
                type: 'line',
                yAxisIndex: 1,
                smooth: true,
                data: this.extractChartData(data.errorRate, 'errorRate')
              },
              {
                name: '在线用户数',
                type: 'line',
                smooth: true,
                data: this.extractChartData(data.onlineUsers, 'onlineUsers')
              }
            ]
          })
        })
        .catch(err => {
          console.error('获取系统趋势数据失败:', err)
          // 使用默认数据
          this.systemTrendChart = this.$echarts.init(this.$refs.systemTrendChart, 'macarons')
          this.systemTrendChart.setOption({
            tooltip: {
              trigger: 'axis',
              axisPointer: {
                type: 'cross',
                label: {
                  backgroundColor: '#6a7985'
                }
              }
            },
            legend: {
              data: ['响应时间(ms)', '错误率(%)', '在线用户数']
            },
            grid: {
              left: '3%',
              right: '4%',
              bottom: '3%',
              containLabel: true
            },
            xAxis: {
              type: 'category',
              boundaryGap: false,
              data: this.getLast7Days()
            },
            yAxis: [
              {
                type: 'value',
                name: '响应时间(ms)',
                position: 'left'
              },
              {
                type: 'value',
                name: '错误率(%)',
                position: 'right',
                axisLabel: {
                  formatter: '{value}%'
                }
              }
            ],
            series: [
              {
                name: '响应时间(ms)',
                type: 'line',
                smooth: true,
                data: [120, 125, 130, 135, 140, 145, 150]
              },
              {
                name: '错误率(%)',
                type: 'line',
                yAxisIndex: 1,
                smooth: true,
                data: [0.1, 0.15, 0.2, 0.25, 0.3, 0.35, 0.4]
              },
              {
                name: '在线用户数',
                type: 'line',
                smooth: true,
                data: [250, 260, 270, 275, 280, 285, 290]
              }
            ]
          })
        })
    },

    // 从API数据中提取图表数据
    extractChartData(apiData, field) {
      if (!apiData || !Array.isArray(apiData)) {
        return [0, 0, 0, 0, 0, 0, 0] // 默认7天数据
      }
      
      const days = this.getLast7Days()
      const result = []
      
      for (let i = 0; i < days.length; i++) {
        const dayData = apiData.find(item => {
          const itemDate = new Date(item.date)
          const targetDate = new Date()
          targetDate.setDate(targetDate.getDate() - (6 - i))
          return itemDate.toDateString() === targetDate.toDateString()
        })
        
        result.push(dayData ? (dayData[field] || 0) : 0)
      }
      
      return result
    },

    // 获取最近7天日期
    getLast7Days() {
      const dates = []
      for (let i = 6; i >= 0; i--) {
        const date = new Date()
        date.setDate(date.getDate() - i)
        dates.push(`${date.getMonth() + 1}/${date.getDate()}`)
      }
      return dates
    },

    // 刷新数据
    refreshData() {
      this.fetchDashboardData()
      this.initCharts()
      this.$message.success('数据已刷新')
    },

    // 清空异常提醒
    clearAlerts() {
      this.alerts = []
      this.$message.success('已清空所有异常提醒')
    },

    // 处理窗口大小变化
    handleResize() {
      if (this.userTrendChart) {
        this.userTrendChart.resize()
      }
      if (this.activityTrendChart) {
        this.activityTrendChart.resize()
      }
      if (this.systemTrendChart) {
        this.systemTrendChart.resize()
      }
    },

    // 模拟实时数据更新
    updateRandomData() {
      // 随机更新一些数据
      this.userData.activeUsers += Math.floor(Math.random() * 10) - 5
      this.userData.newUsers += Math.floor(Math.random() * 3)

      this.activityData.submittedAssignments += Math.floor(Math.random() * 10) - 2
      this.activityData.examParticipants += Math.floor(Math.random() * 5)

      this.systemData.onlineUsers += Math.floor(Math.random() * 10) - 5
      this.systemData.responseTime += Math.floor(Math.random() * 10) - 5

      // 确保数据不会低于0
      this.userData.activeUsers = Math.max(0, this.userData.activeUsers)
      this.userData.newUsers = Math.max(0, this.userData.newUsers)
      this.activityData.submittedAssignments = Math.max(0, this.activityData.submittedAssignments)
      this.activityData.examParticipants = Math.max(0, this.activityData.examParticipants)
      this.systemData.onlineUsers = Math.max(0, this.systemData.onlineUsers)
      this.systemData.responseTime = Math.max(50, this.systemData.responseTime)

      // 10%的概率添加新的异常提醒
      if (Math.random() < 0.1) {
        const alertTypes = ['warning', 'error']
        const alertTitles = [
          '数据库连接池紧张',
          '服务器CPU使用率高',
          '内存使用率超过阈值',
          '网络延迟增加',
          '磁盘I/O异常'
        ]
        const alertDescriptions = [
          '数据库连接池使用率达到85%，建议检查',
          '服务器CPU使用率超过80%，请检查负载',
          '内存使用率超过75%，可能需要优化',
          '网络延迟增加，平均响应时间上升',
          '磁盘I/O操作频繁，可能导致性能下降'
        ]

        const randomIndex = Math.floor(Math.random() * alertTitles.length)
        this.alerts.push({
          title: alertTitles[randomIndex],
          description: alertDescriptions[randomIndex],
          type: alertTypes[Math.floor(Math.random() * alertTypes.length)]
        })
      }
    }
  }
}
</script>

<style lang="scss" scoped>
.dashboard-container {
  padding: 20px;
  background-color: #f0f2f5;

  .dashboard-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 20px;

    h2 {
      margin: 0;
      color: #333;
    }
  }

  .dashboard-panels {
    display: grid;
    grid-template-columns: repeat(2, 1fr); // 第一行两列
    gap: 20px;
    margin-bottom: 20px;

    .user-data-card, .content-data-card {
      grid-column: span 1; // 各占1列
    }


    .dashboard-card:not(.user-data-card):not(.content-data-card) {
      grid-column: span 1; // 各占1列
    }
    .dashboard-card {

      border-radius: 4px;
      box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1);

      .panel-content {
        .data-item {
          display: flex;
          justify-content: space-between;
          align-items: center;
          padding: 10px 0;
          border-bottom: 1px solid #eee;

          &:last-child {
            border-bottom: none;
          }

          .data-label {
            font-size: 14px;
            color: #666;
          }

          .data-value {
            font-size: 18px;
            font-weight: bold;
            color: #333;
          }

          .data-change {
            display: flex;
            align-items: center;

            .positive {
              color: #67c23a;
            }

            .negative {
              color: #f56c6c;
            }

            i {
              margin-left: 5px;
            }
          }
        }
      }
    }
  }
  // 特殊卡片样式 - 用户数据
  .dashboard-card.user-data-card {
    border-left: 4px solid #409EFF;
    background: linear-gradient(to right, #f6faff, #ffffff);

    ::v-deep .el-card__header {
      background: linear-gradient(to right, #f6faff, #ffffff);
      border-bottom: 1px solid #e6f1ff;

      .clearfix {
        span {
          font-weight: bold;
          color: #409EFF;

          i {
            margin-right: 8px;
            font-size: 18px;
          }
        }
      }
    }

    .panel-content {
      padding: 15px;

      .data-main-item {
        text-align: center;
        margin-bottom: 20px;
        padding-bottom: 15px;
        border-bottom: 1px dashed #e6f1ff;

        .data-main-value {
          font-size: 36px;
          font-weight: bold;
          color: #409EFF;
          line-height: 1.2;
        }

        .data-main-label {
          font-size: 14px;
          color: #666;
          margin: 5px 0;
        }

        .data-change-tag {
          display: inline-block;
          padding: 2px 8px;
          border-radius: 10px;
          font-size: 12px;

          &.positive {
            background-color: #f0f9eb;
            color: #67c23a;
          }

          &.negative {
            background-color: #fef0f0;
            color: #f56c6c;
          }

          i {
            margin-left: 3px;
          }
        }
      }

      .data-secondary-items {
        display: flex;
        justify-content: space-around;

        .data-secondary-item {
          text-align: center;

          .data-secondary-value {
            font-size: 24px;
            font-weight: bold;
            color: #606266;
          }

          .data-secondary-label {
            font-size: 12px;
            color: #909399;
          }
        }
      }
    }
  }

  // 特殊卡片样式 - 内容数据
  .dashboard-card.content-data-card {
    border-left: 4px solid #67C23A;
    background: linear-gradient(to right, #f8fff6, #ffffff);

    ::v-deep .el-card__header {
      background: linear-gradient(to right, #f8fff6, #ffffff);
      border-bottom: 1px solid #e8f7e1;

      .clearfix {
        span {
          font-weight: bold;
          color: #67C23A;

          i {
            margin-right: 8px;
            font-size: 18px;
          }
        }
      }
    }

    .panel-content {
      padding: 15px;

      .content-data-grid {
        display: grid;
        grid-template-columns: repeat(3, 1fr);
        gap: 15px;

        .content-data-item {
          display: flex;
          align-items: center;
          padding: 10px;
          border-radius: 4px;
          background-color: #f8fff6;

          .content-data-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 10px;
            font-size: 18px;

            &.course-icon {
              background-color: #e1f3d8;
              color: #67C23A;
            }

            &.assignment-icon {
              background-color: #fdf6ec;
              color: #E6A23C;
            }

            &.exam-icon {
              background-color: #f0f9eb;
              color: #409EFF;
            }
          }

          .content-data-info {
            .content-data-value {
              font-size: 20px;
              font-weight: bold;
              color: #606266;
            }

            .content-data-label {
              font-size: 12px;
              color: #909399;
            }
          }
        }
      }
    }
  }
  .dashboard-charts {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(400px, 1fr));
    gap: 20px;
    margin-bottom: 20px;

    .chart-card {
      height: 350px;

      .chart-container {
        width: 100%;
        height: 300px;
      }
    }
  }

  .dashboard-alerts {
    .el-alert {
      margin-bottom: 10px;
    }

    .no-alerts {
      text-align: center;
      color: #999;
      padding: 20px 0;
    }
  }
}

@media (max-width: 768px) {
  .dashboard-panels, .dashboard-charts {
    grid-template-columns: 1fr !important;
  }
}
</style>