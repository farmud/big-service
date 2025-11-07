/** When your routing table is too long, you can split it into small modules**/

import Layout from '@/layout'

const spNewRouter = [
  {
    path: '/service-pattern/TableMain',
      component: () => import('@/views/service-pattern/TableMain'),
    name: 'sp',
    meta: {
      title: '服务模式维护', noCache: true, icon: 'form'
    }
  },
  {
    path: '/service-pattern/rpsp',
      component: () => import('@/views/service-pattern/rpsp'),
    name: 'rpsp',
    meta: {
      title: '偶对表维护', noCache: true, icon: 'form'
    }
  },
]

export default spNewRouter
