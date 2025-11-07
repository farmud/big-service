<!--<template>-->
<!--  <img alt="Vue logo" src="./assets/logo.png">-->
<!--  <HelloWorld msg="Welcome to Your Vue.js App"/>-->
<!--</template>-->

<!--<script>-->
<!--import HelloWorld from './components/HelloWorld.vue'-->

<!--export default {-->
<!--  name: 'App',-->
<!--  components: {-->
<!--    HelloWorld-->
<!--  }-->
<!--}-->
<!--</script>-->

<!--<style>-->
<!--#app {-->
<!--  font-family: Avenir, Helvetica, Arial, sans-serif;-->
<!--  -webkit-font-smoothing: antialiased;-->
<!--  -moz-osx-font-smoothing: grayscale;-->
<!--  text-align: center;-->
<!--  color: #2c3e50;-->
<!--  margin-top: 60px;-->
<!--}-->
<!--</style>-->
<template>
  <el-container id="app">
    <el-header>
      <el-menu :default-active="this.$route.path" router class="el-menu-demo" mode="horizontal" @select="handleSelect">
        <el-menu-item v-for="(item,i) in menu" :key="i" :index="item.path">{{item.label}}</el-menu-item>
      </el-menu>
    </el-header>
    <el-main id="main_div">
      <router-view />
    </el-main>
    <el-footer>

    </el-footer>
  </el-container>
</template>

<script>
// import HelloWorld from './components/HelloWorld.vue'

export default {
  name: 'app',
  components: {

  },
  data() {
    return {
      menu:[
        {path:"service",label:"服务列表"},
        {path:"category",label:"服务类别"},
        {path:"provider",label:"服务提供方"},
        {path:"api",label:"服务接口"},
        {path:"service_solution1",label:"服务方案1"},
        {path:"service_solution2",label:"服务方案2"},
        // {path:"service_type",label:"服务类型"},
        // {path:"service_binding",label:"服务绑定"},
        {path:"service_input",label:"服务输入输出"}
      ]
    };
  },
  methods: {
    handleSelect(key, keyPath) {
      console.log(key, keyPath);
    }
  }
}
</script>

<style>
#app {
  font-family: 'Avenir', Helvetica, Arial, sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
  text-align: center;
  color: #2c3e50;
  margin-top: 60px;
}
</style>
