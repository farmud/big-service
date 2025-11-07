<template>
  <div id="centreRight2">
    <div class="bg-color-black">
      <div class="d-flex pt-2 pl-2">
        <span style="color:#5cd9e8">
          <icon name="align-left"></icon>
        </span>
        <span class="fs-xl text mx-2">单一指标的平均值分析</span>
      </div>
      <div>
        <el-select
                :popper-append-to-body="false"
                class="select-style"
                v-model="indexId" placeholder="请选择指标"
                popper-class="select-popper"
                size="mini"
                @change="changeListByChosedIndex(indexId)">
          <el-option
                  v-for="item in options"
                  :key="item.indexId"
                  :label="item.label"
                  :value="item.indexId">
          </el-option>
        </el-select>
      </div>
      <div class="d-flex jc-center body-box" style=" margin-top: 0;">
        <dv-capsule-chart :config="config" style="width: 100%;height:2rem" />
        <!-- ---------------------------------------- -->
<!--        <centreRight2Chart1 />-->
      </div>

    </div>
  </div>
</template>

<script>
// import centreRight2Chart1 from "@/components/echart/centerRight2/centerRight2Chart";

export default {
  data() {
    return {
      indexValue:[[
        {
          name: "滴滴打车",
          value: 2.3
        },
        {
          name: "美团打车",
          value: 2.6
        },
        {
          name: "高德",
          value: 1.9
        },
        {
          name: "哈啰单车",
          value: 3
        },
        {
          name: "曹操专车",
          value: 3.4
        }
      ],[
        {
          name: "滴滴打车",
          value: 76
        },
        {
          name: "美团打车",
          value: 53
        },
        {
          name: "高德",
          value: 34
        },
        {
          name: "哈啰单车",
          value: 21
        },
        {
          name: "曹操专车",
          value: 64
        }
      ],[
        {
          name: "滴滴打车",
          value: 76
        },
        {
          name: "美团打车",
          value: 53
        },
        {
          name: "高德",
          value: 34
        },
        {
          name: "哈啰单车",
          value: 21
        },
        {
          name: "曹操专车",
          value: 64
        }
      ],[
        {
          name: "滴滴打车",
          value: 76
        },
        {
          name: "美团打车",
          value: 53
        },
        {
          name: "高德",
          value: 34
        },
        {
          name: "哈啰单车",
          value: 21
        },
        {
          name: "曹操专车",
          value: 64
        }
      ],[
        {
          name: "滴滴打车",
          value: 76
        },
        {
          name: "美团打车",
          value: 53
        },
        {
          name: "高德",
          value: 34
        },
        {
          name: "哈啰单车",
          value: 21
        },
        {
          name: "曹操专车",
          value: 64
        }
      ]],
      config: {
        data: [
          {
            name: "滴滴打车",
            value: 76
          },
          {
            name: "美团打车",
            value: 53
          },
          {
            name: "高德",
            value: 34
          },
          {
            name: "哈啰单车",
            value: 21
          },
          {
            name: "曹操专车",
            value: 64
          }
        ]
      },
      options: [{
        indexId: 1,
        label: '每公里价格'
      }, {
        indexId: 2,
        label: '每公里时间'
      }, {
        indexId: 3,
        label: '服务评级'
      }, {
        indexId: 4,
        label: '用户取消率'
      }, {
        indexId: 5,
        label: '司机每日订单量'
      }],
      //被选择的值
      indexId: ''
    };
  },
  components: {
    // centreRight2Chart1
  },
  mounted() {},
  methods: {
    changeListByChosedIndex(indexId){
      // for(i=0;i<this.indexValue[indexId-1].length();i++){
      //   this.$set(this.config.data,i,this.indexValue[indexId-1][i])
      // }

      console.log(indexId)
      console.log(this.indexValue[indexId-1])
      console.log(this.config.data)
    }
  }
};
</script>

<style lang="scss">
#centreRight2 {
  padding: 0.0625rem;
  height: 5rem;
  min-width: 3.75rem;
  border-radius: 0.0625rem;
  .bg-color-black {
    padding: 0.0625rem;
    height: 5.0625rem;
    border-radius: 0.125rem;
  }
  .text {
    color: #c3cbde;
  }
  .body-box {
    border-radius: 0.125rem;
    overflow: hidden;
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
