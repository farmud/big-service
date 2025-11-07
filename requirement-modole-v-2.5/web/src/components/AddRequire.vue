<template>
  <div id="add-require">
    <h1>目标树</h1>
    <br>
    <tree-table :data="goalTree" :isTree="true" @submit="uploadGoalTree"></tree-table>
    <br/>
  </div>
</template>

<script>
import TreeTable from './TreeTable'
export default {
  name: "AddRequire",
  components:{
    TreeTable,
  },
  data(){
    return {
      goalTree: [{
        id:0,
        goal:{
          content: "goal",
          restricts:[],
        },
        children:[],
      }],
    }
  },
  methods:{
    uploadGoalTree(){
      this.axios.post(`${process.env.VUE_APP_BASE_URL}/api/upload-goal-tree`, {
        user:'test_require1',
        // user:this.$route.query.userId,
        data: this.goalTree
      }).then((response) => {
        this.$message({
          message: '提交成功',
          type: 'success'
        });
        console.log({
          // user:this.$route.query.userId,
          user:'test_require1',
          data: this.goalTree
        })
      }).catch((respose) => {
        this.$message.error('提交失败');
      });
    },
  }
}
</script>

<style scoped>
#add-require {
  text-align: center;
}

</style>