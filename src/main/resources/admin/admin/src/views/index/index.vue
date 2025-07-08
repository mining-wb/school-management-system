export default {
  data() {
    return {
      menuList: [
        {
          name: '首页',
          url: '/index/home',
          icon: 'el-icon-house',
          permissions: ['*']
        },
        {
          name: '个人中心',
          url: '/index/center',
          icon: 'el-icon-user',
          permissions: ['*']
        },
        {
          name: '课程管理',
          url: '/index/kechengxinxi',
          icon: 'el-icon-notebook-2',
          permissions: ['jiaoshi', 'TEACHER', '教师']
        },
        {
          name: '作业管理',
          url: '/index/kechengzuoye',
          icon: 'el-icon-edit-outline',
          permissions: ['jiaoshi', 'TEACHER', '教师']
        },
        {
          name: '试卷管理',
          url: '/index/exampaper',
          icon: 'el-icon-document',
          permissions: ['jiaoshi', 'TEACHER', '教师']
        },
        {
          name: '成绩管理',
          url: '/index/xueshengchengji',
          icon: 'el-icon-data-line',
          permissions: ['jiaoshi', 'TEACHER', '教师']
        },
        {
          name: '错题本',
          url: '/index/examfailrecord',
          icon: 'el-icon-warning',
          permissions: ['jiaoshi', 'TEACHER', '教师']
        }
      ],
      role: '',
      activeUrl: ''
    }
  },
  mounted() {
    this.role = this.$storage.get('role');
    this.activeUrl = this.$route.path;
  },
  methods: {
    hasPermission(permissions) {
      return permissions.includes('*') || permissions.includes(this.role);
    },
    menuActive(url) {
      this.activeUrl = url;
      this.$router.push({ path: url });
    }
  }
} 