<template>
  <div>
    <div class="container entryIn" style="background-image: url(http://codegen.caihongy.cn/20201213/be9fc07223494670927b98c1df592666.jpg)">

      <div :class="2 == 1 ? 'left' : 2 == 2 ? 'left center' : 'left right'" style="background-color: rgba(119, 223, 227, 0.14)">
        <div class="entry-form" label-position="left" :label-width="2 == 3 ? '56px' : '0px'">
          <div class="entry-title">
            <h3 style="color:rgba(12, 137, 198, 0.97)">虚拟仿真实训教学管理平台</h3>
          </div>
          
          <div class="entry-buttons">
            <el-button 
              type="primary" 
              @click="goToFrontend()" 
              class="entry-button frontend-btn">
              前台
            </el-button>
            
            <el-button 
              type="success" 
              @click="goToBackend()" 
              class="entry-button backend-btn">
              后台
            </el-button>
          </div>
          
          <div class="entry-description">
            <p style="color:rgba(255, 255, 255, 0.8);text-align:center;font-size:14px;margin-top:30px;">
              请选择您要访问的系统入口
            </p>
          </div>
        </div>
      </div>

    </div>
  </div>
</template>

<script>
export default {
  data() {
    return {
      // 可以添加一些数据
    };
  },
  mounted() {
    this.setInputColor()
  },
  created() {
    this.setInputColor()
  },
  methods: {
    setInputColor(){
      this.$nextTick(()=>{
        document.querySelectorAll('.entryIn .el-input__inner').forEach(el=>{
          el.style.backgroundColor = "rgba(255, 255, 255, 1)"
          el.style.color = "rgba(51, 51, 51, 1)"
          el.style.height = "44px"
          el.style.lineHeight = "44px"
          el.style.borderRadius = "4px"
        })
        document.querySelectorAll('.entryIn .style3 .el-form-item__label').forEach(el=>{
          el.style.height = "44px"
          el.style.lineHeight = "44px"
        })
        document.querySelectorAll('.entryIn .el-form-item__label').forEach(el=>{
          el.style.color = "rgba(21, 22, 23, 1)"
        })
      })
    },
    
    // 跳转到前台
    goToFrontend() {
      // 跳转到前台首页
      window.open('/management-system/front/index.html', '_blank');
    },
    
    // 跳转到后台
    goToBackend() {
      // 跳转到后台登录页面
      this.$router.push('/login');
    }
  }
};
</script>

<style lang="scss" scoped>
.entryIn {
  min-height: 100vh;
  position: relative;
  background-repeat: no-repeat;
  background-position: center center;
  background-size: cover;

  .left {
    position: absolute;
    left: 0;
    top: 0;
    width: 360px;
    height: 100%;

    .entry-form {
      background-color: transparent;
      width: 100%;
      right: inherit;
      padding: 0 12px;
      box-sizing: border-box;
      display: flex;
      justify-content: center;
      flex-direction: column;
    }

    .entry-title {
      text-align: center;
      font-size: 24px;
      margin-bottom: 40px;

      .title {
        margin: 20px 0;
      }
    }

    .entry-buttons {
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      margin: 40px 0;
      width: 100%;
      gap: 24px;
    }

    .entry-button {
      width: 280px !important;
      height: 60px !important;
      font-size: 18px !important;
      border-radius: 8px !important;
      font-weight: bold;
      display: flex;
      align-items: center;
      justify-content: center;
      margin: 0 !important;
      transition: all 0.3s;
      // 覆盖Element UI按钮样式
      ::v-deep .el-button__inner {
        width: 100%;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 0;
      }
    }
    // 前台按钮样式
    .frontend-btn {
      ::v-deep .el-button__inner,
      ::v-deep {
        background: rgba(64, 158, 255, 0.8) !important;
        border-color: rgba(64, 158, 255, 0.8) !important;
        color: #fff !important;
      }
      &:hover, &:focus {
        ::v-deep .el-button__inner,
        ::v-deep {
          background: rgba(64, 158, 255, 1) !important;
          border-color: rgba(64, 158, 255, 1) !important;
        }
      }
    }
    // 后台按钮样式
    .backend-btn {
      ::v-deep .el-button__inner,
      ::v-deep {
        background: rgba(103, 194, 58, 0.8) !important;
        border-color: rgba(103, 194, 58, 0.8) !important;
        color: #fff !important;
      }
      &:hover, &:focus {
        ::v-deep .el-button__inner,
        ::v-deep {
          background: rgba(103, 194, 58, 1) !important;
          border-color: rgba(103, 194, 58, 1) !important;
        }
      }
    }

    .entry-description {
      text-align: center;
      margin-top: 20px;
    }
  }

  .center {
    position: absolute;
    left: 50%;
    top: 50%;
    width: 360px;
    transform: translate3d(-50%,-50%,0);
    height: 446px;
    border-radius: 8px;
  }

  .right {
    position: absolute;
    left: inherit;
    right: 0;
    top: 0;
    width: 360px;
    height: 100%;
  }
}
</style> 