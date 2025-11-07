<template>
  <div>
    <el-container>
      <el-aside width="10%">
        <sidebar></sidebar>
      </el-aside>
      <el-main :style="{'min-height': '800px'}">
        <router-view></router-view>
        <iframe v-if="env === 'production'" src="http://flowable-linan.192.168.42.159.nip.io/flowable-explorer/" style="display: none"></iframe>
      </el-main>
    </el-container>
<!--    <Layout>-->
<!--      <Header id="header">-->
<!--        <TopNavigation></TopNavigation>-->
<!--      </Header>-->
<!--      <Content :style="{'min-height': '800px','margin-top':'5%'}">-->
<!--          <router-view></router-view>-->
<!--      </Content>-->
<!--    </Layout>-->
  </div>
</template>

<script>
  import Sidebar from './Sidebar'
  // import TopNavigation from './TopNavigation'

  export default {
    data() {
      return {
        username: this.$route.query.username,
        env: process.env.NODE_ENV
      };
    },
    components:{
        // TopNavigation,
        Sidebar
      // IviewTree
    },
    computed:{
    },
    methods:{
    }
  }
</script>
<style scoped>
.el-aside {
    background-color: #D3DCE6;
    color: #333;
    text-align: center;
    line-height: 200px;
}
</style>
