<template>
  <div class="main-content">
    <!-- 面包屑导航 -->
    <div class="breadcrumb-container">
      <el-breadcrumb separator="/">
        <el-breadcrumb-item :to="{ path: '/index' }">首页</el-breadcrumb-item>
        <el-breadcrumb-item>课程管理</el-breadcrumb-item>
      </el-breadcrumb>
    </div>

    <!-- 搜索栏 -->
    <el-card class="search-card" shadow="never">
      <el-form :inline="true" :model="searchForm" class="search-form">
        <el-form-item label="课程章节">
          <el-input v-model="searchForm.kechengzhangjie" placeholder="请输入课程章节" clearable></el-input>
                </el-form-item>
        <el-form-item label="班级名称">
          <el-input v-model="searchForm.banjimingcheng" placeholder="请输入班级名称" clearable></el-input>
                </el-form-item>
          <el-form-item>
          <el-button type="primary" icon="el-icon-search" @click="handleSearch">搜索</el-button>
          <el-button icon="el-icon-refresh" @click="resetSearch">重置</el-button>
          </el-form-item>
      </el-form>
    </el-card>

    <!-- 操作按钮区 -->
    <div class="action-bar">
      <el-button type="primary" icon="el-icon-plus" @click="handleAdd">新增</el-button>
      <el-button type="danger" icon="el-icon-delete" @click="handleBatchDelete" :disabled="!selectedIds.length">批量删除</el-button>
      <el-button type="success" icon="el-icon-download" @click="handleExport">导出</el-button>
                      </div>

    <!-- 数据表格 -->
    <el-card class="table-card" shadow="never">
      <el-table
        :data="tableData"
        border
        stripe
        style="width: 100%"
        @selection-change="handleSelectionChange"
        v-loading="loading"
        height="calc(100vh - 320px)">
        <el-table-column type="selection" width="55" fixed></el-table-column>
        <el-table-column prop="kechengzhangjie" label="课程章节" min-width="180" fixed></el-table-column>
        <el-table-column prop="banjimingcheng" label="班级名称" min-width="150"></el-table-column>
        <el-table-column prop="kechengtupian" label="课程图片" min-width="150">
                    <template slot-scope="scope">
            <el-image 
              style="width: 100px; height: 60px"
              :src="scope.row.kechengtupian"
              fit="cover">
            </el-image>
                    </template>
                  </el-table-column>
        <el-table-column prop="kechengxiangqing" label="课程详情" min-width="200">
                    <template slot-scope="scope">
            <el-tooltip class="item" effect="dark" :content="scope.row.kechengxiangqing" placement="top-start">
              <div class="ellipsis">{{scope.row.kechengxiangqing}}</div>
            </el-tooltip>
                    </template>
                  </el-table-column>
        <el-table-column prop="jiaoshigonghao" label="教师工号" min-width="120"></el-table-column>
        <el-table-column prop="jiaoshixingming" label="教师姓名" min-width="120"></el-table-column>
        <el-table-column prop="clicknum" label="点击次数" min-width="100"></el-table-column>
        <el-table-column label="操作" width="180" fixed="right">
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
    <el-dialog :title="dialogTitle" :visible.sync="dialogVisible" width="60%" :close-on-click-modal="false">
      <el-form :model="form" :rules="rules" ref="form" label-width="100px">
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="课程章节" prop="kechengzhangjie">
              <el-input v-model="form.kechengzhangjie" placeholder="请输入课程章节"></el-input>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="班级名称" prop="banjimingcheng">
              <el-input v-model="form.banjimingcheng" placeholder="请输入班级名称"></el-input>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="教师工号" prop="jiaoshigonghao">
              <el-input v-model="form.jiaoshigonghao" placeholder="请输入教师工号"></el-input>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="教师姓名" prop="jiaoshixingming">
              <el-input v-model="form.jiaoshixingming" placeholder="请输入教师姓名"></el-input>
            </el-form-item>
          </el-col>
        </el-row>
        <el-form-item label="课程图片" prop="kechengtupian">
          <el-upload
            class="avatar-uploader"
            :action="baseUrl + 'file/upload'"
            :show-file-list="false"
            :on-success="handleImageSuccess"
            :before-upload="beforeImageUpload">
            <img v-if="form.kechengtupian" :src="form.kechengtupian" class="avatar">
            <i v-else class="el-icon-plus avatar-uploader-icon"></i>
          </el-upload>
        </el-form-item>
        <el-form-item label="课程视频" prop="kechengshipin">
          <el-upload
            class="upload-demo"
            :action="baseUrl + 'file/upload'"
            :on-success="handleVideoSuccess"
            :before-upload="beforeVideoUpload"
            :limit="1">
            <el-button size="small" type="primary">点击上传</el-button>
            <div slot="tip" class="el-upload__tip">只能上传视频文件，且不超过50MB</div>
          </el-upload>
        </el-form-item>
        <el-form-item label="课程课件" prop="kechengkejian">
          <el-upload
            class="upload-demo"
            :action="baseUrl + 'file/upload'"
            :on-success="handleFileSuccess"
            :before-upload="beforeFileUpload"
            :limit="1">
            <el-button size="small" type="primary">点击上传</el-button>
            <div slot="tip" class="el-upload__tip">文件大小不超过10MB</div>
          </el-upload>
        </el-form-item>
        <el-form-item label="课程详情" prop="kechengxiangqing">
          <el-input type="textarea" v-model="form.kechengxiangqing" rows="4" placeholder="请输入课程详情"></el-input>
        </el-form-item>
        <el-form-item label="教师邮箱" prop="jiaoshiyouxiang">
          <el-input v-model="form.jiaoshiyouxiang" placeholder="请输入教师邮箱"></el-input>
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
import config from '@/utils/config'

export default {
  data() {
    return {
      baseUrl: config.baseUrl,
      // 搜索表单
      searchForm: {
        kechengzhangjie: '',
        banjimingcheng: ''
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
        kechengzhangjie: '',
        banjimingcheng: '',
        kechengtupian: '',
        kechengshipin: '',
        kechengxiangqing: '',
        kechengkejian: '',
        jiaoshigonghao: '',
        jiaoshixingming: '',
        jiaoshiyouxiang: ''
      },
      // 表单验证规则
      rules: {
        kechengzhangjie: [
          { required: true, message: '请输入课程章节', trigger: 'blur' }
        ],
        banjimingcheng: [
          { required: true, message: '请输入班级名称', trigger: 'blur' }
        ],
        kechengxiangqing: [
          { required: true, message: '请输入课程详情', trigger: 'blur' }
        ],
        jiaoshigonghao: [
          { required: true, message: '请输入教师工号', trigger: 'blur' }
        ],
        jiaoshixingming: [
          { required: true, message: '请输入教师姓名', trigger: 'blur' }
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
        const response = await this.$http.get('kechengxinxi/page', { params })
        if (response.data.code === 0) {
          this.tableData = response.data.data.list
          this.total = response.data.data.total
      } else {
          this.$message.error(response.data.msg || '获取数据失败')
        }
      } catch (error) {
        console.error('获取课程列表失败:', error)
        this.$message.error('获取课程列表失败')
      } finally {
        this.loading = false
      }
    },
    // 搜索
    handleSearch() {
      this.page = 1
      this.getList()
    },
    // 重置搜索
    resetSearch() {
      this.searchForm = {
        kechengzhangjie: '',
        banjimingcheng: ''
      }
      this.page = 1
      this.getList()
    },
    // 选择变化
    handleSelectionChange(val) {
      this.selectedIds = val.map(item => item.id)
    },
    // 新增
    handleAdd() {
      this.dialogTitle = '新增课程'
      this.form = {
        kechengzhangjie: '',
        banjimingcheng: '',
        kechengtupian: '',
        kechengshipin: '',
        kechengxiangqing: '',
        kechengkejian: '',
        jiaoshigonghao: '',
        jiaoshixingming: '',
        jiaoshiyouxiang: ''
      }
      this.dialogVisible = true
    },
    // 编辑
    handleEdit(row) {
      this.dialogTitle = '编辑课程'
      this.form = {...row}
      this.dialogVisible = true
    },
    // 删除
    handleDelete(row) {
      this.$confirm('确认删除该课程?', '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
      }).then(() => {
        this.$http.post('kechengxinxi/delete', [row.id]).then(response => {
          if (response.data.code === 0) {
            this.$message.success('删除成功')
            this.getList()
          } else {
            this.$message.error(response.data.msg || '删除失败')
          }
        })
      }).catch(() => {})
    },
    // 批量删除
    handleBatchDelete() {
      if (!this.selectedIds.length) {
        this.$message.warning('请选择要删除的课程')
        return
      }
      this.$confirm(`确认删除选中的${this.selectedIds.length}个课程?`, '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
      }).then(() => {
        this.$http.post('kechengxinxi/delete', this.selectedIds).then(response => {
          if (response.data.code === 0) {
            this.$message.success('删除成功')
            this.getList()
          } else {
            this.$message.error(response.data.msg || '删除失败')
          }
        })
      }).catch(() => {})
    },
    // 查看
    handleView(row) {
      this.$router.push(`/kechengxinxi/detail/${row.id}`)
    },
    // 导出
    handleExport() {
      window.location.href = `${this.$http.baseURL}/kechengxinxi/export`
    },
    // 提交表单
    handleSubmit() {
      this.$refs.form.validate(valid => {
        if (valid) {
          const url = this.form.id ? 'kechengxinxi/update' : 'kechengxinxi/save'
          this.$http.post(url, this.form).then(response => {
            if (response.data.code === 0) {
              this.$message.success('保存成功')
              this.dialogVisible = false
              this.getList()
            } else {
              this.$message.error(response.data.msg || '保存失败')
            }
          })
        }
      })
    },
    // 处理页码改变
    handleCurrentChange(val) {
      this.page = val
      this.getList()
    },
    // 处理每页条数改变
    handleSizeChange(val) {
      this.limit = val
      this.page = 1
      this.getList()
    },
    // 图片上传成功回调
    handleImageSuccess(res, file) {
      if(res.code === 0) {
        this.form.kechengtupian = res.data
      }
    },
    // 视频上传成功回调
    handleVideoSuccess(res, file) {
      if(res.code === 0) {
        this.form.kechengshipin = res.data
      }
    },
    // 文件上传成功回调
    handleFileSuccess(res, file) {
      if(res.code === 0) {
        this.form.kechengkejian = res.data
      }
    },
    // 图片上传前的验证
    beforeImageUpload(file) {
      const isImage = file.type.indexOf('image') !== -1
      const isLt2M = file.size / 1024 / 1024 < 2

      if (!isImage) {
        this.$message.error('上传图片只能是图片格式!')
        return false
      }
      if (!isLt2M) {
        this.$message.error('上传图片大小不能超过 2MB!')
        return false
      }
      return true
    },
    // 视频上传前的验证
    beforeVideoUpload(file) {
      const isVideo = file.type.indexOf('video') !== -1
      const isLt50M = file.size / 1024 / 1024 < 50

      if (!isVideo) {
        this.$message.error('上传视频只能是视频格式!')
        return false
      }
      if (!isLt50M) {
        this.$message.error('上传视频大小不能超过 50MB!')
        return false
      }
      return true
    },
    // 文件上传前的验证
    beforeFileUpload(file) {
      const isLt10M = file.size / 1024 / 1024 < 10

      if (!isLt10M) {
        this.$message.error('上传文件大小不能超过 10MB!')
        return false
      }
      return true
    }
  }
}
</script>

<style lang="scss" scoped>
.main-content {
  padding: 20px;
  height: 100%;
  box-sizing: border-box;
}

.breadcrumb-container {
  margin-bottom: 20px;
}

.search-card {
  margin-bottom: 20px;
}

.action-bar {
  margin-bottom: 20px;
}

.table-card {
  margin-bottom: 20px;
}

.pagination-container {
  padding: 15px 0;
  text-align: right;
}

.ellipsis {
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  max-width: 200px;
}

.avatar-uploader {
  border: 1px dashed #d9d9d9;
  border-radius: 6px;
  cursor: pointer;
  position: relative;
  overflow: hidden;
  width: 178px;
}

.avatar-uploader:hover {
  border-color: #409EFF;
}

.avatar-uploader-icon {
  font-size: 28px;
  color: #8c939d;
  width: 178px;
  height: 178px;
  line-height: 178px;
  text-align: center;
}

.avatar {
  width: 178px;
  height: 178px;
  display: block;
}

.upload-demo {
  margin-bottom: 10px;
}

.el-upload__tip {
  line-height: 1.2;
  padding-top: 5px;
  color: #909399;
}

.delete-btn {
  color: #F56C6C;
}

.delete-btn:hover {
  color: #f78989;
}

.el-table {
  margin-bottom: 20px;
}

.el-form-item {
  margin-bottom: 22px;
}

.dialog-footer {
  text-align: right;
}
</style>
