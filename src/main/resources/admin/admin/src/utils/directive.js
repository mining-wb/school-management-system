import Vue from 'vue'
import { hasPermission } from './permission'
import storage from './storage'

// v-permission 指令
Vue.directive('permission', {
  inserted(el, binding) {
    const { value } = binding
    const userInfo = storage.get('userInfo')
    const role = userInfo ? userInfo.role : null
    
    if (value && !hasPermission(role, value.menu, value.operation)) {
      el.parentNode && el.parentNode.removeChild(el)
    }
  }
}) 