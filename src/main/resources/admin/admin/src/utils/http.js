import axios from 'axios'
import router from '@/router/router-static'
import storage from '@/utils/storage'

const http = axios.create({
    timeout: 1000 * 86400,
    withCredentials: true,
    baseURL: 'http://192.168.197.40:8080/management-system',
    headers: {
        'Content-Type': 'application/json; charset=utf-8'
    }
})
// 请求拦截
http.interceptors.request.use(config => {
    config.headers['Token'] = storage.get('Token') // 请求头带上token
    return config
}, error => {
    return Promise.reject(error)
})
// 响应拦截
http.interceptors.response.use(response => {
    if (response.data && response.data.code === 401) { // 401, token失效
        router.push({ name: 'login' }).catch(err => {
            if (err.name !== 'NavigationDuplicated') {
                throw err;
            }
        });
    }
    return response
}, error => {
    return Promise.reject(error)
})

// URL装饰方法
http.adornUrl = (url) => {
    return url
}

// 请求参数装饰方法
http.adornParams = (params = {}, openDefultParams = true) => {
    var defaults = {
        't': new Date().getTime()
    }
    return openDefultParams ? { ...defaults, ...params } : params
}

// 请求数据装饰方法
http.adornData = (data = {}, openDefultdata = true) => {
    var defaults = {
        't': new Date().getTime()
    }
    return openDefultdata ? { ...defaults, ...data } : data
}

export default http