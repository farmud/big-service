<template>
  <div>
    <div id="center_service" style="width:5rem; height: 5rem;"></div>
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
    allsvc: {
    }
  },
  watch: {
    allsvc(){
      this.draw()
    }
  },
  methods: {
    draw() {
      // 基于准备好的dom，初始化echarts实例
      this.chart = this.$echarts.init(document.getElementById("center_service"));
      this.chart.showLoading({
        text: '图形加载中。。。。',
        color: '#1890ff',
        textColor: '#808ce0',
        maskColor: 'rgba(255,255,255,0)',
        zlevel: 0,
      })
      var orient_data = []
      var series_data = []

      for(let key in this.allsvc.categories){
        orient_data.push(key)
        var svcInfo = {}
        svcInfo["value"] = this.allsvc.categories[key]
        svcInfo["name"] = key
        series_data.push(svcInfo)
      }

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
          orient: 'horizontal',
          bottom: '0%',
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
            legendHoverLink: false,
            radius: ['50%', '70%'],
            // roseType: "radius",
            center: ["50%", "35%"],
            label: {
              show: false,
              position: 'center'
            },
            avoidLabelOverlap: false,
            emphasis: {
              label: {
                show: true,
                fontSize: '20',
                fontWeight: 'bold'
              }
            },
            data: series_data
          }
        ]
      }

      this.chart.setOption(option);
      if(typeof this.allsvc.categories !== 'undefined'){
        this.chart.hideLoading()
      }
    }
  },
  destroyed() {
    window.onresize = null;
  }
};
</script>

<style lang="scss" scoped>
</style>
