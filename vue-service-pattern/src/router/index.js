import Vue from 'vue'
import Router from 'vue-router'
import rpsp from '../components/rpsp'
import TableMain from '../components/TableMain'
import solution from "../components/solution";
import config from "../components/config";
import capacity from "../components/capacity";

Vue.use(Router)

export default new Router({
  routes: [
    {
      path: '/',
      redirect: 'sp',  //重定向：当路由为 / 界面时 跳转 到 Home 界面
    },
    {
      path: '/sp',
      name: '服务模式',
      component: TableMain
    },
    {
      path: '/rpsp',
      name: '偶对表',
      component: rpsp
    },
    {
      path: '/getsolution',
      name: '匹配方案',
      component: solution
    },
    {
      path: '/solution-config',
      name: '匹配参数配置',
      component: config
    },
    {
      path: '/service-capacity',
      name: '服务能力设置',
      component: capacity
    }
  ]
})



// WEBPACK FOOTER //
// ./src/router/index.js