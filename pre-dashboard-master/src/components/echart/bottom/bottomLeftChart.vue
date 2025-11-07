<template>
  <div>
    <div id="bottomLeftChart" style="width:11.25rem;height:6.25rem;"></div>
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
  methods: {
    draw() {
      // 基于准备好的dom，初始化echarts实例
      this.chart = this.$echarts.init(document.getElementById("bottomLeftChart"));
      //  ----------------------------------------------------------------
      let category = [
        "保姆清单",
        "保姆详情",
        "服务评价",
        "保姆预约",
        "保姆订单",
        "月嫂清单",
        "月嫂详情",
        "评价查询",
        "月嫂预约",
        "月嫂订单",
        "护工清单",
        "护工详情",
        "服务评价",
        "护工预约",
        "护工订单",
        "助医服务清单",
        "助医服务详情",
        "服务评价",
        "助医服务预约",
        "助医服务订单",
        "小儿推拿",
        "乳腺护理",
        "蒸熏养疗",
        "经络疏通",
        "美容美体",
        "发汗排毒",
        "骨盆修复",
        "男士保养",
        "玻璃清洁",
        "整家保洁",
        "开荒保洁"
      ];
      let lineData = [
        1809,
        2072,
        2404,
        2834,
        3280,
        3609,
        3986,
        4471,
        4844,
        5041,
        5606,
        6267,
        5951,
        6756,
        1802,
        2078,
        2405,
        2838,
        3288,
        3609,
        3986,
        4471,
        4844,
        5041,
        3609,
        3986,
        4471,
        4844,
        5041,
        5006,
        3267,
        4952,
        3280
      ];
      let barData = [
        460,
        500,
        550,
        650,
        750,
        850,
        990,
        1250,
        1400,
        2150,
        2320,
        2445,
        2525,
        3330,
        460,
        500,
        550,
        650,
        750,
        850,
        990,
        2250,
        1400,
        2150,
        850,
        990,
        1250,
        1400,
        2150,
        2320,
        2445,
        2525,
        750
      ];
      let rateData = [];
      for (let i = 0; i < 33; i++) {
        let rate = barData[i] / lineData[i];
        rateData[i] = rate.toFixed(2);
      }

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
          data: ["成功调用数", "调用数", "成功率"],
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
          data: category,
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
            splitLine: { show: false },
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
            splitLine: { show: false },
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
            name: "成功率",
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
            data: rateData
          },

          {
            name: "成功调用数",
            type: "bar",
            barWidth: 10,
            itemStyle: {
              normal: {
                barBorderRadius: 5,
                color: new this.$echarts.graphic.LinearGradient(0, 0, 0, 1, [
                  { offset: 0, color: "#956FD4" },
                  { offset: 1, color: "#3EACE5" }
                ])
              }
            },
            data: barData
          },

          {
            name: "调用数",
            type: "bar",
            barGap: "-100%",
            barWidth: 10,
            itemStyle: {
              normal: {
                barBorderRadius: 5,
                color: new this.$echarts.graphic.LinearGradient(0, 0, 0, 1, [
                  { offset: 0, color: "rgba(156,107,211,0.8)" },
                  { offset: 0.2, color: "rgba(156,107,211,0.5)" },
                  { offset: 1, color: "rgba(156,107,211,0.2)" }
                ])
              }
            },
            z: -12,

            data: lineData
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
</style>
