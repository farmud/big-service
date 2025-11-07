<template>
    <div id="all-rp">
        <h1>所有需求模式</h1>
        <br>
        <div v-for="pattern in requirePatterns" :key="pattern.info.rpId">
            <h2>{{pattern.info.name}}</h2>
<!--            TODO 美化-->
<!--            <span>{{pattern.info.frequency}}</span>-->
            <forest :forest="pattern.data"></forest>
        </div>
    </div>
    
</template>

<script>
    import forest from './Tree'
    export default {
        name: "AllRP-old",
        components:{
            forest
        },
        data(){
            return{
                requirePatterns:[]
            }
        },
        mounted(){
            this.axios.get(`${process.env.VUE_APP_BASE_URL}/api/get-all-rps`).then(response=>{
                this.requirePatterns = response.data
            })
        }
    }
</script>

<style scoped>
    #all-rp {
        text-align: center;
    }
</style>