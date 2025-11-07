<template>
  <div id="centreLeft1">
    <div class="bg-color-black">
      <div class="d-flex pt-2 pl-2">
        <span style="color:#5cd9e8">
          <icon name="chart-pie"></icon>
        </span>
        <div class="d-flex">
          <span class="fs-xl text mx-2">服务的指标分析</span>
          <dv-decoration-1 style="width:1.25rem;height:.25rem; position:relative;top:-.0375rem;" />
        </div>
      </div>
      <div class="d-flex jc-center">
        <el-table
                :data="treeData"
                style="width: 2.3rem;margin-bottom: 20px;"
                height="4.4rem"
                row-key="tree_id"
                :tree-props="{children: 'children', hasChildren: 'hasChildren'}"
                :header-cell-style="tableHeaderColor"
                :cell-style="tableRowStyle">
          <el-table-column
                  prop="timestamp"
                  label="ID"
                  sortable
                  width=".5rem">
          </el-table-column>
          <el-table-column
                  prop="indexName"
                  label="指标名称"
                  align="center"
                  width=".6rem">
          </el-table-column>
          <el-table-column
                  prop="value"
                  label="指标值"
                  align="center"
                  width=".1rem">
          </el-table-column>
          <el-table-column
                  prop="unit"
                  label="单位"
                  align="center"
                  width=".2rem">
          </el-table-column>
        </el-table>
<!--        <CentreLeft2Chart />-->
      </div>
    </div>
  </div>
</template>

<script>
// import CentreLeft2Chart from "@/components/echart/centerLeft2/centreLeft2Chart";
export default {
  data() {
    return {
      serviceName:'',
      treeData:[],
      treeData1: [
        {
          "serviceName": "村小二代收",
          "timestamp": "122",
          "children": [
            {
              "indexName": "代购收货时间",
              "tree_id": "00",
              "value": "67",
              "unit": "小时"
            },
            {
              "indexName": "代购货物匹配",
              "tree_id": "01",
              "value": "是",
              "unit": "-"
            },
            {
              "indexName": "代购货物破损",
              "tree_id": "02",
              "value": "否",
              "unit": "-"
            },
            {
              "indexName": "代购货物包装破损",
              "tree_id": "03",
              "value": "是",
              "unit": "-"
            }
          ],
          "tree_id": "0"
        },
        {
          "serviceName": "村小二代收",
          "timestamp": "123",
          "children": [
            {
              "indexName": "代购收货时间",
              "tree_id": "10",
              "value": "59",
              "unit": "小时"
            },
            {
              "indexName": "代购货物匹配",
              "tree_id": "11",
              "value": "是",
              "unit": "-"
            },
            {
              "indexName": "代购货物破损",
              "tree_id": "12",
              "value": "否",
              "unit": "-"
            },
            {
              "indexName": "代购货物包装破损",
              "tree_id": "13",
              "value": "否",
              "unit": "-"
            }
          ],
          "tree_id": "1"
        }
      ],
      treeData2:    [
        {
          "serviceName": "农产品分拣",
          "timestamp": "124",
          "children": [
            {
              "indexName": "分拣时间",
              "tree_id": "00",
              "value": "3",
              "unit": "小时"
            },
            {
              "indexName": "分拣量",
              "tree_id": "01",
              "value": "129",
              "unit": "千克"
            },
            {
              "indexName": "参与分拣人员数",
              "tree_id": "02",
              "value": "6",
              "unit": "人"
            },
            {
              "indexName": "分拣速度",
              "tree_id": "03",
              "value": "7.17",
              "unit": "千克/时/人"
            }
          ],
          "tree_id": "0"
        },
        {
          "serviceName": "农产品分拣",
          "timestamp": "125",
          "children": [
            {
              "indexName": "分拣时间",
              "tree_id": "10",
              "value": "4.6",
              "unit": "小时"
            },
            {
              "indexName": "分拣量",
              "tree_id": "11",
              "value": "38",
              "unit": "千克"
            },
            {
              "indexName": "参与分拣人员数",
              "tree_id": "12",
              "value": "2",
              "unit": "人"
            },
            {
              "indexName": "分拣速度",
              "tree_id": "13",
              "value": "4.13",
              "unit": "千克/时/人"
            }
          ],
          "tree_id": "1"
        },
        {
          "serviceName": "农产品分拣",
          "timestamp": "126",
          "children": [
            {
              "indexName": "分拣时间",
              "tree_id": "10",
              "value": "7",
              "unit": "小时"
            },
            {
              "indexName": "分拣量",
              "tree_id": "11",
              "value": "639",
              "unit": "千克"
            },
            {
              "indexName": "参与分拣人员数",
              "tree_id": "12",
              "value": "11",
              "unit": "人"
            },
            {
              "indexName": "分拣速度",
              "tree_id": "7.61",
              "value": "否",
              "unit": "千克/时/人"
            }
          ],
          "tree_id": "1"
        }
      ]
    };
  },
  components: {
    // CentreLeft2Chart
  },
  mounted() {
    let self = this;
    //监听服务的选择
    this.bus.$on(
            "ReceiveMessage",
            function(item) {
                    if(item===1)
                      self.treeData=self.treeData1
                    else
                      self.treeData=self.treeData2
            })
  },
  methods: {
    //设置表格行的样式
    tableRowStyle(){
      return 'color:white;font-size:10px;'
    },
    //设置表头行的样式
    tableHeaderColor(){
      return 'background-color:#03122a;color:#fff;font-wight:100;font-size:15px;text-align:center'
    }
  }
};
</script>

<style lang="scss">
#centreLeft1 {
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
  .chart-box {
    margin-top: 0.2rem;
    width: 2.125rem;
    height: 2.125rem;
    .active-ring-name {
      padding-top: 0.125rem;
    }
  }
  /*单元格的样式*/
.el-table, .el-table__expanded-cell {
  background-color: transparent;
}

  .el-table th, .el-table tr {
    background-color: transparent;
  }
  /*鼠标悬停单元格时的样式*/
  .el-table__row:hover > td {
    background-color: #0f3777 !important;

  }

  .el-table__row--striped:hover > td {
    background-color: #0f3777 !important;

  }
  // 滚动条的宽度
  .el-table__body-wrapper::-webkit-scrollbar {
    width: 4px; // 横向滚动条
    height: 4px; // 纵向滚动条 必写
  }
  // 滚动条的滑块
  .el-table__body-wrapper::-webkit-scrollbar-thumb {
    background-color: #ddd;
    border-radius: 5px;
  }

  /* el-table表格去掉横线 */
   .el-table__row>td{
      border: none;
  }
  .el-table::before {
      height: 0px;
  }
}
</style>
