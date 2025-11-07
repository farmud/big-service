<template>
    <div id="all-requires">
        <h1>所有需求</h1>
        <br>
        <forest :forest="requires" @matching="matching" :canEdit="false" :show-match-button="true"></forest>

        <el-dialog
            :visible.sync="visible"
            :fullscreen="true"
            :before-close="handleClose">
            <iframe :src="flowableUrl" width="100%" :height="iframeHeight">
            </iframe>
        </el-dialog>
    </div>
</template>

<script>
    import forest from './Tree'
    import baseUrl from '../data/api';
    export default {
        name: "AllRequires",
        components:{
            forest
        },
        data(){
            return{
                requires:[],
                visible: false,
                flowableUrl: '',
                delsubData: {file:'', url: ''}
            }
        },
        mounted(){
            this.axios.get(`${process.env.VUE_APP_BASE_URL}/api/get-all-requests?userId=${this.$route.query.userId}`).then(response=>{
                this.requires = response.data
            })
        },
        computed:{
            iframeHeight: function (){
                return screen.availHeight * 0.85 + 'px';
            }
        },
        methods:{
            matching(requireId){
                // console.log(requireId);
                this.axios.get(`${process.env.VUE_APP_BASE_URL}/api/matching?requireId=${requireId}`).then(response=>{
                    const result = response.data;
                    // result.success[0].rps.info.rpId = 4
                    // console.log(result)
                    if (process.env.NODE_ENV === 'production') {
                        this.axios.post(`${baseUrl.matchUrl}/api/getrequest`, result).then(response=>{
                            // //TODO 异常
                            // //TODO url改成response中得到的
                            this.visible = true;
                            this.flowableUrl = response.data.url;
                            this.delsubData.file = response.data.savepath.split('/').reverse()[1];
                            this.delsubData.url = response.data.url.split('/').reverse()[0];
                        })
                    }
                })
            },
            handleClose(done) {
                this.$confirm('确认关闭？')
                    .then(_ => {
                        //TODO 需要有返回值
                        this.axios.get(`${baseUrl.matchUrl}/api/delsub?inputfile=${this.delsubData.file}&url=${this.delsubData.url}`).then(res=>{
                            console.log(res)
                        });
                        this.visible = false;
                    })
                    .catch(_ => {});
            }
        }

    }
</script>

<style scoped>
    #all-requires {
        text-align: center;
    }
</style>