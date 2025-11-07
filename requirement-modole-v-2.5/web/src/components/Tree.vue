<template>
    <div class="block">
        <Button v-if="showTopButton"
                type="primary"
                size="small"
                @click="handleAddTop">添加顶级节点</Button>
        <el-tree
            :data="forest"
            default-expand-all
            :expand-on-click-node="false">
            <span class="custom-tree-node" slot-scope="{ node, data }">
                <Button v-if="showMatchButton && node.level === 1"
                        @click="$emit('matching', data.goal.requireId)"
                        size="small">
                    匹配
                </Button>
                <span v-else-if="showMatchButton">
<!--                    为了让显示所有需求中上下对齐-->
                </span>
                <span>
                    目标:
                    <Input v-if="canEdit" v-model="data.goal.content"
                           :placeholder="data.goal.content" style="width:80px" size="small" ></Input>
                    <span v-else>{{data.goal.content}}</span>
                </span>
                <span v-if="canEdit" @click="showDialog(node, data)">约束</span>
                <span v-else>
                    <span v-if="data.restricts !==undefined && data.restricts.length !== 0">约束:</span>
                    <span v-for="restrict in data.goal.restricts" :key="restrict.key">
                        {{getRestrictString(restrict)}}
                    </span>
                </span>
                <span v-if="canEdit">
                    <Button icon="ios-add"
                            size="small"
                            circle
                            type="primary"
                            @click="handleAdd(node, data)"></Button>
                    <!--                    TODO 按钮不可按逻辑需要改进-->
                    <Button icon="ios-close"
                            size="small"
                            circle
                            type="error"
                            :disabled="singleRoot"
                            @click="handleDelete(node, data)"></Button>
                </span>
            </span>
        </el-tree>
        <Modal :styles="{width:'40%'}"
            v-model="dialogRestrictVisible"
            title="添加约束">
            <Table :columns="columns" :data="goalRestricts">
                <template slot-scope="{index}" slot="key">
                    <Input type="text" v-model="goalRestricts[index].key" :placeholder="goalRestricts[index].key" />
                </template>
                <template slot-scope="{index}" slot="valueType">
                    <Select v-model="goalRestricts[index].valueType" placeholder="请选择" :transfer="true">
                        <Option v-for="item in options" :value="item.value" :key="item.value">{{ item.label   }}</Option>
                    </Select>
                </template>
                <template slot-scope="{index}" slot="value">
<!--                    区间约束-->
                    <template v-if="goalRestricts[index].valueType==='region'">
                        min:<Input type="text" v-model="goalRestricts[index].minValue" :placeholder="''+goalRestricts[index].minValue" />
                        max:<Input type="text" v-model="goalRestricts[index].maxValue" :placeholder="''+goalRestricts[index].maxValue" />
                        unit:<Input type="text" v-model="goalRestricts[index].unit" :placeholder="goalRestricts[index].unit" />
                    </template>
<!--                    时序约束-->
                    <template v-else-if="goalRestricts[index].valueType==='after'">
                        <Select placehoder="请选择" :transfer="true" @on-change="selectTimeRes"
                                @on-open-change="handelTimeRes(index)"  >
                            <Option v-for="item in goalBrother" :value="JSON.stringify(item)" :key="item.id">
                                {{item.goal.content}}
                            </Option>
                        </Select>
                    </template>
                    <template v-else>
                        <Input type="text" v-model="goalRestricts[index].value" :placeholder="goalRestricts[index].value" />
                    </template>
                </template>
                <template slot-scope="{row, index }" slot="action">
                    <Button @click="deleteRestrict(index, row)" type="error"><Icon type="ios-trash-outline" size="16"/></Button>
                </template>
            </Table>
            <Button @click="addRestrict()" style="margin:auto" >增加约束</Button>
            <br>
<!--            {{goalRestricts}}-->
        </Modal>
        <br>
<!--        {{selectedTimeResGoal}}-->
        <br>
<!--        {{forest}}-->
    </div>
</template>

<script>
    export default {
        name: "Tree",
        props:[
            'forest',
            'canEdit',
            'showTopButton',
            'showMatchButton',
        ],
        data(){
            return {
                initParam: {// 新增参数
                    id: 0,
                    goal:{
                        content: 'goal',
                        //TODO requireId为了解决matching中的data.goal.requireId warning，本身没有意义
                        requireId: 0,
                        restricts:[],
                    },
                    children:[]

                },
                options: [
                    {
                        value: 'region',
                        label: '区间'
                    },{
                        value: 'enum',
                        label: '枚举'
                    },{
                        value: 'after',
                        label: '时序(在...之后)'
                    }, {
                        value: 'service-provider',
                        label: '服务提供者'
                    }
                ],
                id:1,
                dialogRestrictVisible: false,
                goalRestricts:[],
                goalBrother:[],
                // 选取时间约束时目标约束的对象
                selectedTimeResGoal:{},
                selectedGoalId:0,
                columns:[
                    {
                        title: '约束名',
                        slot: 'key'
                    },
                    {
                        title: '约束类型',
                        slot: 'valueType'
                    },
                    {
                        title: '约束值',
                        slot: 'value'
                    },
                    {
                        title: '操作',
                        slot: 'action'
                    }
                ]
            }
        },
        computed:{
            singleRoot:function(){
                return this.forest.length === 1 && this.forest[0].children.length=== 0
            }
        },
        components:{

        },
        methods: {
            showDialog(node,data){
                this.goalRestricts=data.goal.restricts;
                this.goalBrother = node.parent.childNodes.map(item=>{
                    return item.data
                }).filter(item=>{
                    return item.id !== data.id;
                });
                this.dialogRestrictVisible=true;
            },
            selectTimeRes(data){
                this.selectedTimeResGoal = JSON.parse(data);
            },
            handelTimeRes(index){
                if (typeof (this.selectedTimeResGoal.id) !== 'undefined') {
                    this.goalRestricts[index].unit = this.selectedTimeResGoal.id;
                    let time = 0;
                    this.selectedTimeResGoal.goal.restricts.forEach(restrict => {
                        if (restrict.valueType === 'after') {
                            time = restrict.minValue + 1;
                        }
                    });
                    if (this.selectedTimeResGoal.goal.restricts.length === 0) {
                        time = 1;
                    }
                    this.goalRestricts[index].minValue = time;
                    this.goalRestricts[index].value = this.selectedTimeResGoal.goal.content;
                }
            },
            getRestrictString(r){
                if (r.valueType === 'region'){
                    return ` ${r.key}:${r.minValue}~${r.maxValue}${r.unit}`
                }
                if (r.valueType === 'after') {
                    return ` 在${r.value}之后进行`
                }
                return ` ${r.key}:${r.value}`;
            },
            handleDelete(_node, _data){
                // 判断是否存在子节点
                if(_data.children && _data.children.length !== 0){
                    this.$message.error("此节点有子级，不可删除！")
                    return false;
                }else{
                    // 删除操作
                    let DeletOprate = () => {
                        const parent = _node.parent;
                        const children = parent.data.children || parent.data;
                        const index = children.findIndex(d => d.id === _data.id);
                        children.splice(index, 1);
                    };
                    DeletOprate()
                }
            },
            handleAdd(_node, _data){// 新增节点
                let obj = JSON.parse(JSON.stringify(this.initParam));// copy参数
                if(!_data.children){
                    this.$set(_data, 'children', [])
                }
                // console.log(_data.id)
                obj.id = this.id++;
                // 新增数据
                _data.children.push(obj)

            },
            handleAddTop(){// 添加顶部节点
                let obj = JSON.parse(JSON.stringify(this.initParam));// copy参数
                obj[this.NODE_KEY] = --this.startId;// 节点id：逐次递减id
                this.forest.push(obj)
            },
            addRestrict(){
                this.goalRestricts.push({
                    key:'',
                    valueType:'',
                    minValue:0,
                    maxValue:9999,
                    unit:0,
                    value:''
                })
            },
            deleteRestrict(index, row){
                this.goalRestricts.splice(index, 1)
            },
        }
    }
</script>

<style scoped>
    .block {
        width:40%;
        margin: auto;
    }
    .custom-tree-node {
        flex: 1;
        display: flex;
        align-items: center;
        justify-content: space-between;
        font-size: 14px;
        padding-right: 8px;
    }
</style>