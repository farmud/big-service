<template>
  <div class="app-container">
    <el-table
      v-loading="listLoading"
      :data="infos"
      element-loading-text="Loading"
      border
      fit
      highlight-current-row
    >
      <el-table-column align="center" label="序号" width="95">
        <template slot-scope="scope">
          {{ scope.$index + 1 }}
        </template>
      </el-table-column>
      <el-table-column label="节点ID" align="center" width="200">
        <template slot-scope="scope">
          {{ scope.row.id }}
        </template>
      </el-table-column>
      <el-table-column label="节点IP" align="center" width="130">
        <template slot-scope="scope">
          <span>{{ scope.row.ip }}</span>
        </template>
      </el-table-column>
      <el-table-column label="节点位置" align="center" width="130">
        <template slot-scope="scope">
          {{ scope.row.location }}
        </template>
      </el-table-column>
      <el-table-column label="节点状态" align="center" width="150">
        <template slot-scope="scope">
          <el-tag :type="scope.row.status | statusFilter">{{ scope.row.status }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="节点描述" align="center" width="400">
        <template slot-scope="scope">
          {{ scope.row.description }}
        </template>
      </el-table-column>
      <el-table-column label="节点操作" align="center" prop="created_at">
        <template slot-scope="scope">
          <el-button
            type="primary"
            @click="onUpdate(scope.row.id, scope.row.ip, scope.row.location, scope.row.description)"
          >修改
          </el-button>
          <el-button @click="onDelete(scope.row.id)">删除</el-button>
          <!--          <el-button type="success" :disabled="allowJump(scope.row.id, scope.row.status)" @click="onJump(scope.row.id)">跳转</el-button>-->
          <!--          :disabled="scope.row.id === 'center' || scope.row.status === 'DISCONNECTED'"-->
        </template>
      </el-table-column>

    </el-table>
    <el-dialog
      title="提示"
      :visible.sync="dialogVisible"
      width="30%"
    >
      <span>确定删除节点</span>
      <span slot="footer" class="dialog-footer">
        <el-button @click="dialogVisible = false">取 消</el-button>
        <el-button type="primary" @click="onDelete1(deleteNodeId)">确 定</el-button>
      </span>
    </el-dialog>
  </div>
</template>

<script>

const backUrl = process.env.VUE_NODE_ADMIN_URL | 'test'
export default {
  filters: {
    statusFilter(status) {
      const statusMap = {
        CONNECTED: 'success',
        DISCONNECTED: 'danger'
      }
      return statusMap[status]
    }
  },
  data() {
    return {
      infos: null,
      listLoading: true,
      dialogVisible: false,
      deleteNodeId: null
    }
  },
  created() {
    this.fetchData()
  },
  methods: {
    fetchData() {
      this.listLoading = true
      // getNodeInfo().then(response => {
      //   this.infos = response.data.infos
      //   this.listLoading = false
      // })
      const url = process.env.VUE_APP_NODE_ADMIN_URL + '/node/info'
      console.log(process.env.VUE_APP_NODE_ADMIN_URL)
      this.axios({
        method: 'get',
        url: url,
        headers: {
          'Content-Type': 'application/json',
          'Access-Control-Allow-Origin': '*'
        }
      }).then(res => {
        console.log(res)
        this.infos = res.data
        this.listLoading = false
      })
    },
    onUpdate(id, ip, location, description) {
      this.$router.push({
        name: 'nodeUpdate',
        params: {
          id: id,
          ip: ip,
          location: location,
          description: description
        }
      })
      // this.$message('update ' + id)
    },
    onDelete(id) {
      this.deleteNodeId = id
      this.dialogVisible = true
    },
    onDelete1(id) {
      const nodeId = id
      const url = process.env.VUE_APP_NODE_ADMIN_URL + '/node/delete'
      this.axios({
        method: 'post',
        url: url,
        headers: {
          'Content-Type': 'application/json'
        },
        // responseType: 'stream',
        data: {
          id: nodeId
        }
      }).then(res => {
        this.dialogVisible = false
        this.fetchData()
      })
    },
    allowJump(id, status) {
      return id === 'center' || status === 'DISCONNECTED'
    },
    onJump(id) {
      const url = process.env.VUE_APP_NODE_FRONT_ADDR + '/#/dashboard?id=' + id
      // window.location.href =
      window.open(url)
    }
  }
}
</script>
