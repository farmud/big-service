<template>
  <div id="center">
    <div class="up">
      <div class="bg-color-black item" v-for="item in titleItem" :key="item.title">
        <p class="ml-3 colorBlue fw-b" >{{item.title}}</p>
        <div>
          <dv-digital-flop :config="item.number" style="width:1.25rem;height:.625rem;" />
        </div>
      </div>
      <div id="node_graph" style="width:4rem; height: 4rem;"></div>

    </div>
  </div>
</template>

<script>
// import CenterChart from "@/components/echart/center/centerChartRate";

export default {
  data () {
    return {
      chart: null,
      titleItem: [
        // {
        //   title: "平台节点数量",
        //   id: "node",
        //   number: {
        //     number: [0],
        //     toFixed: 0,
        //     content: "{nt}"
        //   }
        // },
        // {
        //   title: "服务方案数量",
        //   id: "solution",
        //   number: {
        //     number: [0],
        //     toFixed: 0,
        //     content: "{nt}"
        //   }
        // },
        // {
        //   title: "偶对数量",
        //   id: "rpsp",
        //   number: {
        //     number: [0],
        //     toFixed: 0,
        //     content: "{nt}"
        //   }
        // },
      ],
      categories: [0,1],
      graph: {
        links: [
          // {
          //   id: 0,
          //   source: "2",
          //   target: "center",
          // },
          // {
          //   id: 1,
          //   source: "1",
          //   target: "center",
          // }
        ],
        nodes: [
          // {
          //   id: "center",
          //   category: 0,
          //   draggable: true,
          //   itemStyle: null,
          //   name: "中心节点",
          //   symbolSize: 20,
          //   value: 10,
          // },
          // {
          //   id: "1",
          //   category: 1,
          //   draggable: true,
          //   itemStyle: null,
          //   name: "哈尔滨节点",
          //   symbolSize: 20,
          //   value: 10,
          // },
          // {
          //   id: "2",
          //   category: 1,
          //   draggable: true,
          //   itemStyle: null,
          //   name: "威海节点节点",
          //   symbolSize: 20,
          //   value: 10,
          // }
        ]
      },
      nodeLists: [],
      solutionNum: null,
      symbolSize: 20,
    };
  },
  created: function() {
  },
  // props: {
  //   allsvc: {
  //   }
  // },
  // watch: {
  //   "allsvc": {
  //     handler(){
  //       this.generateTitleItem()
  //     },
  //     deep: true,
  //     // immediate: true,
  //   }
  // },
  components: {
  },
  async mounted() {
    await this.getResourceNumber()
    this.generateTitleItem()
    this.setGraphSettings()
    this.draw()
  },
  methods:{
    async getResourceNumber(){
      await this.$axios.get(`${process.env.VUE_APP_NODE_ADMIN_URL}/node/info`).then(res => {
        this.nodeLists = res.data
      })
      await  this.$axios.get(`${process.env.VUE_APP_NODE_ADMIN_URL}/all/solution/query`).then(res => {
        this.solutionNum = res.data.content.length
      })
      // await this.$axios.get(`${process.env.VUE_APP_NODE_ADMIN_URL}/all/`)
      console.log("solution", this.solutionNum)
      console.log("nodeList", this.nodeLists)
    },
    generateTitleItem(){
      console.log("generateTitleItem")
      // console.log("center.allsvc", this.allsvc)
      var nodeTitle = {}
      this.$set(nodeTitle, "title", "平台节点数量")
      var nodeNumber = {}
      this.$set(nodeNumber, "number", [this.nodeLists.length])
      this.$set(nodeNumber, "toFixed", 0)
      this.$set(nodeNumber, "content", "{nt}")
      this.$set(nodeTitle, "number", nodeNumber)
      this.titleItem.push(nodeTitle)

      var solutionTitle = {}
      this.$set(solutionTitle, "title", "服务总数量")
      var solutionNumber = {}
      this.$set(solutionNumber, "number", [421])
      this.$set(solutionNumber, "toFixed", 0)
      this.$set(solutionNumber, "content", "{nt}")
      this.$set(solutionTitle, "number", solutionNumber)
      this.titleItem.push(solutionTitle)

      var rpspTitle = {}
      this.$set(rpspTitle, "title", "服务方案数量")
      var rpspNumber = {}
      this.$set(rpspNumber, "number", [this.solutionNum])
      this.$set(rpspNumber, "toFixed", 0)
      this.$set(rpspNumber, "content", "{nt}")
      this.$set(rpspTitle, "number", rpspNumber)
      this.titleItem.push(rpspTitle)
    },
    setGraphSettings(){
      this.nodeLists.forEach((node, i) => {
        var nodeInfo = {}
        this.$set(nodeInfo, "id", node.id)
        this.$set(nodeInfo, "draggable", true)
        this.$set(nodeInfo, "itemStyle", null)
        this.$set(nodeInfo, "name", node.description)
        this.$set(nodeInfo, "symbolSize", this.symbolSize)
        this.$set(nodeInfo, "value", 10)
        if(node.id === "center"){
          this.$set(nodeInfo, "category", this.categories[0])
        }else{
          this.$set(nodeInfo, "category", this.categories[1])
          var nodeLink = {}
          this.$set(nodeLink, "id", i)
          this.$set(nodeLink, "source", node.id)
          this.$set(nodeLink, "target", "center")
          this.graph.links.push(nodeLink)
        }
        this.graph.nodes.push(nodeInfo)
      })
      console.log(this.graph)
      console.log("setGraphSettings")
    },
    draw(){
      this.chart = this.$echarts.init(document.getElementById("node_graph"));
      this.chart.setOption({
        title: {
          text: '节点拓扑图',
          top: 'bottom',
          left: 'center',
          textStyle: {
            fontSize: 25,
            fontStyle: "normal",
            color: "rgba(83, 117, 238, 1)",
          },
        },
        tooltip: {
          // formatter: "节点名称 : {b}" // 这个b对应node的name，不知道为啥，千万别动
        },
        legend: [{
          data: this.categories
        }],
        animation: false,
        series : [
          {
            name: '节点',
            type: 'graph',
            layout: 'force',
            data: this.graph.nodes,
            links: this.graph.links,
            categories: this.categories,
            roam: true,
            label: {
              position: 'right'
            },
            force: {
              repulsion: 500
            }
          }
        ]
      })
    }
  }
};
</script>

<style lang="scss">
#center {
  display: flex;
  flex-direction: column;
  .up {
    width: 100%;
    display: flex;
    flex-wrap: wrap;
    justify-content: space-around;
    .item {
      border-radius: 0.0625rem;
      padding-top: 0.2rem;
      margin-top: 0.1rem;
      width: 32%;
      height: 0.875rem;
    }
  }
  .down {
    padding: 0.07rem 0.05rem;
    padding-bottom: 0;
    width: 100%;
    display: flex;
    height: 3.1875rem;
    justify-content: space-between;
    .bg-color-black {
      border-radius: 0.0625rem;
    }
    .ranking {
      padding: 0.125rem;
      width: 59%;
    }
    .percent {
      width: 40%;
      display: flex;
      flex-wrap: wrap;
      .item {
        width: 50%;
        height: 1.5rem;
        span {
          margin-top: 0.0875rem;
          display: flex;
          justify-content: center;
        }
      }
      .water {
        width: 100%;
      }
    }
  }


  .select-style {
    width: 3rem;
    margin-right: 0.36rem;
    .el-input__inner {
      border-top-left-radius: 0;
      border-bottom-left-radius: 0;
      border: 1px solid #a1a3ad;
      border-left-width: 0;
      background-color: rgba(0, 0, 0, 0.8);
      font-family: PingFangSC-Regular;
      font-size: 0.15rem;
      color: rgba(255, 255, 255, 0.6);
    }
  }

  .select-popper {
    background-color: #0a0a3c;
    border-radius: 0.08rem;
    border: solid 0.02rem #1c395d;
    font-family: PingFangSC-Regular;
    .el-select-dropdown__item.selected {
      font-family: PingFangSC-Regular;
      font-size: 0.15rem;
      color: rgba(74, 141, 253, 1);
    }
    li {
      color: #fff;
      background: transparent;
      color: #fff;
      font-size: 0.15rem;
    }
    .el-select-dropdown__item:hover,
    .el-select-dropdown__item.hover {
      background-color: rgba(110, 147, 206, 0.2);
      margin-right: 1px;
    }
    .popper__arrow::after {
      border-bottom-color: #0a0a3c;
    }
    .popper__arrow {
      border-bottom-color: #0a0a3c;
    }
    .el-select-dropdown__empty {
      padding: 0.2rem;
      font-size: 0.15rem;
    }
  }
}
</style>
