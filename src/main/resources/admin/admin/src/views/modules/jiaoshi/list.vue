<template>
  <div class="main-content">
    <!-- 面包屑导航 -->
    <div class="breadcrumb-container">
      <el-breadcrumb separator="/">
        <el-breadcrumb-item :to="{ path: '/index' }">首页</el-breadcrumb-item>
        <el-breadcrumb-item>教师管理</el-breadcrumb-item>
      </el-breadcrumb>
    </div>

    <!-- 搜索栏 -->
    <div class="search-box">
      <el-form :inline="true" :model="searchForm" class="search-form">
        <el-form-item label="工号">
          <el-input v-model="searchForm.gonghao" placeholder="请输入工号" clearable></el-input>
                </el-form-item>
        <el-form-item label="姓名">
          <el-input v-model="searchForm.name" placeholder="请输入姓名" clearable></el-input>
                </el-form-item>
        <el-form-item label="部门">
          <el-select v-model="searchForm.department" placeholder="请选择部门" clearable>
            <el-option label="计算机系" value="计算机系"></el-option>
            <el-option label="数学系" value="数学系"></el-option>
            <el-option label="物理系" value="物理系"></el-option>
          </el-select>
                </el-form-item>
          <el-form-item>
          <el-button type="primary" icon="el-icon-search" @click="handleSearch">搜索</el-button>
          <el-button icon="el-icon-refresh" @click="resetSearch">重置</el-button>
          </el-form-item>
      </el-form>
    </div>

    <!-- 操作按钮区 -->
    <div class="action-bar">
      <el-button type="primary" icon="el-icon-plus" @click="handleAdd">新增</el-button>
      <el-button type="danger" icon="el-icon-delete" @click="handleBatchDelete" :disabled="!selectedIds.length">批量删除</el-button>
      <el-button type="success" icon="el-icon-download" @click="handleExport">导出</el-button>
                      </div>

    <!-- 数据表格 -->
    <el-card shadow="hover" class="table-card">
      <el-table
        :data="tableData"
        border
        stripe
        style="width: 100%"
        @selection-change="handleSelectionChange"
        v-loading="loading">
        <el-table-column type="selection" width="55"></el-table-column>
        <el-table-column prop="gonghao" label="工号" width="120"></el-table-column>
        <el-table-column prop="name" label="姓名" width="120"></el-table-column>
        <el-table-column prop="department" label="部门" width="120"></el-table-column>
        <el-table-column prop="title" label="职称" width="120">
		     <template slot-scope="scope">
            <el-tag :type="scope.row.title === '教授' ? 'success' : scope.row.title === '副教授' ? 'warning' : 'info'">
              {{ scope.row.title }}
            </el-tag>
                     </template>
                </el-table-column>
        <el-table-column prop="email" label="邮箱" width="180"></el-table-column>
        <el-table-column prop="phone" label="联系电话" width="150"></el-table-column>
        <el-table-column prop="status" label="状态" width="100">
		     <template slot-scope="scope">
            <el-tag :type="scope.row.status === '在职' ? 'success' : 'danger'">
              {{ scope.row.status }}
            </el-tag>
                     </template>
                </el-table-column>
        <el-table-column label="操作" fixed="right" width="180">
		     <template slot-scope="scope">
            <el-button type="text" icon="el-icon-edit" @click="handleEdit(scope.row)">编辑</el-button>
            <el-button type="text" icon="el-icon-delete" class="delete-btn" @click="handleDelete(scope.row)">删除</el-button>
            <el-button type="text" icon="el-icon-view" @click="handleView(scope.row)">查看</el-button>
                </template>
            </el-table-column>
        </el-table>

      <!-- 分页器 -->
      <div class="pagination-container">
        <el-pagination
          @size-change="handleSizeChange"
          @current-change="handleCurrentChange"
          :current-page="page"
          :page-sizes="[10, 20, 50, 100]"
          :page-size="limit"
          layout="total, sizes, prev, pager, next, jumper"
          :total="total">
        </el-pagination>
      </div>
    </el-card>

    <!-- 新增/编辑对话框 -->
    <el-dialog :title="dialogTitle" :visible.sync="dialogVisible" width="600px">
      <el-form :model="form" :rules="rules" ref="form" label-width="100px">
        <el-form-item label="工号" prop="gonghao">
          <el-input v-model="form.gonghao" placeholder="请输入工号"></el-input>
        </el-form-item>
        <el-form-item label="姓名" prop="name">
          <el-input v-model="form.name" placeholder="请输入姓名"></el-input>
        </el-form-item>
        <el-form-item label="部门" prop="department">
          <el-select v-model="form.department" placeholder="请选择部门">
            <el-option label="计算机系" value="计算机系"></el-option>
            <el-option label="数学系" value="数学系"></el-option>
            <el-option label="物理系" value="物理系"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="职称" prop="title">
          <el-select v-model="form.title" placeholder="请选择职称">
            <el-option label="教授" value="教授"></el-option>
            <el-option label="副教授" value="副教授"></el-option>
            <el-option label="讲师" value="讲师"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="邮箱" prop="email">
          <el-input v-model="form.email" placeholder="请输入邮箱"></el-input>
        </el-form-item>
        <el-form-item label="联系电话" prop="phone">
          <el-input v-model="form.phone" placeholder="请输入联系电话"></el-input>
        </el-form-item>
        <el-form-item label="状态" prop="status">
          <el-select v-model="form.status" placeholder="请选择状态">
            <el-option label="在职" value="在职"></el-option>
            <el-option label="离职" value="离职"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="简介" prop="description">
          <el-input type="textarea" v-model="form.description" rows="4" placeholder="请输入简介"></el-input>
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button @click="dialogVisible = false">取 消</el-button>
        <el-button type="primary" @click="handleSubmit">确 定</el-button>
    </div>
    </el-dialog>
  </div>
</template>

<script>
export default {
  data() {
    return {
      // 搜索表单
      searchForm: {
        gonghao: '',
        name: '',
        department: ''
      },
      // 表格数据
      tableData: [],
      // 选中的行
      selectedIds: [],
      // 加载状态
      loading: false,
      // 分页参数
      page: 1,
      limit: 10,
      total: 0,
      // 对话框
      dialogVisible: false,
      dialogTitle: '',
      // 表单数据
      form: {
        gonghao: '',
        name: '',
        department: '',
        title: '',
        email: '',
        phone: '',
        status: '在职',
        description: ''
      },
      // 表单验证规则
      rules: {
        gonghao: [
          { required: true, message: '请输入工号', trigger: 'blur' },
          { min: 3, max: 20, message: '长度在 3 到 20 个字符', trigger: 'blur' }
        ],
        name: [
          { required: true, message: '请输入姓名', trigger: 'blur' }
        ],
        department: [
          { required: true, message: '请选择部门', trigger: 'change' }
        ],
        title: [
          { required: true, message: '请选择职称', trigger: 'change' }
        ],
        email: [
          { required: true, message: '请输入邮箱', trigger: 'blur' },
          { type: 'email', message: '请输入正确的邮箱地址', trigger: 'blur' }
        ],
        phone: [
          { required: true, message: '请输入联系电话', trigger: 'blur' },
          { pattern: /^1[3-9]\d{9}$/, message: '请输入正确的手机号码', trigger: 'blur' }
        ],
        status: [
          { required: true, message: '请选择状态', trigger: 'change' }
        ]
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    // 获取列表数据
    async getList() {
      this.loading = true
      try {
        const params = {
          page: this.page,
          limit: this.limit,
          ...this.searchForm
        }
        const res = await this.$http.get('jiaoshi/list', { params })
        this.tableData = res.data.list
        this.total = res.data.total
      } catch (error) {
        console.error('获取列表失败:', error)
        this.$message.error('获取列表失败')
      }
      this.loading = false
    },
    // 搜索
    handleSearch() {
      this.page = 1
      this.getList()
    },
    // 重置搜索
    resetSearch() {
      this.searchForm = {
        gonghao: '',
        name: '',
        department: ''
      }
      this.handleSearch()
    },
    // 选择变化
    handleSelectionChange(val) {
      this.selectedIds = val.map(item => item.id)
    },
    // 新增
    handleAdd() {
      this.dialogTitle = '新增教师'
      this.form = {
        gonghao: '',
        name: '',
        department: '',
        title: '',
        email: '',
        phone: '',
        status: '在职',
        description: ''
      }
      this.dialogVisible = true
    },
    // 编辑
    handleEdit(row) {
      this.dialogTitle = '编辑教师'
      this.form = { ...row }
      this.dialogVisible = true
    },
    // 删除
    handleDelete(row) {
      this.$confirm('确认删除该教师信息?', '提示', {
        type: 'warning'
      }).then(() => {
        this.$http.delete(`jiaoshi/delete/${row.id}`).then(() => {
          this.$message.success('删除成功')
          this.getList()
        })
      })
    },
    // 批量删除
    handleBatchDelete() {
      if (!this.selectedIds.length) {
        this.$message.warning('请选择要删除的记录')
        return
      }
      this.$confirm(`确认删除选中的 ${this.selectedIds.length} 条记录?`, '提示', {
        type: 'warning'
      }).then(() => {
        this.$http.post('jiaoshi/delete', this.selectedIds).then(() => {
          this.$message.success('批量删除成功')
          this.getList()
        })
      })
    },
    // 查看详情
    handleView(row) {
      this.$router.push(`/jiaoshi/detail/${row.id}`)
    },
    // 导出
    handleExport() {
      window.location.href = `${this.$http.baseURL}/jiaoshi/export`
    },
    // 提交表单
    handleSubmit() {
      this.$refs.form.validate(async valid => {
        if (valid) {
          try {
            if (this.form.id) {
              await this.$http.put('jiaoshi/update', this.form)
            } else {
              await this.$http.post('jiaoshi/save', this.form)
            }
            this.$message.success('保存成功')
            this.dialogVisible = false
            this.getList()
          } catch (error) {
            console.error('保存失败:', error)
            this.$message.error('保存失败')
          }
        }
      })
    },
    // 分页大小变化
    handleSizeChange(val) {
      this.limit = val
      this.getList()
    },
    // 页码变化
    handleCurrentChange(val) {
      this.page = val
      this.getList()
    }
  }
}
</script>

<style lang="scss" scoped>
.main-content {
  padding: 20px;
  
  .breadcrumb-container {
    margin-bottom: 20px;
  }
  
  .search-box {
    background: #fff;
    padding: 20px;
    border-radius: 4px;
    margin-bottom: 20px;
    box-shadow: 0 2px 12px 0 rgba(0,0,0,0.1);
    
    .search-form {
    display: flex;
      flex-wrap: wrap;
      gap: 10px;
    }
  }

  .action-bar {
    margin-bottom: 20px;
    display: flex;
    gap: 10px;
  }
  
  .table-card {
    margin-bottom: 20px;
    
    .el-table {
      margin-bottom: 20px;
    }
    
    .delete-btn {
      color: #F56C6C;
    }
  }
  
  .pagination-container {
    display: flex;
    justify-content: flex-end;
    margin-top: 20px;
  }
}

/* 响应式布局 */
@media screen and (max-width: 768px) {
  .main-content {
    padding: 10px;
    
    .search-box {
      padding: 15px;
      
      .el-form-item {
        margin-bottom: 10px;
      }
    }
    
    .action-bar {
      flex-wrap: wrap;
    }
  }
}
</style>
