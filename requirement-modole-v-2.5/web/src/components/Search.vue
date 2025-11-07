<template>
    <div id="search">
        <h1>搜索结果</h1>
        <br>
        <div v-if="option==='require'">
            <forest :forest="requirement" :isTree="true"></forest>
        </div>
        <div v-else>
            <div v-for="pattern in requirePattern" :key="pattern.info.rpId">
                <h2>{{pattern.info.name}}</h2>
                <!--            TODO 美化-->
                <!--            <span>{{pattern.info.frequency}}</span>-->
                <forest :forest="pattern.data" :isTree="true"></forest>
            </div>
        </div>
    </div>
</template>

<script>
    import forest from './Tree'
    export default {
        name: "Search",
        components: {
            forest
        },
        data(){
            return{
                requirement:[],
                requirePattern:[
                    {
                        info:{
                            name:'',
                            rpId:0,
                            frequency:0,
                        },
                        // data:this.require
                    }
                ],
                option:this.$route.query.option,
            }
        },
        mounted(){
            this.getData(this.$route.query.detail, this.$route.query.userId)
        },
        methods:{
            getData(detail, userId) {
                if (this.option === 'require') {
                    this.axios.get(`${process.env.VUE_APP_BASE_URL}/api/search-goal?detail=${detail}&userId=${userId}`).then(response=>{
                        this.requirement = response.data
                    })
                } else {
                    this.axios.get(`${process.env.VUE_APP_BASE_URL}/api/search-rp?detail=${detail}`).then(response=>{
                        this.requirePattern = response.data;
                    })
                }
            }
        },
        watch: {
            '$route' (to, from) {
                this.option = to.query.option;
                this.getData(to.query.detail, to.query.userId);
            }
        }

    }
</script>

<style scoped>
    #search {
        text-align: center;
    }
</style>