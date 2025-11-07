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
  {
    name: 'service_type',
    component: () => import('./view/service_type'),
    meta: {
      title: '服务类型'
    }
  },
  {
    name: 'service_binding',
    component: () => import('./view/service_binding'),
    meta: {
      title: '服务绑定'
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
