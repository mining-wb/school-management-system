<template>
  <div class="main-content">
    <!-- 标题 -->
    <div class="title">
      <el-breadcrumb separator-class="el-icon-arrow-right">
        <el-breadcrumb-item :to="{ path: '/index' }">首页</el-breadcrumb-item>
        <el-breadcrumb-item>{{title}}</el-breadcrumb-item>
      </el-breadcrumb>
    </div>
    <!-- 添加按钮 -->
    <div class="add-btn" style="margin: 10px 0;">
      <el-button type="primary" @click="addOrUpdateHandler()">+ 添加</el-button>
    </div>
    <!-- 列表 -->
    <div class="table-content">
      <el-table
        :data="dataList"
        border
        v-loading="dataListLoading"
        style="width: 100%;">
        <el-table-column
          prop="permissionName"
          header-align="center"
          align="center"
          label="权限名称">
        </el-table-column>
        <el-table-column
          prop="permissionCode"
          header-align="center"
          align="center"
          label="权限代码">
        </el-table-column>
        <el-table-column
          prop="permissionType"
          header-align="center"
          align="center"
          label="权限类型">
          <template slot-scope="scope">
            <el-tag v-if="scope.row.permissionType === 'menu'">菜单</el-tag>
            <el-tag v-else-if="scope.row.permissionType === 'button'" type="success">按钮</el-tag>
            <el-tag v-else type="info">其他</el-tag>
          </template>
        </el-table-column>
        <el-table-column
          prop="description"
          header-align="center"
          align="center"
          label="权限描述">
        </el-table-column>
        <el-table-column
          fixed="right"
          header-align="center"
          align="center"
          width="150"
          label="操作">
          <template slot-scope="scope">
            <el-button
              size="mini"
              type="text"
              @click="addOrUpdateHandler(scope.row.id)">修改</el-button>
            <el-button
              size="mini"
              type="text"
              @click="deleteHandler(scope.row.id)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>
      <!-- 分页 -->
      <el-pagination
        @size-change="sizeChangeHandle"
        @current-change="currentChangeHandle"
        :current-page="pageIndex"
        :page-sizes="[10, 20, 50, 100]"
        :page-size="pageSize"
        :total="totalPage"
        layout="total, sizes, prev, pager, next, jumper"
        style="margin-top: 20px;">
      </el-pagination>
    </div>
    <!-- 弹窗 -->
    <el-dialog
      :title="!dataForm.id ? '添加' : '修改'"
      :close-on-click-modal="false"
      :visible.sync="addOrUpdateVisible">
      <el-form
        :model="dataForm"
        :rules="dataRule"
        ref="dataForm"
        @keyup.enter.native="dataFormSubmit()"
        label-width="100px">
        <el-form-item label="权限名称" prop="permissionName">
          <el-input v-model="dataForm.permissionName" placeholder="权限名称"></el-input>
        </el-form-item>
        <el-form-item label="权限代码" prop="permissionCode">
          <el-input v-model="dataForm.permissionCode" placeholder="权限代码"></el-input>
        </el-form-item>
        <el-form-item label="权限类型" prop="permissionType">
          <el-select v-model="dataForm.permissionType" placeholder="请选择权限类型">
            <el-option label="菜单" value="menu"></el-option>
            <el-option label="按钮" value="button"></el-option>
            <el-option label="其他" value="other"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="权限描述" prop="description">
          <el-input type="textarea" v-model="dataForm.description" placeholder="权限描述"></el-input>
        </el-form-item>
      </el-form>
      <span slot="footer" class="dialog-footer">
        <el-button @click="addOrUpdateVisible = false">取消</el-button>
        <el-button type="primary" @click="dataFormSubmit()">确定</el-button>
      </span>
    </el-dialog>
  </div>
</template>

<script>
export default {
  data() {
    return {
      title: '权限管理',
      dataList: [],
      pageIndex: 1,
      pageSize: 10,
      totalPage: 0,
      dataListLoading: false,
      addOrUpdateVisible: false,
      dataForm: {
        id: '',
        permissionName: '',
        permissionCode: '',
        permissionType: '',
        description: ''
      },
      dataRule: {
        permissionName: [
          { required: true, message: '权限名称不能为空', trigger: 'blur' }
        ],
        permissionCode: [
          { required: true, message: '权限代码不能为空', trigger: 'blur' }
        ],
        permissionType: [
          { required: true, message: '权限类型不能为空', trigger: 'change' }
        ]
      }
    }
  },
  created() {
    this.getDataList()
  },
  methods: {
    // 获取数据列表
    getDataList() {
      this.dataListLoading = true
      this.$http({
        url: this.$http.adornUrl('/permission/list'),
        method: 'get',
        params: this.$http.adornParams({
          page: this.pageIndex,
          limit: this.pageSize
        })
      }).then(({data}) => {
        if (data && data.code === 0) {
          this.dataList = data.data.list
          this.totalPage = data.data.total
        }
        this.dataListLoading = false
      })
    },
    // 每页数
    sizeChangeHandle(val) {
      this.pageSize = val
      this.pageIndex = 1
      this.getDataList()
    },
    // 当前页
    currentChangeHandle(val) {
      this.pageIndex = val
      this.getDataList()
    },
    // 添加/修改
    addOrUpdateHandler(id) {
      this.addOrUpdateVisible = true
      this.$nextTick(() => {
        this.$refs['dataForm'].resetFields()
        if (id) {
          this.$http({
            url: this.$http.adornUrl('/permission/info/' + id),
            method: 'get',
            params: this.$http.adornParams()
          }).then(({data}) => {
            if (data && data.code === 0) {
              this.dataForm = data.data
            }
          })
        }
      })
    },
    // 表单提交
    dataFormSubmit() {
      this.$refs['dataForm'].validate((valid) => {
        if (valid) {
          this.$http({
            url: this.$http.adornUrl('/permission/' + (this.dataForm.id ? 'update' : 'save')),
            method: 'post',
            data: this.$http.adornData(this.dataForm)
          }).then(({data}) => {
            if (data && data.code === 0) {
              this.$message({
                message: '操作成功',
                type: 'success',
                duration: 1500,
                onClose: () => {
                  this.addOrUpdateVisible = false
                  this.getDataList()
                }
              })
            } else {
              this.$message.error(data.msg)
            }
          })
        }
      })
    },
    // 删除
    deleteHandler(id) {
      this.$confirm('确定删除该记录？', '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
      }).then(() => {
        this.$http({
          url: this.$http.adornUrl('/permission/delete/' + id),
          method: 'post',
          data: this.$http.adornData()
        }).then(({data}) => {
          if (data && data.code === 0) {
            this.$message({
              message: '操作成功',
              type: 'success',
              duration: 1500,
              onClose: () => {
                this.getDataList()
              }
            })
          } else {
            this.$message.error(data.msg)
          }
        })
      })
    }
  }
}
</script>

<style scoped>
.main-content {
  padding: 20px;
}

.title {
  margin-bottom: 20px;
}

.table-content {
  background: #fff;
  padding: 20px;
  border-radius: 4px;
  box-shadow: 0 2px 12px 0 rgba(0,0,0,.1);
}
</style> 