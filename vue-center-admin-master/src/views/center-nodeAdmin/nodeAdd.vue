<template>
  <div class="app-container">
    <el-form ref="form" :model="form" label-width="120px" :rules="rules">
      <el-form-item label="节点IP" prop="nodeIP">
        <el-input v-model="form.ip" />
      </el-form-item>
      <el-form-item label="节点位置">
        <el-select v-model="form.location" placeholder="请选择你的位置">
          <el-option label="哈尔滨" value="harbin" />
          <el-option label="威海" value="shanghai" />
          <el-option label="上海" value="shanghai" />
          <el-option label="北京" value="beijing" />
        </el-select>
      </el-form-item>
      <el-form-item label="节点描述">
        <el-input v-model="form.description" type="textarea" />
      </el-form-item>
      <el-form-item label="节点分配ID">
        <el-input v-model="form.id" readonly />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" @click="onSubmit">提交</el-button>
        <el-button @click="onCancel">取消</el-button>
      </el-form-item>
    </el-form>
  </div>
</template>

<script>

export default {
  data() {
    return {
      // form: {
      //   ip: '10.111.1.244',
      //   location: 'harbin',
      //   description: '一个IOS节点'
      // },
      form: {
        ip: null,
        location: null,
        description: null,
        id: null
      },
      rules: {
        nodeIP: [
          {
            required: true,
            message: '节点IP不能为空',
            trigger: 'blur'
          }
        ]
      }
    }
  },
  methods: {
    onSubmit() {
      const ip = this.form.ip
      const location = this.form.location
      const description = this.form.description
      const url = process.env.VUE_APP_NODE_ADMIN_URL + '/node/add'
      this.axios({
        method: 'post',
        url: url,
        headers: {
          'Content-Type': 'application/json'
        },
        // responseType: 'stream',
        data: {
          ip: ip,
          location: location,
          description: description
        }
      }).then(res => {
        console.log(res.data)
        this.form.id = res.data
        // this.$message(nodeid)
      })
    },
    onCancel() {
      this.form.id = ''
      this.form.ip = ''
      this.form.location = ''
      this.form.description = ''
    }
  }
}
</script>

<style scoped>
.line{
  text-align: center;
}
</style>

