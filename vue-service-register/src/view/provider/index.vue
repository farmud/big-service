<template>
    <div>
        <el-table
                ref="singleTable"
                :data="tableData"
                highlight-current-row
                @current-change="handleCurrentChange"
                style="width: 100%">
            <el-table-column
                    type="index"
                    width="50">
            </el-table-column>
            <el-table-column
                    property="name"
                    label="提供商名称"
                    width="120">
            </el-table-column>
            <el-table-column
                    property="location"
                    label="提供商地址"
                    width="120">
            </el-table-column>
        </el-table>
        <div style="margin-top: 20px">
            <!--<el-button @click="setCurrent(tableData[1])">选中第二行</el-button>-->
            <!--<el-button @click="setCurrent()">取消选择</el-button>-->
            <el-button @click="add">添加新提供商</el-button>
            <el-button @click="update">修改选中的提供商</el-button>
            <el-button @click="removeData">删除选中的提供商</el-button>
        </div>
        <div v-if="whenAdd">
            <el-form ref="addForm" :model="addForm" :rules="rules" label-width="80px">
                <el-form-item label="提供商名称">
                    <el-input v-model="addForm.name"></el-input>
                </el-form-item>
                <el-form-item label="提供商地址">
                    <el-input type="textarea" autosize v-model="addForm.location"></el-input>
                </el-form-item>
                <el-form-item>
                    <el-button type="primary" @click="onAdd">添加</el-button>
                    <el-button @click="resetAddForm">取消</el-button>
                </el-form-item>
            </el-form>
        </div>
        <div v-if="whenUpdate">
            <el-form ref="updateForm" :model="updateForm" :rules="rules" label-width="80px">
                <el-form-item label="提供商名称">
                    <el-input v-model="updateForm.name"></el-input>
                </el-form-item>
                <el-form-item label="提供商地址">
                    <el-input type="textarea" autosize v-model="updateForm.location"></el-input>
                </el-form-item>
                <el-form-item>
                    <el-button type="primary" @click="onUpdate">修改</el-button>
                    <el-button @click="resetUpdateForm">取消</el-button>
                </el-form-item>
            </el-form>
        </div>
    </div>
</template>
<script>
    import '../../plugins/element.js';
    export default {
        components: {

        },
        data() {
            return {
                tableData: [{
                    providerId: 1,
                    name: '本地服务',
                    location: '哈工大'
                }, {
                    providerId: 2,
                    name: '阿里',
                    location: '杭州'
                }, {
                    providerId: 3,
                    name: '腾讯',
                    location: '深圳'
                }],
                currentRow: null,
                whenAdd: false,
                whenUpdate: false,
                addForm:{
                    providerId:0,
                    name:'',
                    location:''
                },
                updateForm:{
                    providerId:0,
                    name:'',
                    location:''
                },
                rules: {
                    name: [
                        {required: true, message: '请输入提供商名称', trigger: 'blur'},
                        {min: 2, max: 8, message: '长度在 2 到 8 个字符', trigger: 'blur'}
                    ],
                    location: [
                        {required: true, message: '请输入提供商地址', trigger: 'change'}
                    ]
                }
            }
        },
        mounted:function(){
            this.$http.get('/serviceProvider/list')
                .then(response=>response.data)
                .then(data=>{
                    this.tableData = data;
                });
        },
        methods: {
            handleCurrentChange(val) {
                this.currentRow = this.tableData.indexOf(val);
            },
            add(){
                this.whenAdd = true;
                this.whenUpdate = false;
                this.addForm = {
                    providerId:0,
                    name:'',
                    location:''
                }
            },
            update(){
                if (this.currentRow == null) {
                    alert('请先选取其中的一行');
                    return;
                }
                this.whenAdd = false;
                this.whenUpdate = true;
                this.updateForm = this.tableData[this.currentRow];
            },
            removeData(){
                if (this.currentRow == null) {
                    alert('请先选取其中的一行');
                    return;
                }
                this.$http.delete(`/serviceProvider/${this.tableData[this.currentRow].providerId}`)
                    .then((isSuccess)=>{
                        isSuccess?this.tableData.splice(this.currentRow,1):null;
                    })
                    .catch(ex=>{
                        console.error(ex);
                        alert('数据删除失败！');
                    });
            },
            onAdd(){
                this.$refs["addForm"].validate((valid) => {
                    if (valid) {
                        // alert('submit!');
                        this.$http.post('/serviceProvider/create',this.addForm)
                            .then(response=>response.data)
                            .then((data)=>{
                                this.tableData.push(data);
                                this.whenAdd = false;
                            })
                            .catch(ex=>{
                                console.error(ex);
                                alert('数据传输失败！');
                            });
                    } else {
                        alert('表单验证失败!!');
                        return false;
                    }
                });

            },
            resetAddForm(){
                this.whenAdd = false;
            },
            onUpdate(){
                this.$refs["updateForm"].validate((valid) => {
                    if (valid) {
                        this.$http.post(`/serviceProvider/update/${this.updateForm.providerId}`,this.updateForm)
                            .then(response=>response.data)
                            .then((data)=>{
                                this.tableData.splice(this.currentRow,1,data);
                                this.whenUpdate = false;
                            })
                            .catch(ex=>{
                                console.error(ex);
                                alert('数据传输失败！');
                            });
                    } else {
                        alert('表单验证失败!!');
                        return false;
                    }
                });
            },
            resetUpdateForm(){
                this.whenUpdate = false;
            }
        }
    }
</script>