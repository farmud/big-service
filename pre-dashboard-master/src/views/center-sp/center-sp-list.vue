<template>
  <div id="centreRight1">
    <div class="bg-color-black">
      <div class="d-flex pt-2 pl-2">
        <span style="color:#5cd9e8">
          <icon name="chart-line"></icon>
        </span>
        <div class="d-flex">
          <span class="fs-xl text mx-2">服务模式分布列表</span>
        </div>
      </div>
      <div class="d-flex jc-center body-box">
        <div v-if="flag">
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
        // header: ["组件", "分支", "覆盖率"],
        // data: [
        //   ["组件1", "dev-1", "<span  class='colorGrass'>↑75%</span>"],
        //   ["组件2", "dev-2", "<span  class='colorRed'>↓33%</span>"],
        //   ["组件3", "dev-3", "<span  class='colorGrass'>↑100%</span>"],
        //   ["组件4", "rea-1", "<span  class='colorGrass'>↑94%</span>"],
        //   ["组件5", "rea-2", "<span  class='colorGrass'>↑95%</span>"],
        //   ["组件6", "fix-2", "<span  class='colorGrass'>↑63%</span>"],
        //   ["组件7", "fix-4", "<span  class='colorGrass'>↑84%</span>"],
        //   ["组件8", "fix-7", "<span  class='colorRed'>↓46%</span>"],
        //   ["组件9", "dev-2", "<span  class='colorRed'>↓13%</span>"],
        //   ["组件10", "dev-9", "<span  class='colorGrass'>↑76%</span>"]
        // ],
        // rowNum: 7, //表格行数
        // headerHeight: 35,
        // headerBGC: "#0f1325", //表头
        // oddRowBGC: "#0f1325", //奇数行
        // evenRowBGC: "#171c33", //偶数行
        // index: true,
        // columnWidth: [50],
        // align: ["center"]
      },
      spParams: {
        spId:"20",
        spName:"",
        spFunc:"",
        spField:""
      },
      flag: false,
      allSps: [],
    };
  },
  // props: {
  //   allsps: {
  //   }
  // },
  // watch: {
  //   'allsps': {
  //     handler(){
  //       console.log("ddddddd")
  //       this.generateSpConfig()
  //     },
  //     deep: true,
  //     // immediate: true,
  //   },
  // },
  components: {},
  async mounted() {
    await this.getServicePatterns()
    this.generateSpConfig()
  },
  methods: {
    async getServicePatterns(){
      await this.$axios.post(`${process.env.VUE_APP_NODE_ADMIN_URL}/all/findspbyall`,this.spParams).then(res => {
        this.allSps = res.data
        console.log("allSps", this.allSps)
      })
    },
    generateSpConfig(){
      console.log("generateSpConfig")
      var counter = {}
      var nameList = {}
      this.allSps.forEach(sp => {
        if(sp.spProcess === "1"){
          return
        }
        var nodeId = sp.nodeId
        if(typeof counter[nodeId] === "undefined"){
          counter[nodeId] = 1
          nameList[nodeId] = sp.nodeDescription
        }else{
          counter[nodeId]++
        }
      })
      console.log("spCounter", counter)

      var header = ["节点名称", "服务模式数量"]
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

      //test
      // data.push(["中心管理节点",3])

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
