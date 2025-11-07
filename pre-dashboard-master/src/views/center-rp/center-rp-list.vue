<template>
  <div id="centreRight1">
    <div class="bg-color-black">
      <div class="d-flex pt-2 pl-2">
        <span style="color:#5cd9e8">
          <icon name="chart-line"></icon>
        </span>
        <div class="d-flex">
          <span class="fs-xl text mx-2">需求模式分布列表</span>
        </div>
      </div>
      <div class="d-flex jc-center body-box">
        <div v-if="flag" >
          <dv-scroll-board :config="config" style="width:4.375rem;height:4.28rem" />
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
      flag: false,
    };
  },
  components: {},
  props: {
    allRps: {
    }
  },
  watch: {
    "allRps": {
      handler(){
        this.generateConfig()
      },
      deep: true,
      // immediate: true,
    }
  },
  async mounted() {
    await this.getRequirePatterns()
    // this.generateConfig()
  },
  methods: {
    async getRequirePatterns(){
      await this.$axios.get(`${process.env.VUE_APP_NODE_ADMIN_URL}/all/api/get-all-rps`).then(res => {
        this.allRps = res.data
      })
      console.log("allRps", this.allRps)
    },
    generateConfig(){
      var counter = {}
      var nameList = {}
      this.allRps.forEach(rp => {
        var nodeId = rp.nodeId
        if(typeof counter[nodeId] === "undefined"){
          counter[nodeId] = 1
          nameList[nodeId] = rp.nodeDescription
        }else{
          counter[nodeId]++
        }
      })
      console.log("counter", counter)

      var header = ["节点名称", "需求模式数量"]
      var rowNum = 7 //表格行数
      var headerHeight=35
      var headerBGC= "#0f1325" //表头
      var oddRowBGC= "#0f1325" //奇数行
      var evenRowBGC= "#171c33" //偶数行
      var index=true
      var columnWidth=[50]
      var align=["center"]

      var data= [
        // ["组件1", "dev-1",],
        // ["组件2", "dev-2",],
        // ["组件3", "dev-3"],
      ]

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
    }
  }
};
</script>

<style lang="scss">
#centreRight1 {
  padding: 0.2rem;
  height: 5.125rem;
  min-width: 3.75rem;
  border-radius: 0.0625rem;
  .bg-color-black {
    height: 4.8125rem;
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
