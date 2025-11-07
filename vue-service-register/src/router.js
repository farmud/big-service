import Vue from 'vue';
import Router from 'vue-router';

Vue.use(Router);

const routes = [
  {
    path: '*',
    redirect: '/service'
  },
  {
    name: 'category',
    component: () => import('./view/category'),
    meta: {
      title: '服务类别'
    }
  },
  {
    name: 'service',
    component: () => import('./view/service'),
    meta: {
      title: '服务列表'
    }
  },
  {
    name: 'api',
    component: () => import('./view/api'),
    meta: {
      title: '服务接口'
    }
  },
  {
    name: 'provider',
    component: () => import('./view/provider'),
    meta: {
      title: '服务提供方'
    }
  },
  // {
  //   name: 'service_type',
  //   component: () => import('./view/service_type'),
  //   meta: {
  //     title: '服务类型'
  //   }
  // },
  // {
  //   name: 'service_binding',
  //   component: () => import('./view/service_binding'),
  //   meta: {
  //     title: '服务绑定'
  //   }
  // },
  {
    name: 'service_solution1',
    component: () => import('./view/service_solution'),
    meta: {
      title: '服务方案1'
    }
  },
  {
    name: 'service_solution2',
    component: () => import('./view/service_solution2'),
    meta: {
      title: '服务方案2'
    }
  },
  {
    name: 'service_input',
    component: () => import('./view/service_input'),
    meta: {
      title: '服务输入输出'
    }
  }
];

// add route path
routes.forEach(route => {
  route.path = route.path || '/' + (route.name || '');
});

const router = new Router({ routes });

router.beforeEach((to, from, next) => {
  const title = to.meta && to.meta.title;
  if (title) {
    document.title = title;
  }
  next();
});

export {
  router
};
// import Vue from "vue";
// import VueRouter from "vue-router";
//
// Vue.use(VueRouter);
// // Router的内置属性
//
// const Category = () => import("./view/category/index.vue");
// // const API = () => import("./view/api/index.vue");
//
// export default new VueRouter({
//   // mode: 'hash',  //要使用hash模式还是 history模式 我们一般情况下还是用 hash模式 history在后台支持的情况下可以开启
//   base: process.env.BASE_URL,  // 应用的基路径。例如，如果整个单页应用服务在 /app/ 下，然后 base 就应该设为 "/app/"
//   routes: [              //这就是真正写路由的地方了
//     {
//       path: '/home',
//       component: Category,
//       children: [
//         {
//           path: 'category',
//           name: 'category',
//           component: Category,
//         },
//
//
//       ]
//     },
//     {
//       path: '/',        //  当路由是/的时候 我们匹配哪个组件(这里是Home.vue)
//       name: 'category',
//       component: Category
//       // name: 'login',
//       // component: Login
//     }
//   ]
// })
