<template>
  <div id="bottomLeft">
    <div class="bg-color-black">
      <div class="d-flex pt-2 pl-2">
        <div class="d-flex">

        </div>

        <el-row style="width: 100%;">
          <el-col :span="4" >
            <span style="color:#5cd9e8">
            <icon name="chart-bar"></icon>
          </span>
            <span class="fs-xl text mx-2">需求数量变化</span>
          </el-col>
          <el-col :span="2.5" :offset="12">
              <span style="color:#5cd9e8">
                <icon name="align-left"></icon>
              </span><!--                 -->
            <span class="fs-xl text mx-2">当前节点</span>
          </el-col>
          <el-col :span="5">
            <el-select
                :popper-append-to-body="true"
                class="select-style"
                placeholder="请选择节点"
                popper-class="select-popper"
                size="mini"
                v-model="value"
                @change="changeNode()"
            >
              <el-option
                  v-for="item in nodeLists"
                  :key=item.nodeId
                  :label=item.nodeDescription
                  :value=item.nodeId >
              </el-option>
            </el-select>
          </el-col>
        </el-row>

      </div>
      <div>
        <div id="requireGraph" style="width:100%;height:6rem;"></div>
      </div>
    </div>
  </div>
</template>

<script>
import echartMixins from "@/utils/resizeMixins";
import {formatTime} from "@/utils";

export default {
  data() {
    return {
      chart: null,
      category: [
      ],
      curData: [
      ],
      increaseData: [
      ],
      rateData: [
      ],
      allRequires: [],
      nodeRequires: {},
      nodeLists: [
        {
          nodeId: "all",
          nodeDescription: "所有节点"
        }
      ],
      nodeIDName: {},
      value: "",
      cache: [],
    };
  },
  mixins: [echartMixins],
  mounted() {
    this.getRequires()
  },
  methods: {
    changeNode(){
      console.log(this.value)
      this.draw()
    },
    getRequires(){
      this.$axios.get(`${process.env.VUE_APP_NODE_ADMIN_URL}/all/api/all-requests`).then(res => {
        this.allRequires = res.data
        console.log("allRequires", this.allRequires)
        this.allRequires.forEach(require => {
          var nodeId = require.nodeId
          if(typeof this.nodeRequires[nodeId] === "undefined"){
            this.nodeRequires[nodeId] = []
            this.nodeIDName[nodeId] = require.nodeDescription
          }
          this.nodeRequires[nodeId].push(require)
        })
        for(let key in this.nodeIDName){
          var nodeInfo = {}
          nodeInfo.nodeId = key
          nodeInfo.nodeDescription = this.nodeIDName[key]
          this.nodeLists.push(nodeInfo)
        }
        console.log(this.nodeLists)
        this.value = 'all'
        var curData = formatTime(new Date(), 'yyyy-MM-dd').split('-')
        console.log("curData", curData)
        var curMonth = parseInt(curData[1])
        var curYear = parseInt(curData[0])
        for(let i = 0; i < 24; i++){
          if(curMonth === 0){
            curYear = curYear - 1
            curMonth = 12
          }
          var tmpDate
          if(curMonth < 10){
            tmpDate = curYear + "-0" + curMonth
          }else{
            tmpDate = curYear + "-" + curMonth
          }
          this.category.push(tmpDate)
          curMonth = curMonth - 1
        }
        this.category.sort()
        console.log(this.category)
        this.draw()
      })
    },
    draw() {
      // 基于准备好的dom，初始化echarts实例
      this.chart = this.$echarts.init(document.getElementById("requireGraph"));
      if(typeof this.cache[this.value] === 'undefined'){
        var tmpRequires = null
        if(this.value === 'all'){
          tmpRequires =this.allRequires
        }else{
          tmpRequires = this.nodeRequires[this.value]
        }
        console.log("tmpRequires", tmpRequires)

        var tmpCache = {
          "curData": [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
          "increaseData": [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
          "rateData": [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
        }
        tmpRequires.forEach(tmp => {
          var timestamp = tmp.requireInfo.timestamp
          timestamp = timestamp.substr(0,7)
          var index = this.category.indexOf(timestamp)
          tmpCache.increaseData[index]++
        })
        console.log(tmpCache)
        tmpCache.curData[0] = tmpCache.increaseData[0]

        for(var i = 1; i < tmpCache.curData.length; i++){
          tmpCache.curData[i] = tmpCache.curData[i-1] + tmpCache.increaseData[i]
        }

        for (var j = 0; j < tmpCache.rateData.length; j++) {
          var rate
          if(j === 0){
            rate = 0
          }else if(tmpCache.curData[j-1] === 0){
            rate = 0
          }else{
            rate = tmpCache.increaseData[j] / tmpCache.curData[j-1];
          }
          tmpCache.rateData[j] = rate.toFixed(2);
        }
        this.cache[this.value] = tmpCache
      }

      this.curData = this.cache[this.value].curData
      this.increaseData = this.cache[this.value].increaseData
      this.rateData = this.cache[this.value].rateData


      let option = {
        title: {
          text: "",
          x: "center",
          y: 0,
          textStyle: {
            color: "#B4B4B4",
            fontSize: 16,
            fontWeight: "normal"
          }
        },
        tooltip: {
          trigger: "axis",
          backgroundColor: "rgba(255,255,255,0.1)",
          axisPointer: {
            type: "shadow",
            label: {
              show: true,
              backgroundColor: "#7B7DDC"
            }
          }
        },
        legend: {
          data: ["当前需求总数量", "本月需求数量", "需求增长率"],
          textStyle: {
            color: "#B4B4B4"
          },
          top: "0%"
        },
        grid: {
          x: "8%",
          width: "88%",
          y: "4%"
        },
        xAxis: {
          data: this.category,
          axisLine: {
            lineStyle: {
              color: "#B4B4B4"
            }
          },
          axisTick: {
            show: false
          }
        },
        yAxis: [
          {
            splitLine: {show: false},
            axisLine: {
              lineStyle: {
                color: "#B4B4B4"
              }
            },
            axisLabel: {
              formatter: "{value} "
            }
          },
          {
            splitLine: {show: false},
            axisLine: {
              lineStyle: {
                color: "#B4B4B4"
              }
            },
            axisLabel: {
              formatter: "{value} "
            }
          }
        ],
        series: [
          {
            name: "需求增长率",
            type: "line",
            smooth: true,
            showAllSymbol: true,
            symbol: "emptyCircle",
            symbolSize: 8,
            yAxisIndex: 1,
            itemStyle: {
              normal: {
                color: "#F02FC2"
              }
            },
            data: this.rateData
          },

          {
            name: "本月需求数量",
            type: "bar",
            barWidth: 10,
            itemStyle: {
              normal: {
                barBorderRadius: 5,
                color: new this.$echarts.graphic.LinearGradient(0, 0, 0, 1, [
                  {offset: 0, color: "#956FD4"},
                  {offset: 1, color: "#3EACE5"}
                ])
              }
            },
            data: this.increaseData
          },

          {
            name: "当前需求总数量",
            type: "bar",
            barGap: "-100%",
            barWidth: 10,
            itemStyle: {
              normal: {
                barBorderRadius: 5,
                color: new this.$echarts.graphic.LinearGradient(0, 0, 0, 1, [
                  {offset: 0, color: "rgba(156,107,211,0.8)"},
                  {offset: 0.2, color: "rgba(156,107,211,0.5)"},
                  {offset: 1, color: "rgba(156,107,211,0.2)"}
                ])
              }
            },
            z: -12,

            data: this.curData
          }
        ]
      };
      this.chart.setOption(option);
    }
  },
  destroyed() {
    window.onresize = null;
  }
};
</script>

<style lang="scss" scoped>
#bottomLeft {
  padding: 0.3rem 0.2rem;
  height: 6.5rem;
  min-width: 3.75rem;
  border-radius: 0.0625rem;

  .bg-color-black {
    height: 6rem;
    border-radius: 0.125rem;
  }

  .text {
    color: #c3cbde;
  }

  .chart-box {
    margin-top: 0.2rem;
    width: 2.125rem;
    height: 2.125rem;

    .active-ring-name {
      padding-top: 0.125rem;
    }
  }
}
</style>
