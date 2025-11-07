<template>
  <div>
    <div id="centerSp" style="width:5rem; height: 5rem;"></div>
  </div>
</template>

<script>
import echartMixins from "@/utils/resizeMixins";

export default {
  data() {
    return {
      chart: null
    };
  },
  mixins: [echartMixins],
  mounted() {
    this.draw();
  },
  props: {
    allSps: {
    }
  },
  watch: {
    allSps(){
      this.draw()
    }
  },
  methods: {
    draw() {
      // 基于准备好的dom，初始化echarts实例
      this.chart = this.$echarts.init(document.getElementById("centerSp"));
      //  ----------------------------------------------------------------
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
      console.log("counter", counter)

      var orient_data = []
      var series_data = []

      for(let key in counter){
        orient_data.push(nameList[key])
        var spInfo = {}
        spInfo["value"] = counter[key]
        spInfo["name"] = nameList[key]
        series_data.push(spInfo)
      }

      //test
      // orient_data.push("中心管理节点")
      // series_data.push(
          // {
          //   value: 3,
          //   name: "中心管理节点"
          // }
      // )

      var option = {
        color: [
          "#37a2da",
          "#32c5e9",
          "#9fe6b8",
          "#ffdb5c",
          "#ff9f7f",
          "#fb7293",
          "#e7bcf3",
          "#8378ea"
        ],
        tooltip: {
          trigger: "item",
              formatter: "{a} <br/>{b} : {c} ({d}%)"
        },
        toolbox: {
          show: true
        },
        calculable: true,
        legend: {
          orient: "horizontal",
            icon: "circle",
            bottom: '20%',
            x: "center",
            data: orient_data,
            textStyle: {
              color: "#fff",
              fontSize: 14
            }
        },
        series: [
          {
            name: "",
            type: "pie",
            radius: [10, 60],
            roseType: "area",
            center: ["50%", "30%"],
            data: series_data
          }
        ]
      }

      this.chart.setOption(option);
    }
  },
  destroyed() {
    window.onresize = null;
  }
};
</script>

<style lang="scss" scoped>
</style>
