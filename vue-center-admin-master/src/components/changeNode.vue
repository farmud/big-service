<template>

  <el-table
    :data="currentNode"
    element-loading-text="Loading"
    border
    fit
    highlight-current-row
  >

    <el-table-column label="" align="center">
      <el-dropdown split-button type="primary" @command="handleNodeChange">
        切换节点
        <el-dropdown-menu slot="dropdown">
          <el-dropdown-item v-for="node in nodeInfos" :command="node.id">{{ node.description }}</el-dropdown-item>
        </el-dropdown-menu>
      </el-dropdown>
    </el-table-column>

    <el-table-column label="节点描述" align="center">
      <template slot-scope="scope">
        {{ scope.row.description }}
      </template>
    </el-table-column>
    <el-table-column label="节点ID" align="center">
      <template slot-scope="scope">
        {{ scope.row.id }}
      </template>
    </el-table-column>
    <el-table-column label="节点IP" align="center">
      <template slot-scope="scope">
        <span>{{ scope.row.ip }}</span>
      </template>
    </el-table-column>
    <el-table-column label="节点位置" align="center">
      <template slot-scope="scope">
        {{ scope.row.location }}
      </template>
    </el-table-column>

  </el-table>

</template>

<script>
export default {
  name: 'ChangeNode',
  props: {
    showCenter: {
      type: Boolean,
      default: true
    },
    showAll: {
      type: Boolean,
      default: true
    }
  },
  data: function() {
    return {
      nodeInfos: [], // 存储所有节点信息
      currentNode: null, // 记录当前节点信息
      rpAddr: null,
      spAddr: null,
      spAlgorithmAddr: null,
      activitiAddr: null,
      flowableAddr: null,
      serviceAddr: null,
      allChoice: {
        description: '查看全部节点资源',
        id: 'all',
        ip: '0.0.0.0',
        location: 'null',
        status: 'CONNECTED'
      }
    }
  },
  mounted() {
    this.getAllConnectedNodes()
  },
  methods: {
    // 获取所有可以访问到的节点信息
    getAllConnectedNodes() {
      const url = process.env.VUE_APP_NODE_ADMIN_URL + '/node/info'
      console.log(url)
      this.axios({
        method: 'get',
        url: url,
        headers: {
          'Content-Type': 'application/json',
          'Access-Control-Allow-Origin': '*'
        }
      }).then(res => {
        this.nodeInfos = res.data.filter((item) => {
          return item['status'] === 'CONNECTED'
        })
        console.log('showCenter', this.showCenter)
        if (this.showAll) {
          this.nodeInfos.push(this.allChoice)
        }
        console.log('nodeInfos', this.nodeInfos)
        if (!this.showCenter) {
          // 默认第一个显示的为center节点
          for (let i = 0; i < this.nodeInfos.length; i++) {
            console.log(this.nodeInfos[i])
            if (this.nodeInfos[i]['id'] === 'center') {
              this.nodeInfos.splice(i, 1)
              break
            }
          }
          this.currentNode = [this.nodeInfos[0]]
        } else {
          // 默认第一个显示的为center节点
          for (let i = 0; i < this.nodeInfos.length; i++) {
            console.log(this.nodeInfos[i])
            if (this.nodeInfos[i]['id'] === 'center') {
              this.currentNode = [this.nodeInfos[i]]
              break
            }
          }
        }

        this.updateRequestUrl()
      })
    },
    // 根据当前选择的节点获取相应的 需求模块url
    updateRequestUrl() {
      console.log('currentNode', this.currentNode)
      if (this.currentNode[0]['id'] === 'all') {
        this.rpAddr = process.env.VUE_APP_NODE_ADMIN_URL + '/all'
        this.spAddr = process.env.VUE_APP_NODE_ADMIN_URL + '/all'
        this.spAlgorithmAddr = process.env.VUE_APP_NODE_ADMIN_URL + '/all'
        this.activitiAddr = process.env.VUE_APP_NODE_ADMIN_URL + '/all'
        this.flowableAddr = process.env.VUE_APP_NODE_ADMIN_URL + '/all'
        this.serviceAddr = process.env.VUE_APP_NODE_ADMIN_URL + '/all'
        console.log('查看全部节点资源')
        this.$emit('myMounted', this.nodeInfos)
        return
      }
      const url = 'http://' + this.currentNode[0]['ip'] + '/module/addrs'
      console.log(url)
      this.$ajax({
        method: 'get',
        url: url,
        headers: {
          'Content-Type': 'application/json',
          'Access-Control-Allow-Origin': '*'
        }
      }).then(res => {
        this.rpAddr = res.data['rpAddr']
        this.spAddr = res.data['spAddr']
        this.spAlgorithmAddr = res.data['spAlgorithmAddr']
        this.activitiAddr = res.data['activitiAddr']
        this.flowableAddr = res.data['flowableAddr']
        this.serviceAddr = res.data['serviceAddr']
        this.$emit('myMounted', this.nodeInfos)
      })
    },
    // 处理下拉菜单切换
    handleNodeChange(command) {
      console.log(command)
      for (let i = 0; i < this.nodeInfos.length; i++) {
        if (this.nodeInfos[i]['id'] === command) {
          this.currentNode = [this.nodeInfos[i]]
          this.updateRequestUrl()
        }
      }
    }
  }
}
</script>

<style scoped>

</style>
