const base = {
    get() {
        return {
            url : "http://192.168.240.40:8080/management-system/",
            name: "management-system",
            // 退出到首页链接
            indexUrl: 'http://192.168.240.40:8080/management-system/front/index.html'
        };
    },
    getProjectName(){
        return {
            projectName: "虚拟仿真实训教学管理平台"
        } 
    }
}
export default base
