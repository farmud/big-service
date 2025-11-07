import request from '@/utils/request'

export function getNodeInfo(params) {
  return request({
    url: '/node/info',
    method: 'get',
    params
  })
}

