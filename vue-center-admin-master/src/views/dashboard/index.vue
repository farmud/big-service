<template>
  <div class="dashboard-container">
    <!--    <component :is="currentRole"   https://www.baidu.com/>-->
    <!--    <iframe id="predashboard" src="http://127.0.0.1:8888/#/" frameborder="0" scrolling="no" />-->
  </div>
</template>

<script>
import { mapGetters } from 'vuex'
// import adminDashboard from './admin'
// import editorDashboard from './editor'

export default {
  name: 'Dashboard',
  components: {
    // adminDashboard, editorDashboard
  },
  data() {
    return {
      currentRole: 'adminDashboard'
    }
  },
  computed: {
    ...mapGetters([
      'roles'
    ])
  },
  mounted() {
    const oIframe = document.getElementById('predashboard')
    const deviceWidth = document.documentElement.clientWidth
    const deviceHeight = document.documentElement.clientHeight
    oIframe.style.width = (Number(deviceWidth) - 220) + 'px' // 数字是页面布局宽度差值
    oIframe.style.height = (Number(deviceHeight) - 100) + 'px' // 数字是页面布局高度差
    console.log(deviceHeight)
    console.log(deviceWidth)
    // oIframe.style.width = '1366' + 'px'; //数字是页面布局宽度差值
    // oIframe.style.height = '768' + 'px'; //数字是页面布局高度差
  },
  created() {
    if (!this.roles.includes('admin')) {
      this.currentRole = 'editorDashboard'
    }
  }
}
</script>
