<template>
  <el-container>
    <el-header>
      <p>当前登陆的用户：{{ this.$store.getters.userinfo.name }}</p>
      <p>用户拥有的角色：{{ roles.join(',') }}</p>
    </el-header>
    <el-main>
      <el-row>
        <el-table
          :data="solution_list"
          style="width: 100%;"
          border
        >
          <el-table-column width="50">
            <template slot-scope="scope">
              <span>{{ scope.$index + 1 }}</span>
            </template>
          </el-table-column>
          <el-table-column
            property="description"
            label="方案描述"
          />
          <el-table-column
            label="发起者"
          >
            <template slot-scope="scope">
              <span style="margin-left: 10px">{{ scope.row.creator.viewName }}</span>
            </template>
          </el-table-column>
          <el-table-column
            label="状态"
          >
            <template slot-scope="scope">
              <span style="margin-left: 10px">{{ stateMap[scope.row.state] }}</span>
            </template>
          </el-table-column>
          <el-table-column
            label="方案创建时间"
          >
            <template slot-scope="scope">
              <span style="margin-left: 10px">{{ scope.row.createTimestamp | formatDate }}</span>
            </template>
          </el-table-column>
          <el-table-column
            label="方案启动时间"
          >
            <template slot-scope="scope">
              <span style="margin-left: 10px">{{ scope.row.startTimestamp | formatDate }}</span>
            </template>
          </el-table-column>
        </el-table>
        <el-table
          :data="taskList"
          style="width: 100%;"
          highlight-current-row
          border
          @current-change="handleCurrentChange"
        >
          <el-table-column type="index" width="50" />
          <el-table-column
            label="服务名称"
            width="120"
          >
            <template slot-scope="scope">
              <span>{{ scope.row.serviceInfo.serviceName }}</span>
            </template>
          </el-table-column>
          <el-table-column
            label="服务描述"
          >
            <template slot-scope="scope">
              <span>{{ scope.row.serviceInfo.textDescription }}</span>
            </template>
          </el-table-column>
          <el-table-column
            label="服务领域"
          >
            <template slot-scope="scope">
              <el-tag
                v-for="(catelogy,index) in scope.row.serviceInfo.categoryMappings"
                :key="index"
                :type="catelogy.fullLink?'success':'info'"
                size="mini"
              >
                {{ catelogy.category.catelogyName }}
              </el-tag>
            </template>
          </el-table-column>
          <el-table-column
            label="服务当前结果"
          >
            <template slot-scope="scope">
              <span>{{ scope.row.currentValue }}</span>
            </template>
          </el-table-column>
        </el-table>
      </el-row>

<!--      <el-row v-if="status!=null && serviceInfo!=null && serviceInfo.apis!=null">-->
<!--        <el-col :span="12">-->
<!--          <el-table-->
<!--            :data="serviceInfo.apis"-->
<!--            style="width: 100%;"-->
<!--            height="450"-->
<!--            border-->
<!--          >-->
<!--            <el-table-column type="index" width="50" />-->
<!--            <el-table-column prop="description" label="接口描述" />-->
<!--            <el-table-column label="操作" width="90">-->
<!--              <template slot-scope="scope">-->
<!--                <button v-if="scope.row.apiType=='FINISH'" @click="finishAPI(scope.row,status.sessionId,status.serviceInfo)">结束服务</button>-->
<!--                <button v-if="scope.row.apiType=='VIEW'" @click="viewAPI(scope.row,status.sessionId)">执行该服务</button>-->
<!--              </template>-->
<!--            </el-table-column>-->
<!--          </el-table>-->
<!--        </el-col>-->
<!--        <el-col :span="12">-->
<!--          <iframe v-if="whenView" :src="sub_url" width="100%" height="450px" />-->
<!--        </el-col>-->
<!--      </el-row>-->
<!--      <el-row v-if="status!=null && status.serviceInfo!=null && status.serviceInfo.apis!=null">-->
<!--        <el-col :span="12">-->
<!--          <el-table-->
<!--            :data="filterApi(status.serviceInfo.apis)"-->
<!--            style="width: 100%;"-->
<!--            height="450"-->
<!--            border-->
<!--          >-->
<!--            <el-table-column type="index" width="50" />-->
<!--            <el-table-column prop="description" label="接口描述" />-->
<!--            <el-table-column label="相关角色">-->
<!--              <template slot-scope="scope">-->
<!--                <span>{{ scope.row.roles.map(role=>role.id.name).join(',') }}</span>-->
<!--              </template>-->
<!--            </el-table-column>-->
<!--            <el-table-column label="操作" width="90">-->
<!--              <template slot-scope="scope">-->
<!--                <button v-if="scope.row.apiType=='FINISH'" @click="finishAPI(scope.row,status.sessionId,status.serviceInfo.serviceId)">结束服务</button>-->
<!--                <button v-if="scope.row.apiType=='VIEW'" @click="viewAPI(scope.row,status.sessionId)">执行该服务</button>-->
<!--              </template>-->
<!--            </el-table-column>-->
<!--          </el-table>-->
<!--        </el-col>-->
<!--        <el-col :span="12">-->
<!--          <iframe v-if="whenView" :src="sub_url" width="100%" height="450px" />-->
<!--        </el-col>-->

<!--      </el-row>-->
      <el-row />
<!--      <el-table-->
<!--        :key="tableKey"-->
<!--        v-loading="listLoading"-->
<!--        :data="serviceInfo.apis"-->
<!--        style="width: 100%;"-->
<!--        border-->
<!--      >-->
<!--        <el-table-column width="50">-->
<!--          <template slot-scope="scope">-->
<!--            <span>{{ scope.$index+ 1 }}</span>-->
<!--          </template>-->
<!--        </el-table-column>-->
<!--        <el-table-column prop="description" label="接口描述" />-->
<!--        <el-table-column label="接口类型">-->
<!--          <template slot-scope="scope">-->
<!--            <span>{{ ServiceApiType[scope.row.apiType] }}</span>-->
<!--          </template>-->
<!--        </el-table-column>-->
<!--        <el-table-column label="输入列表">-->
<!--          <template slot-scope="scope">-->
<!--            <el-tag-->
<!--              v-for="(input,index) in uniq(scope.row.hasInput) "-->
<!--              :key="index"-->
<!--              size="mini"-->
<!--            >-->
<!--              {{ input.parameterName }}:{{ input.xsdType }}:{{ input.comment }}-->
<!--            </el-tag>-->
<!--          </template>-->
<!--        </el-table-column>-->
<!--        <el-table-column label="输出类型">-->
<!--          <template slot-scope="scope">-->
<!--            <span>{{ scope.row.hasOutput==null?'':scope.row.hasOutput.xsdType }}-{{ scope.row.hasOutput==null?'':scope.row.hasOutput.comment }}</span>-->
<!--          </template>-->
<!--        </el-table-column>-->
<!--        <el-table-column label="测试">-->
<!--          <template slot-scope="scope">-->
<!--            <el-button v-if="scope.row.apiType == 'REQUEST'" @click="callApiService(scope.row.apiId)">测试</el-button>-->
<!--            <el-button v-if="scope.row.apiType == 'VIEW'" @click="callUiService(scope.row.apiId)">测试</el-button>-->
<!--          </template>-->
<!--        </el-table-column>-->
<!--      </el-table>-->
<!--      <ContextEditor v-model="test.context" />-->
      <form ref="testForm" :action="form.action" :method="form.method" target="testFrame">
        <input v-for="(param,i) in form.params" type="hidden" :key="i" :name="param.name" :value="param.value"/>
      </form>
      <el-row><el-button @click="loadUI">加载UI</el-button></el-row>
      <el-row ><iframe width="100%" height="100%" style="min-height: 800px;overscroll-behavior-y: auto" name="testFrame" ref="testFrame" src="about:blank" /></el-row>
      <el-row><el-button @click="getResult">调用/获取结果</el-button></el-row>
      <p>{{ test.responseText }}</p>
      <p>{{ test.extracted }}</p>
    </el-main>
  </el-container>
</template>
<script>
import request from '@/utils/request2'
import ContextEditor from '../../service-mange/list-service/ContextEditor.vue'
export default {
  components: {
    ContextEditor
  },
  filters: {
    formatDate: function(value) {
      const date = new Date(value)
      if (date.getTime() < new Date(2000, 1, 1).getTime()) {
        return ''
      }
      const y = date.getFullYear()
      let MM = date.getMonth() + 1
      MM = MM < 10 ? ('0' + MM) : MM
      let d = date.getDate()
      d = d < 10 ? ('0' + d) : d
      let h = date.getHours()
      h = h < 10 ? ('0' + h) : h
      let m = date.getMinutes()
      m = m < 10 ? ('0' + m) : m
      let s = date.getSeconds()
      s = s < 10 ? ('0' + s) : s
      return y + '-' + MM + '-' + d + ' ' + h + ':' + m + ':' + s
    }
  },
  data() {
    return {
      solution_list: [],
      stateMap: {
        INITIALIZATION: '待生成', EDITING: '编辑中', CREATED: '已生成', RUNNING: '执行中', FINISH: '执行完毕',
        '': '全部'
      },
      tableData: [],
      roles: [],
      taskList: [],
      status: {},
      responseData: {},
      sub_url: '',
      whenView: false,
      listLoading: false,
      tableKey: 0,
      serviceInfo: { apis: [] },
      ServiceApiType: {
        SYNC_REQUEST: '同步请求', ASYNC_REQUEST: '异步请求', VIEW: '用户界面', FINISH: '结束接口'
      },
      test: {
        testId: 0,
        started: false,
        isUI: false,
        context: [],
        responseText: '',
        extracted: ''
      },
      form: {
        method: 'GET',
        action: '#',
        params: []
      }
    }
  },
  mounted: function() {
    request({
      url: '/solution/query',
      method: 'get',
      params: {
        page: 0,
        limit: 10,
        creator: '',
        description: '',
        state: 'RUNNING'
      }
    }).then(res => {
      this.solution_list = res.content
    }).then(() => request({
      url: `/process/sessions`,
      method: 'get'
    })
    ).then(data => {
      this.tableData = data
      console.log(data)
    }).then(() => {
      return request({
        url: '/group/list',
        method: 'get'
      }).then(
      //   data => {
      //   this.roles = data.filter(dt => dt.users.some(u => u.name == this.$store.getters.userinfo.name)).map(x => x.groupName)
      // }
      ).then(() => {
        request({
          url: '/task/list',
          method: 'get'
        }).then(data => {
          console.log('data:', data)
          console.log('tableData:', this.tableData)
          let taskList = this.tableData.flatMap(o => o.statuses.map(st => { st.sessionId = o.sessionId; return st }))
          console.info('first--tasklist:', taskList)
          taskList = taskList.filter(s => s.serviceStage === 'RUNNING' && data.some(d => s.activityName === d.name))
          // taskList = taskList.filter(s => this.roles.some(r => s.serviceInfo.roles.some(sr => sr.id.name == r)))
          this.taskList = taskList
          this.taskList = taskList
          console.info('tasklist:', taskList)
        })
      })
    })
  },
  computed: {
    apiTemplate: function() {
      return this.serviceInfo
      // const api = this.serviceInfo.apis.find(function(api) {
      //   return api.apiId === this.test.testId
      // }, this)
      // return api == null ? '' : api.templateContext
    },
    fulledTemplate: function() {
      return this.serviceInfo
      // let params = ''
      // for (let i = 0; i < this.test.context.length; i++) {
      //   params = `${params}var ${this.test.context[i].key} = ${this.test.context[i].value};`
      // }
      // params = params + 'return `' + this.apiTemplate.replace(/\\/g, '\\\\') + '`'
      // return new Function(params)()
    }
  },
  methods: {
    finishAPI(api, sessionId, serviceId) {
      // let template = api.templateContext
      // const pattern = /\$\{sessionId\}/
      // let group = null
      // do {
      //   group = template.match(pattern)
      //   if (group != null && group.length > 0) {
      //     template = template.replace(group[0], sessionId)
      //   }
      // } while (group != null && group.length > 0)
      // request({
      //   url: template,
      //   method: 'get'
      // }).then(data => {
      //   return request({
      //     url: `/process/updateSession/${sessionId}/${serviceId}/FINISH`,
      //     method: 'get',
      //     params: {
      //       value: 'finish'
      //     }
      //   })
      // })
      request({
        url: `/process/updateSession/${sessionId}/${serviceId}/FINISH`,
        method: 'get',
        params: {
          value: 'finish'
        }
      })
    },
    viewAPI(api, sessionId) {
      let template = api.templateContext
      const pattern = /\$\{sessionId\}/
      let group = null
      do {
        group = template.match(pattern)
        if (group != null && group.length > 0) {
          template = template.replace(group[0], sessionId)
        }
      } while (group != null && group.length > 0)
      this.sub_url = template
      this.whenView = true
    },
    // handleCurrentChange(val) {
    //   console.log('handleCurrentChange:   ' + val)
    //   console.log(val)
    //   this.status = val
    // },

    async handleCurrentChange(val) {
      this.status = val
      console.log('val: ', val)
      // 后台的 ServiceStatus 加一个字段表示服务所在的节点，此处假设是 nodeId,且后台实现了查询当前节点id、根据节点id获取某些配置的功能
      const currentNodeInfo = await request({
        url: `/nodeInfo/current`,
        method: 'get'
      }) // 假设 后台已实现了 /nodeInfo/current 方法，返回一个json对象，其中包含当前节点的id、service-manage服务的url等
      const currentNodeId = currentNodeInfo['iodId']
      console.log('currentNodeId: ', currentNodeInfo['iodId'])
      // 根据UI服务是否在当前的节点上进行不同请求
      if (currentNodeId === val.nodeId) { // 服务在当前节点上
        console.log('UI服务在当前节点')
        this.serviceInfo = await request({
          url: `/assembleTemplate/currentNode?statusId=${this.status.id}`,
          method: 'get'
        })
        console.log('Before')
        console.log('apiTemplate: ', this.serviceInfo)
        console.log('End')
      } else { // 在其他节点上
        // 方式1 假设 /nodeInfo/{nodeId} 会返回一个对应节点的json对象，其中的serviceManageUrl是service-manage服务的url等
        this.serviceInfo = await request({
          url: `/assembleTemplate/exNode?statusId=${this.status.id}`,
          method: 'get'
        })
        // this.serviceInfo = await request({ // 直接请求远程的服务
        //   url: `${remoteConfig.serviceManageUrl}/service/${val.serviceInfo}`,
        //   method: 'get'
        // })

        // 方式2 在后台新增一个 /service/remote/${nodeId}/${serviceId} 的接口，用于获取其他节点的服务信息
        // this.serviceInfo = await request({ // 直接请求远程的服务
        //   url: `/service/remote/${val.nodeId}/${val.serviceInfo}`,
        //   method: 'get'
        // })
        console.log(this.serviceInfo)
      }
    },

    continueExecute(session) {
      this.$http.get('/task/list')
        .then(response => response.data)
        .then(data => {
          data.filter(task => task.processId === session.processId).forEach(task => {
            session.statuses.filter(status => status.serviceInfo.serviceName === task.name).forEach(status => {
              // let serviceId = status.serviceInfo.serviceId;
              this.sub_url = `http://${status.serviceInfo.servicePath}/?sessionId=${session.sessionId}`
              console.info(this.sub_url)
            })
          })
        })
    },
    uniq(arr) {
      return Array.from(new Set(arr))
    },
    callApiService(id) {
      this.test.started = true
      this.test.isUI = false
      this.test.testId = id
      this.loadParameters()
    },
    callUiService(id) {
      this.test.started = true
      this.test.isUI = true
      this.test.testId = id
      this.loadParameters()
    },
    loadParameters() {
      const template = JSON.parse(this.apiTemplate)
      const has_input = template.has_input || []
      const params = []
      params.push({
        key: 'sessionId',
        value: '\"12345678\"'
      })
      for (let i = 0; i < has_input.length; i++) {
        params.push({
          key: `param_${has_input[i].parameter_name}`,
          value: `"${has_input[i].comment}"`
        })
      }
      this.test.context.splice(0, this.test.context.length, ...params)
      // this.test.context.addAll(params)
      console.log(this.test.context)
    },
    loadUI() {
      // const template = JSON.parse(this.apiTemplate)
      // let requestSetting = template['request']
      // requestSetting = JSON.parse(this.fulledTemplate)

      const template = this.apiTemplate
      let requestSetting = template['request']
      requestSetting = this.fulledTemplate
      requestSetting = requestSetting.request
      console.log(requestSetting)
      this.form.method = requestSetting.method
      this.form.action = requestSetting.base_url
      if (requestSetting.query_params) {
        for (let key in requestSetting.query_params) {
          this.form.params.push({
            name: key,
            value: requestSetting.query_params[key]
          })
        }
      }
      if (requestSetting.method === 'POST' && requestSetting.body && requestSetting.body.format === 'form-data' && requestSetting.body.context) {
        for (let key in requestSetting.body.context) {
          const value = requestSetting.body.context[key]
          this.form.params.push({
            name: key,
            value: typeof value === 'object' ? JSON.stringify(value) : value
          })
        }
      }
      this.$refs.testForm.submit()
    },
    async getResult() {
      const ret = await request({
        url: `/finishUIService?statusId=${this.status.id}`,
        method: 'get'
      })
      console.log(ret)
      // let api
      // if (this.test.isUI) {
      //   // 调用After接口，获取UI结果
      //   api = this.serviceInfo.apis.find(function(api) {
      //     return api.apiType === 'AFTER'
      //   }, this)
      //   console.log(api)
      // } else {
      //   // 调用该接口，等待结果
      //   api = this.serviceInfo.apis.find(function(api) {
      //     return api.apiId === this.test.testId
      //   }, this)
      // }
      // const ct = {}
      // for (let i = 0; i < this.test.context.length; i++) {
      //   ct[this.test.context[i].key] = this.test.context[i].value
      // }
      // const res = await request({
      //   url: `/testService/${api.apiId}`,
      //   method: 'get',
      //   params: {
      //     context: JSON.stringify(ct)
      //   }
      // })
      // console.log(res)
      // this.test.responseText = res.rawText
      // this.test.extracted = res.result
    }
  }
}
</script>
