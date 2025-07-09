<template>
  <el-dialog
    :title="!dataForm.id ? '新增' : '修改'"
    :close-on-click-modal="false"
    :visible.sync="visible">
    <el-form :model="dataForm" :rules="dataRule" ref="dataForm" @keyup.enter.native="dataFormSubmitHandle()" label-width="100px">
      <el-form-item label="权限名称" prop="permissionName">
        <el-input v-model="dataForm.permissionName" placeholder="权限名称"></el-input>
      </el-form-item>
      <el-form-item label="权限编码" prop="permissionCode">
        <el-input v-model="dataForm.permissionCode" placeholder="权限编码"></el-input>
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
      <el-button @click="visible = false">取消</el-button>
      <el-button type="primary" @click="dataFormSubmitHandle()">确定</el-button>
    </span>
  </el-dialog>
</template>

<script>
export default {
  data () {
    return {
      visible: false,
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
          { required: true, message: '权限编码不能为空', trigger: 'blur' }
        ],
        permissionType: [
          { required: true, message: '权限类型不能为空', trigger: 'change' }
        ]
      }
    }
  },
  methods: {
    init (id,type) {
      this.dataForm.id = id || ''
      this.visible = true
      this.$nextTick(() => {
        this.$refs['dataForm'].resetFields()
        if (this.dataForm.id) {
          // 修改
          this.$http({
            url: this.$http.adornUrl(`/permission/info/${this.dataForm.id}`),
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
    dataFormSubmitHandle () {
      this.$refs['dataForm'].validate((valid) => {
        if (valid) {
          this.$http({
            url: this.$http.adornUrl(`/permission/${!this.dataForm.id ? 'save' : 'update'}`),
            method: 'post',
            data: this.$http.adornData(this.dataForm)
          }).then(({data}) => {
            if (data && data.code === 0) {
              this.$message({
                message: '操作成功',
                type: 'success',
                duration: 1500,
                onClose: () => {
                  this.visible = false
                  this.$emit('refreshDataList')
                }
              })
            } else {
              this.$message.error(data.msg)
            }
          })
        }
      })
    }
  }
}
</script> 