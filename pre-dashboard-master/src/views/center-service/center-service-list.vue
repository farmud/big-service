<template>
  <div>

    <div id="centreRight1">
      <div class="bg-color-black">
        <div class="d-flex pt-2 pl-2">
        <span style="color:#5cd9e8">
          <icon name="chart-line"></icon>
        </span>
          <div class="d-flex">
            <span class="fs-xl text mx-2">服务分布列表</span>
          </div>
        </div>
        <div v-if="!flag" id="loading" style="width:4.375rem;height:4.28rem"></div>
        <div class="d-flex jc-center body-box">
          <div v-if="flag">
            <dv-scroll-board :config="config" style="width:4.375rem;height:4.28rem" />
          </div>
        </div>
      </div>
    </div>
  </div>


</template>

<script>
export default {
  data() {
    return {
      config: {
      },
      // allsvc: [],
      // allCategories: [],
      flag: false,
      // svcParams: {
      //   page: 0,
      //   limit: 10,
      //   name: '',
      //   description: '',
      //   category: '',
      //   provider: ''
      // },
      chart: null,
    };
  },
  props: {
    allsvc: {
    }
  },
  watch: {
    "allsvc": {
      handler(){
        this.generateConfig()
      },
      deep: true,
      // immediate: true,
    }
  },
  components: {},
  async mounted() {
    // this.chart = this.$echarts.init(document.getElementById("loading"));
    // this.chart.showLoading({
    //   text: '列表加载中。。。。',
    //   color: '#1890ff',
    //   textColor: '#808ce0',
    //   maskColor: 'rgba(255,255,255,0)',
    //   zlevel: 0,
    // })
    await this.getServices();
    this.generateConfig();
  },
  methods: {
    async getServices(){
      await this.$axios.get(`${process.env.VUE_APP_NODE_ADMIN_URL}/dashboard/service/classify`).then(res => {
        this.allSvc = res.data

      })
      console.log("center-allsvc", this.allSvc)
    },

    generateConfig(){

      console.log("allsvc", this.allsvc)
      var counter = this.allsvc.nodes
      var nameList = this.allsvc.record

      var header = ["节点名称", "接入服务数量"]
      var rowNum = 7 //表格行数
      var headerHeight=35
      var headerBGC= "#0f1325" //表头
      var oddRowBGC= "#0f1325" //奇数行
      var evenRowBGC= "#171c33" //偶数行
      var index=true
      var columnWidth=[50]
      var align=["center"]

      var data= []

      for(let key  in counter){
        var showdata = []
        showdata.push(nameList[key])
        showdata.push(counter[key])
        data.push(showdata)
        // console.log(key + '---' + counter[key])
      }
      this.config["header"]=header
      this.config["rowNum"]=rowNum
      this.config["headerHeight"]=headerHeight
      this.config["headerBGC"]=headerBGC
      this.config["oddRowBGC"]=oddRowBGC
      this.config["evenRowBGC"]=evenRowBGC
      this.config["index"]=index
      this.config["columnWidth"]=columnWidth
      this.config["align"]=align
      this.config["data"]=data
      console.log("config",this.config)
      this.flag = true
      if(typeof this.allsvc.nodes !== 'undefined'){
        this.chart.hideLoading()
      }
    }
  },

};
</script>

<style lang="scss" scoped>
#centreRight1 {
  padding: 0.2rem;
  height: 5.125rem;
  min-width: 3.75rem;
  border-radius: 0.0625rem;
  .bg-color-black {
    height: 6rem;
    border-radius: 0.125rem;
  }
  .text {
    color: #c3cbde;
  }
  .body-box {
    border-radius: 0.125rem;
    overflow: hidden;
  }
}
</style>
