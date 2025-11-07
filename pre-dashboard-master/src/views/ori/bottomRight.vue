<template>
  <div id="bottomRight">
    <div class="bg-color-black">
      <div class="d-flex pt-2 pl-2">
        <span style="color:#5cd9e8">
          <icon name="chart-area"></icon>
        </span>
        <div class="d-flex">
          <span class="fs-xl text mx-2">服务流程监控列表</span>

<!--          <div class="decoration2">-->
<!--            <dv-decoration-2 :reverse="true" style="width:5px;height:480px;" />-->
<!--          </div>-->
        </div>
      </div>
      <div>
<!--        <BottomRightChart />-->
          <el-table
                  :data="tableData"
                  style="width:11.25rem"
                  row-key="rowId"
                  height="5.7rem"
                  :tree-props="{children: 'children', hasChildren: 'hasChildren'}"
                  :header-cell-style="tableHeaderColor"
                  :cell-style="tableRowStyle">
              <el-table-column
                      prop="sessionId"
                      label="流程实例id"
                      sortable
                      width="100">
              </el-table-column>
              <el-table-column
                      prop="serviceName"
                      label="服务名称"
                      sortable
                      width="100">
              </el-table-column>
              <el-table-column
                      prop="apiAdd"
                      label="Api"
                      sortable
                      width="180">
              </el-table-column>
              <el-table-column
                      prop="indexName"
                      label="指标名称">
              </el-table-column>
<!--              <el-table-column-->
<!--                      prop="statusCode"-->
<!--                      label="执行结果">-->
<!--                  <template scope="scope">-->
<!--                      <span v-if="scope.row.statusCode===200" style="color: green">{{200}}</span>-->
<!--                      <span v-else-if="scope.row.statusCode===null"></span>-->
<!--                      <span v-else style="color: red">{{scope.row.statusCode}}</span>-->
<!--                  </template>-->
<!--              </el-table-column>-->
              <el-table-column
                      prop="value"
                      label="指标值">
              </el-table-column>
              <el-table-column
                      prop="unit"
                      label="单位">
              </el-table-column>
          </el-table>
      </div>
    </div>
  </div>
</template>

<script>
// import BottomRightChart from "@/components/echart/bottom/bottomRightChart";
export default {
  data() {
    return {
        timer:null, //定时器名称
        tableData:[]
    };
  },
  components: {
    // BottomRightChart
  },
  mounted() {
      this.getSessionList()
      this.timer = setInterval(() => {
          setTimeout(this.getSessionList, 0)
      }, 10000)
  },
  methods: {
      //获取流程
      getSessionList() {
          return this.$axios({
              url: `http://localhost:6002/indexInstances/getSessionList`,  // 后台接口
              method: 'get',  // 请求方式
          }).then(data => {
              this.tableData =  data.data
              console.log(data.data)
          })
      },
      //设置表格行的样式
      tableRowStyle(){
          return 'color:white;font-size:15px;'
      },
      //设置表头行的样式
      tableHeaderColor(){
          return 'background-color:#03122a;color:#fff;font-wight:100;font-size:15px;text-align:center'
      }
  }
};
</script>

<style lang="scss">
#bottomRight {
  padding: 0.2rem 0.2rem 0;
  height: 6.5rem;
  min-width: 3.75rem;
  border-radius: 0.0625rem;
  .bg-color-black {
    height: 6.1875rem;
    border-radius: 0.125rem;
  }
  .text {
    color: #c3cbde;
  } //下滑线动态
  .decoration2 {
    position: absolute;
    right: 0.125rem;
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
        width: 6px; // 横向滚动条
        height: 6px; // 纵向滚动条 必写
    }
    // 滚动条的滑块
    .el-table__body-wrapper::-webkit-scrollbar-thumb {
        background-color: #ddd;
        border-radius: 5px;
    }
}
</style>
