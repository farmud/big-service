<template>
    <div>
        <div>所属服务：<el-select v-model="serviceId"  placeholder="请选择" @change="setTableData">
            <el-option
                    v-for="item in serviceData"
                    :key="item.serviceId"
                    :label="item.serviceName"
                    :value="item.serviceId">
            </el-option>
        </el-select></div>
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
                    label="所属服务"
                    width="120">
                <template v-slot="scope">
                    <span style="margin-left: 10px">{{ getServiceName(scope.row.serviceId) }}</span>
                </template>
            </el-table-column>
            <el-table-column
                    label="接口类型"
                    width="120">
                <template v-slot="scope">
                    <span style="margin-left: 10px">{{getServiceType(scope.row)}}</span>
                </template>
            </el-table-column>
            <!--<el-table-column-->
                    <!--label="接口输入"-->
                    <!--width="120">-->
                <!--<template slot-scope="scope">-->
                    <!--<span style="margin-left: 10px">{{ JSON.stringify(scope.row.has_input) }}</span>-->
                <!--</template>-->
            <!--</el-table-column>-->
            <el-table-column
                    label="接口输出"
                    width="120">
                <template v-slot="scope">
                    <span style="margin-left: 10px">{{scope.row.hasOutput || scope.row.has_output}}</span>
                </template>
            </el-table-column>
            <el-table-column
                    label="接口绑定模版"
                    width="120">
                <template v-slot="scope">
                    <span style="margin-left: 10px">{{ getTemplateById(scope.row.templateId)}}</span>
                </template>
            </el-table-column>
            <!--<el-table-column-->
                    <!--label="服务创建时间"-->
                    <!--width="120">-->
                <!--<template slot-scope="scope">-->
                    <!--<span style="margin-left: 10px">{{ scope.row.createTimestamp | formatDate }}</span>-->
                <!--</template>-->
            <!--</el-table-column>-->
        </el-table>
        <div style="margin-top: 20px">
            <!--<el-button @click="setCurrent(tableData[1])">选中第二行</el-button>-->
            <!--<el-button @click="setCurrent()">取消选择</el-button>-->
            <el-button @click="add">添加服务接口</el-button>
            <!--<el-button @click="update">修改选中的服务接口</el-button>-->
            <el-button @click="removeData">删除选中的服务接口</el-button>
            <el-button @click="exectue">测试选中的服务接口</el-button>
        </div>
        <div v-if="whenAdd">
            <el-form ref="addForm" :model="addForm" :rules="rules" label-width="80px">
                <el-form-item label="接口类型">
                    <el-select v-model="addForm.api_type" placeholder="请选择">
                        <el-option
                                v-for="item in ['API','UI']"
                                :key="item"
                                :label="item"
                                :value="item">
                        </el-option>
                    </el-select>
                </el-form-item>
                <!--<el-form-item label="接口输入">-->
                    <!--<el-form-item label="参数数量">-->
                        <!--<el-input v-model="addForm.input_size"></el-input>-->
                    <!--</el-form-item>-->
                    <!--<el-form-item v-for="count in addForm.input_size"  :label="'参数'+count">-->
                        <!--<el-input v-model="addForm.has_input[count-1]"></el-input>-->
                    <!--</el-form-item>-->
                <!--</el-form-item>-->
                <!--<el-form-item label="接口输出">-->
                    <!--<el-input  v-model="addForm.has_output"></el-input>-->
                <!--</el-form-item>-->
                <!--<el-form-item label="接口绑定模版">-->
                    <!--<el-input type="textarea" autosize v-model="addForm.binding_template"></el-input>-->
                <!--</el-form-item>-->
                <el-form-item label="接口定义文件">
                    <el-upload
                            class="upload-demo"
                            action="https://jsonplaceholder.typicode.com/posts/"
                            :on-preview="handlePreview"
                            :on-remove="handleRemove"
                            :before-remove="beforeRemove"
                            :on-exceed="handleExceed"
                            :file-list="fileList">
                        <el-button size="small" type="primary">点击上传</el-button>
<!--                        <div slot="tip" class="el-upload__tip">请上传指定格式的文件</div>-->
                      <div  class="el-upload__tip">请上传指定格式的文件</div>-->
                      <div>

                      </div>
                    </el-upload>
                </el-form-item>
                <el-form-item>
                    <el-button type="primary" @click="onAdd">添加</el-button>
                    <el-button @click="resetAddForm">取消</el-button>
                </el-form-item>
            </el-form>
        </div>
        <div v-if="whenUpdate">
            <el-form ref="updateForm" :model="updateForm" :rules="rules" label-width="80px">
                    <el-form-item label="接口类型">
                        <el-select v-model="updateForm.api_type" placeholder="请选择">
                            <el-option
                                    v-for="item in ['API','UI']"
                                    :key="item"
                                    :label="item"
                                    :value="item">
                            </el-option>
                        </el-select>
                    </el-form-item>
                    <!--<el-form-item label="接口输入">-->
                       <!--<el-button @click="addArgs">添加参数</el-button> <el-button @click="delLastArgs">删除最后一个参数</el-button>-->
                        <!--<el-form-item v-for="count in updateForm.input_size"  :label="'参数'+count">-->
                            <!--<el-input v-model="addForm.has_input[count-1]"></el-input>-->
                        <!--</el-form-item>-->
                    <!--</el-form-item>-->
                    <el-form-item label="接口输出">
                        <el-input  v-model="updateForm.has_output"></el-input>
                    </el-form-item>
                    <el-form-item label="接口绑定模版">
                        <el-input type="textarea" autosize v-model="updateForm.binding_template"></el-input>
                    </el-form-item>
                <el-form-item>
                    <el-button type="primary" @click="onUpdate">修改</el-button>
                    <el-button @click="resetUpdateForm">取消</el-button>
                </el-form-item>
            </el-form>
        </div>
        <div v-if="whenExecute">
            <el-form ref="exectueForm" :model="exectueForm" :rules="rules" label-width="80px">
                <el-form-item v-for="(item, index) in exectueForm" :key="item.key" :index="index" v-bind:label="item.key">
                    <el-input  v-model="exectueForm[index].value"></el-input>
                </el-form-item>
                <el-form-item>
                <el-button type="primary" @click="onExecute">执行</el-button>
            </el-form-item>
            </el-form>
        </div>
        <iframe v-if="whenExecute && isUI" v-bind:src="sub_url"  width="400px" height="500px">

        </iframe>
        <div v-if="whenExecute">
            {{executeResult}}
        </div>
        <!--<div>
            {{apiData}}
        </div>-->
    </div>
</template>
<script>
    import '../../plugins/element.js';
    export default {
        components: {},
        data() {
            return {
                serviceId:0,
                tableData:[],
                templateData:[],
                apiData:[{ "serviceId": 1, "api_id": 1, "api_type": "API", "has_input": [ {name:"range_from",type:"xsd:int"},{name:"range_to",type:"xsd:int"}], "has_output": "xsd:int", "binding_template": "{\n \"method\":\"get\",\n \"url\":\"http://${service_name}/get_random?range_from=${param_range_from}&range_to=${param_range_to}\"\n}", "createTimestamp": 1569192220000, "input_size": 0 }],
                serviceData:[
                    {
                        serviceId: 1,
                        serviceName: 'api-demo',
                        serviceCategory: 1,
                        providerId: 1,
                        textDescription: '这是一个API类服务的Demo',
                        version: '0.0.1',
                        createTimestamp: 1569192220000
                    }, {
                        serviceId: 2,
                        serviceName: 'ui-demo',
                        serviceCategory: 2,
                        providerId: 2,
                        textDescription: '这是一个UI类服务的Demo',
                        version: '0.0.1',
                        createTimestamp: 1569192520000
                    }
                ],
                currentRow: null,
                // currentApi: null,
                whenAdd: false,
                whenUpdate: false,
                whenExecute: false,
                executeApi:0,
                executeResult:'',
                isUI:false,
                sub_url:"www.baidu.com",
                addForm:{

                },
                updateForm:{

                },
                exectueForm:[],
                rules: {

                }
            }
        },
        mounted:function(){
            Promise.all([this.$http.get('/service/list'),this.$http.get('/serviceApi/list'),this.$http.get('/serviceInvokeTemplate/list')])
                .then(responses=>{
                    this.apiData = responses[1].data;
                    this.serviceData = responses[0].data;
                    this.templateData = responses[2].data;
                });
        },
        methods: {
            setTableData:function () {
                let apis = this.apiData.filter(api=>api.serviceId == this.serviceId);
                this.tableData = apis.length>0?[... apis]:[];
            },
            handleCurrentChange(val) {
                // this.currentApi = val;
                this.currentRow = this.apiData.indexOf(val);
            },
            add(){
                this.addForm = {
                    serviceId: this.serviceId,
                    api_id:0,
                    api_type: 'API',
                    // input_size:0,
                    // has_input:[],
                    // has_output:'',
                    // binding_template:""
                    hasOutput:""
                };
                this.whenAdd = true;
                this.whenUpdate = false;
            },
            exectue(){
                if (this.currentRow == null) {
                    alert('请先选取其中的一行');
                    return;
                }
                this.executeApi = this.apiData[this.currentRow].apiId;
                this.exectueForm = [];
                let template = this.getTemplateById(this.apiData[this.currentRow].templateId);
                const pattern = /\$\{param_.*?\}/;
                let group = null;
                do{
                    group = template.match(pattern);
                    if (group!=null && group.length>0){
                        this.exectueForm.push({
                           key: group[0].substr(2,group[0].length-3),
                            value:''
                        });
                        template = template.replace(group[0],'');
                    }
                }while (group!=null && group.length>0);

                this.whenExecute = true;
            },
            onExecute(){
                let data = {};
                this.exectueForm.forEach(item=>data[item.key]=item.value);
                this.$http.get(`${process.env.VUE_APP_BASE_URL}/serviceApi/test/${this.executeApi}`,{params:data})
                    .then((response)=>response.data)
                    .then(dt=>{
                        this.executeSession = dt;
                    // this.executeResult = dt;
                    const that = this;
                    if (this.apiData[this.currentRow].apiTypeId==2){
                        this.isUI=true;
                        let serviceIndex = this.serviceData.findIndex(service=>service.serviceId == this.apiData[this.currentRow].serviceId);

                        this.sub_url = this.serviceData[serviceIndex].servicePath;
                        this.interval = setInterval(()=> {
                            if (this.whenExecute)
                                this.$http.get("/serviceApi/test/state/"+this.executeSession)
                                    .then((response)=>response.data)
                                    .then(data=>{
                                        that.executeResult = data[that.executeApi];
                                    });
                        },1000);
                    }else {
                        that.isUI = false;
                        if (that.interval){
                            clearInterval(that.interval);
                            that.interval = 0;
                        }
                        this.$http.get("/serviceApi/test/state/"+this.executeSession)
                            .then((response)=>response.data)
                            .then(data=>{
                                that.executeResult = data[that.executeApi];
                            });
                    }
                });
            },
            update(){
                if (this.currentRow == null) {
                    alert('请先选取其中的一行');
                    return;
                }
                this.updateForm = this.apiData[this.currentRow];
                this.updateForm.hasInput = this.updateForm.hasInput || [];
                this.updateForm.input_size = this.updateForm.has_input.length;
                this.whenAdd = false;
                this.whenUpdate = true;
            },
            removeData(){
                if (this.currentRow == null) {
                    alert('请先选取其中的一行');
                    return;
                }
                this.$http.delete(`/serviceApi/${this.tableData[this.currentRow].providerId}`)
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
                        this.$http.post('/serviceApi/attach',this.addForm)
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
                        this.apiData.splice(this.currentRow,1,this.updateForm);
                        this.whenUpdate = false;
                    } else {
                        alert('表单验证失败!!');
                        return false;
                    }
                });
            },
            resetUpdateForm(){
                this.whenUpdate = false;
            },
            getServiceName(serviceId){
              console.log(serviceId)
                let index = this.serviceData.findIndex(service=>service.serviceId == serviceId);
                return this.serviceData[index].serviceName;
            },
            getTemplateById(templateId){
                let index = this.templateData.findIndex(template=>template.templateId == templateId);
                if (index>=0)
                    return this.templateData[index].templateContext;
                return '';
            },
            getServiceType(row){
              console.log(row)
              // if (row.api_type){
              //
              //     return row.api_type==1?"API":"UI";
              // }
              return row.api_type;
            },
            addArgs(){
                this.updateForm.has_input.push('');
                this.updateForm.input_size +=1;
            },
            delLastArgs(){
                this.updateForm.input_size -=1;
                this.updateForm.has_input.pop();
            },
            handleRemove(file, fileList) {
                console.log(file, fileList);
            },
            handlePreview(file) {
                console.log(file);
                if (file!=null){
                    let reader = new FileReader();
                    reader.onloadend = ()=>{
                        console.info(reader.result);
                        this.addForm.hasOutput = reader.result;
                    };
                    reader.readAsText(file.raw);
                }
            },
            handleExceed(files, fileList) {
                this.$message.warning(`当前限制选择 3 个文件，本次选择了 ${files.length} 个文件，共选择了 ${files.length + fileList.length} 个文件`);
            },
            beforeRemove(file) {
                return this.$confirm(`确定移除 ${ file.name }？`);
            }
        },
        filters: {
            formatDate: function (value) {
                let date = new Date(value);
                let y = date.getFullYear();
                let MM = date.getMonth() + 1;
                MM = MM < 10 ? ('0' + MM) : MM;
                let d = date.getDate();
                d = d < 10 ? ('0' + d) : d;
                let h = date.getHours();
                h = h < 10 ? ('0' + h) : h;
                let m = date.getMinutes();
                m = m < 10 ? ('0' + m) : m;
                let s = date.getSeconds();
                s = s < 10 ? ('0' + s) : s;
                return y + '-' + MM + '-' + d + ' ' + h + ':' + m + ':' + s;
            }
        },
        limitWordLength:function (value) {
            value = value || '';
            return value.length>8?(value.slice(0,8)+'……'):value;
        }
    }
</script>