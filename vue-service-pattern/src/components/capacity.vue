<template>
  <div class="layout-content">
    <div class="layout-p1">
      <span>服务能力</span>
      <Radio-group v-model="sc">
        <Radio label="无限制"></Radio>
        <Radio label="有限制"></Radio>
      </Radio-group>

      <div v-if="sc === '有限制'">
        <br>
        <Button type="primary" @click="sc_modal_on()" >设置</Button>
      </div>


<!--      <div>-->
<!--        <br>-->
<!--        <span>服务是否可再生</span>-->
<!--        <Radio-group v-model="renew">-->
<!--          <Radio label="可再生服务"></Radio>-->
<!--          <Radio label="不可再生服务"></Radio>-->
<!--        </Radio-group>-->
<!--      </div>-->
      <br>
<!--      <Button type="primary" @click="renew_on()" >设置</Button>-->
<!--      <span>服务提供商内同类型服务中该服务是否被优先选择</span>-->
<!--      <Radio-group v-model="prior_choose">-->
<!--        <Radio label="是"></Radio>-->
<!--        <Radio label="否"></Radio>-->
<!--      </Radio-group>-->
      <Button type="primary" @click="save()" >保存</Button>
    </div>

    <Modal
      v-model="sc_modal"
      title="设置能力值">
<!--      @on-ok="ok"-->
<!--      @on-cancel="cancel">-->
      <span>能力值随时间变化</span>
      <Radio-group v-model="scc">
        <Radio label="是"></Radio>
        <Radio label="否"></Radio>
      </Radio-group>
      <br><br>
      <span>请选择调度时间单位</span>
      <Radio-group v-model="scc_sch_type">
        <Radio label="日"></Radio>
        <Radio label="周"></Radio>
        <Radio label="月"></Radio>
        <Radio label="年"></Radio>
      </Radio-group>
      <br><br>
      <span>输入固定能力值</span>
      <Input v-model="scc_number" placeholder="请输入固定能力值" style="width: 100px" />
      <Input v-model="scc_type" placeholder="请输入单位" style="width: 100px" />
      <div v-if="scc === '是'">
        <br>
        <span>输入变化的能力值</span>
        <Radio-group v-model="sccc">
          <Radio label="时间范围"></Radio>
          <Radio label="周"></Radio>
          <Radio label="月"></Radio>
        </Radio-group>

        <div v-if="sccc === '周'">
          <Input v-model="sccc_week[0]" placeholder="周一" style="width: 100px" />
          <Input v-model="sccc_week[1]" placeholder="周二" style="width: 100px" />
          <Input v-model="sccc_week[2]" placeholder="周三" style="width: 100px" />
          <Input v-model="sccc_week[3]" placeholder="周四" style="width: 100px" />
          <Input v-model="sccc_week[4]" placeholder="周五" style="width: 100px" />
          <Input v-model="sccc_week[5]" placeholder="周六" style="width: 100px" />
          <Input v-model="sccc_week[6]" placeholder="周日" style="width: 100px" />
<!--          <Input v-model="sccc_type" placeholder="请输入单位" style="width: 200px" />-->
        </div>
        <div v-if="sccc === '月'">
          <Input v-model="sccc_month[0]" placeholder="一月" style="width: 100px" />
          <Input v-model="sccc_month[1]" placeholder="二月" style="width: 100px" />
          <Input v-model="sccc_month[2]" placeholder="三月" style="width: 100px" />
          <Input v-model="sccc_month[3]" placeholder="四月" style="width: 100px" />
          <Input v-model="sccc_month[4]" placeholder="五月" style="width: 100px" />
          <Input v-model="sccc_month[5]" placeholder="六月" style="width: 100px" />
          <Input v-model="sccc_month[6]" placeholder="七月" style="width: 100px" />
          <Input v-model="sccc_month[7]" placeholder="八月" style="width: 100px" />
          <Input v-model="sccc_month[8]" placeholder="九月" style="width: 100px" />
          <Input v-model="sccc_month[9]" placeholder="十月" style="width: 100px" />
          <Input v-model="sccc_month[10]" placeholder="十一月" style="width: 100px" />
          <Input v-model="sccc_month[11]" placeholder="十二月" style="width: 100px" />
<!--          <Input v-model="sccc_type" placeholder="请输入单位" style="width: 200px" />-->
        </div>
        <div v-if="sccc === '时间范围'">
          <br>
          <Table stripe :columns="calender_column" :data="calender_data" style="width: 450px"></Table>
          <Button @click="addrow()" >增加</Button>
        </div>
      </div>
    </Modal>

  </div>
</template>

<script>
    import Vue from 'vue'
    export default {
        name: "capacity",
        data(){
          return {
            test: ["2020-01-01", "2020-02-02"],
            serviceId: "",
            old_data: "",
            sc: "无限制",
            sc_modal: false,
            scc: "否",
            scc_number: "",
            scc_type: "",
            scc_sch_type: "日",
            sccc: "",
            sccc_month: ["", "", "", "", "", "", "", "", "", "", "", ""],
            sccc_week: ["", "", "", "", "", "", ""],
            sccc_type: "",
            renew: "",
            prior_choose: "",
            week: ["", "", "", "", "", "", ""],
            calender_data: [{

            }],
            calender_column:[
              {
                title: "日期",
                key: "date",
                render: (h, params) => {
                  if (params.row.$isEdit) {
                    return h("DatePicker", {
                      props: {
                        type: "daterange",
                        "split-panels": true,
                        transfer: true,
                        placeholder: "选择日期",
                      },
                      on: {
                        "on-change": (date, type) => {
                          params.row.date = date
                        }
                      }
                    })
                  } else return h("p", params.row.date[0] + " ~ " + params.row.date[1])
                }
              },
              {
                title: "数值",
                key: "figure",
                width: "100px",
                render: (h, params) => {
                  let that = this;
                  if (params.row.$isEdit) {
                    return h("Input", {
                      props: {
                        value: params.row.figure
                      },
                      on: {
                        input: function (event) {
                          params.row.figure = event;
                        }
                      }
                    })
                  } else return h("p", params.row.figure)
                }
              },
              // {
              //   title: "单位",
              //   key: "type",
              //   width: "100px",
              //   render: (h, params) => {
              //     let that = this;
              //     return h("Input", {
              //       props: {
              //         value: params.row.figure
              //       },
              //       on: {
              //         input: function (event) {
              //           that.calender_data[params.row._index].figure = event;
              //           params.row.figure = event;
              //         }
              //       }
              //     })
              //   }
              // },
              {
                title: "操作",
                key: "edit",
                width: "150px",
                render: (h, params) => {
                  return h("div", [
                    h('Button', {
                      props: {
                        type: params.row.$isEdit ? 'warning' : 'info',
                        size: 'small',
                        icon: ''
                      },
                      style: {
                        marginRight: '5px',
                      },
                      on: {
                        click: () => {
                          if (params.row.$isEdit) {
                            this.calender_data[params.row._index].date = params.row.date;
                            this.calender_data[params.row._index].figure = params.row.figure;
                            this.handleSave(params.row);
                          } else {
                            this.handleEdit(params.row);
                          }
                        }
                      }
                    }, params.row.$isEdit ? '保存' : '修改'),
                    h("Button", {
                      props: {
                        size: 'small',
                      },
                      on: {
                        click: () => {
                          this.calender_data.splice(params.row._index, 1)
                        }
                      }
                    }, "删除")
                  ])
                }
              }
            ]
          }
        },
      methods: {
          save() {
            alert("保存成功");
            let isChange = "";
            let changeValueType = null;
            if (this.scc === "否") {
              isChange = 0
            } else {
              changeValueType = {
                type: this.sccc
              };
              isChange = 1;
              if (this.sccc === "周") {
                changeValueType.value = this.sccc_week
              } else if (this.sccc === "月") {
                changeValueType.value = this.sccc_month
              } else if (this.sccc === "时间范围") {
                changeValueType.value = this.calender_data
              }
            }
            let save_data = {
              sid: this.serviceId,
              isChange: isChange,
              scheduleType: this.scc_sch_type,
              value: this.scc_number + ',' + this.scc_type,
              changeValueType: JSON.stringify(changeValueType)
            };
            if (typeof(this.old_data) == 'object') {
              this.$ajax.post("http://localhost:8088/updatecapacity", save_data).then(res => {
                console.log(res.data)
              })
            } else {
              this.$ajax.post("http://localhost:8088/insertcapacity", save_data).then(res => {
                console.log(res.data)
              })
            }
          },
          addrow() {
            this.calender_data.push({
              date: ["", ""]
            })
          },
          sc_modal_on() {
            this.sc_modal = true;
          },
          handleEdit(row) {
            this.$set(row, "$isEdit", true);
          },
          handleSave(row) {
            this.$set(row, "$isEdit", false);
          },
      },
      created() {
        this.serviceId = this.$route.query.serviceId;
        console.log(this.serviceId)
        this.$ajax.get("http://localhost:8088/searchcapacity?sid=" + this.serviceId).then(res => {
          this.old_data = res.data;
          if (typeof(this.old_data) == 'object') {
            this.sc = "有限制";
            this.scc_sch_type = res.data.scheduleType;
            this.scc_number = res.data.value.split(",")[0];
            this.scc_type = res.data.value.split(",")[1];
            if (res.data.isChange === 0) {
              this.scc = "否"
            } else {
              this.scc = "是";
              let changeValueType = JSON.parse(res.data.changeValueType);
              let type = changeValueType.type;
              this.sccc = type;
              let value = changeValueType.value;
              if (type === "周") {
                this.sccc_week = value
              } else if (type === "月") {
                this.sccc_month = value
              } else if (type === "时间范围") {
                for (let i = 0; i < value.length; i++) {
                  Vue.set(this.calender_data, i, value[i]);
                }
              }
            }
          }
        })
      }
    }
</script>

<style>
  .layout-content{
    font-family: "Helvetica Neue",Helvetica,"PingFang SC","Hiragino Sans GB","Microsoft YaHei","微软雅黑",Arial,sans-serif;
    width: 800px;
    min-height: 200px;
    margin: 15px;
    overflow: hidden;
    background: #fff;
    border-radius: 4px;
  }
  .layout-p1{
    margin: 15px;
    font-size:14px;
  }
</style>



// WEBPACK FOOTER //
// src/components/capacity.vue