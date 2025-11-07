<template>
  <div >
    <Table :height="tableHeight"
           style="overflow: auto"
      :columns="solColumn"
      :data="solColumnData"
      border
      ref="table"
    ></Table>
    <Button type="primary" @click="unsat()" >不满意，使用中心节点匹配</Button>
  </div>
</template>

<script>
    import qs from 'qs'
    export default {
        name: "solution",
        data(){
            return {
              tableHeight: 500,
                solColumn: [
                    {
                        title: "方案编号",
                        key: "sid",
                        render: (h, params) => {
                            return h('div', params.row.sid);
                        }
                    }, {
                        title: "方案详情",
                        key: "srpsp",
                        render: (h, params) => {
                          console.log(params.row.srpsp)
                            let srpsp = JSON.parse(params.row.srpsp.replace(/'/g, '"'));
                            // for (let key in srpsp){
                            //     srpsplist.push(key + ":" + srpsp[key], h("br"))
                            // }
                            // for (let key in srpsp){
                            //     srpsplist.push({
                            //         r: key,
                            //         s: srpsp[key]
                            //     })
                            // }
                          console.log(srpsp)
                            return h('Table', {
                                props: {
                                    size: "small",
                                },
                                attrs: {
                                    columns: this.srpspColumn,
                                    data: srpsp,
                                }
                            })
                        }

                        //     return h("div", srpsplist);
                        // }
                    }, {
                        title: "约束详情",
                        key: "cons",
                        render: (h, params) => {
                          console.log(params.row.cons)
                            let cons = JSON.parse(params.row.cons.replace(/'/g, '"'));
                            // cons.forEach(data=>{
                            //     conslist.push("目标", data.goalname, "，约束", data.constraintname, "，实际值", data.value, h('br'))
                            // })
                          console.log(cons)
                            return h('Table', {
                                props: {
                                    size: "small",
                                },
                                attrs: {
                                    columns: this.consColumn,
                                    data: cons,
                                }
                            })
                        }
                    }, {
                        title: "用户目标",
                        key: "score",
                        render: (h, params) => {
                            let scorelist = [];
                            let score = JSON.parse(params.row.score.replace(/'/g, '"'));
                            for (let i in score){
                              console.log(score[i])
                                scorelist.push(score[i].name + ":" + score[i].score, h("br"))
                            }
                            return h('div', scorelist);
                        }
                    }, {
                        title: "操作",
                        key: 'action',
                        render: (h, params) => {
                            return h('div', [
                                h('Button', {
                                    props: {
                                        type: 'primary',
                                        size: 'small'
                                    },
                                    on: {
                                        'click':()=>{
                                            window.open("http://localhost:8080/flowable-explorer/modeler.html?modelId=" + params.row.sid)
                                        }
                                    },
                                    style: {
                                        marginRight: '5px'
                                    },
                                }, '查看流程'),
                                h('Poptip', {
                                    props: {
                                        confirm: true,
                                        title: '确认选择？',
                                        transfer: true
                                    },
                                    on: {
                                        'on-ok': () => {
                                            this.$ajax.get('http://127.0.0.1:8000/api/delsub?inputfile=' + params.row.sid).then(res => {
                                                let error_num = res.data.error_num;
                                                if (error_num === 1){
                                                    alert("有未绑定的服务")
                                                } else {
                                                    let flowableUrl = "http://localhost:8080/flowable-explorer/" + 'modeler.html?modelId=' + params.row.sid
                                                    this.$ajax.post(`http://localhost:8083/api/modify-state`, qs.stringify({
                                                            requireId: this.requireId,
                                                            url: flowableUrl
                                                        }), { headers: { 'content-type': 'application/x-www-form-urlencoded' }}
                                                    ).then(() => {
                                                        this.$ajax.get(`http://10.111.1.244:30003/solution/toEditing/${this.solutionId}`).then( _ => {
                                                            console.log(_)
                                                        });
                                                        this.$ajax.get(`http://10.111.1.244:30003/solution/toCreated/${this.solutionId}?url=${flowableUrl}`);
                                                        alert("选择成功");
                                                    })
                                                }
                                            })
                                        }
                                    },
                                }, [
                                    h('Button', {
                                        props: {
                                            type: 'primary',
                                            size: 'small'
                                        },
                                        style: {
                                            marginRight: '5px'
                                        },
                                    }, '选择该流程')
                                ]),
                              h('Button', {
                                props: {
                                  type: 'primary',
                                  size: 'small'
                                },
                                on: {
                                  'click':()=>{
                                    this.$ajax.get("http://localhost:8000/api/runscheme?inputfile=" + params.row.sid + "&id=0")
                                  }
                                },
                                style: {
                                  marginRight: '5px'
                                },
                              }, '执行流程'),
                            ])
                        }
                    }
                ],
                srpspColumn: [
                    {
                        title: "需求模式名",
                        key: "goalname",
                        render: (h, params) => {
                            return h('div', params.row.goalname);
                        }
                    }, {
                        title: "服务模式名",
                        key: "spname",
                        render: (h, params) => {
                            return h('div', params.row.spname)
                        }
                    }, {
                        title: "匹配度",
                        key: "md",
                        render: (h, params) => {
                            if (params.row.md === 0){
                                params.row.md = "额外部分"
                            }
                            return h('div', params.row.md)
                        }
                    }
                ],
                consColumn: [
                    {
                        title: "目标名",
                        key: "r",
                        render: (h, params) => {
                            return h('div', params.row.goalname);
                        }
                    }, {
                        title: "约束名",
                        key: "cons",
                        render: (h, params) => {
                            return h('div', params.row.constraintname);
                        }
                    }, {
                        title: "实际值",
                        key: "value",
                        render: (h, params) => {
                            return h('div', params.row.value);
                        }
                    }
                ],
                solColumnData: [],
            }
        },

        created(){
            this.requireId = this.$route.query.requireId;
            this.solutionId = this.$route.query.solutionId;
            console.log(this.$route)
            this.$ajax.get('http://localhost:8089/find_models_id?id=' + this.$route.query.savepath).then(res => {
                res.data.forEach(data=>{
                    this.$ajax.get("http://localhost:8088/findsolution?sid=" + data.id).then(res =>{
                        this.solColumnData.push(res.data)
                    })
                });
            }).catch(function (error) {
                console.log(error);
            });
          console.log(this.solColumnData)
        },
      methods: {
          unsat(){
            this.$ajax.get("http://ios.ngrok2.xiaomiqiu.cn/require/rematch?requireId=" + this.requireId + "&solutionId=" + this.solutionId).then(_ => {
              alert("成功")
            })
          }
      },
      mounted() {
        this.tableHeight = window.innerHeight - this.$refs.table.$el.offsetTop - 80
        //window.innerHeight是浏览器可用高度，this.$refs.table.$el.offsetTop是表格距离浏览器可用高度顶部的距离
      },
    }
</script>

<style scoped>

</style>



// WEBPACK FOOTER //
// src/components/solution.vue