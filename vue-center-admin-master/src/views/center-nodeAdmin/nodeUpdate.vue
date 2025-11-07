<template>
  <div class="app-container">
    <el-form ref="form" :model="form" label-width="120px">
      <el-form-item label="节点ID">
        <el-input v-model="form.id" readonly/>
      </el-form-item>
      <el-form-item label="节点IP">
        <el-input v-model="form.ip" />
      </el-form-item>
      <el-form-item label="节点位置">
        <el-select v-model="form.location" placeholder="请选择你的位置">
          <el-option label="哈尔滨" value="harbin" />
          <el-option label="上海" value="shanghai" />
          <el-option label="北京" value="beijing" />
        </el-select>
      </el-form-item>
      <el-form-item label="节点描述">
        <el-input v-model="form.description" type="textarea" />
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
      form: {
        id: '',
        ip: '',
        location: '',
        description: ''
      }
    }
  },
  beforeRouteEnter(to, from, next) {
    // console.log(from.path)
    // console.log(to.path)
    // console.log(to.params)
    // console.log(from.params)
    // 因为当钩子执行前，组件实例还没被创建
    // vm 就是当前组件的实例相当于上面的 this，所以在 next 方法里你就可以把 vm 当 this 来用了。
    next(vm => {
      vm.form.id = vm.$route.params.id
      vm.form.ip = vm.$route.params.ip
      vm.form.location = vm.$route.params.location
      vm.form.description = vm.$route.params.description
    })
  },
  methods: {
    onSubmit() {
      // this.form.ip = this.$route.params.ip
      const id = this.form.id
      const ip = this.form.ip
      const location = this.form.location
      const description = this.form.description
      const url = process.env.VUE_APP_NODE_ADMIN_URL + '/node/update'
      this.axios({
        method: 'post',
        url: url,
        headers: {
          'Content-Type': 'application/json'
        },
        // responseType: 'stream',
        data: {
          id: id,
          ip: ip,
          location: location,
          description: description
        }
      }).then(res => {
        console.log(res)
        if(res.data == "success"){
          this.$router.push({name: 'nodeInfo'})
        }else{
          alert("更新失败")
        }
        // this.$message(nodeid)
      })
    },
    onCancel() {
      this.$router.push({ name: 'nodeInfo' })
    }
  }
}
</script>

<style scoped>
  .line{
    text-align: center;
  }
</style>

