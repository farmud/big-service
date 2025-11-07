<template>
    <div id="user-info">
        {{userInfo}}
    </div>
</template>

<script>
    export default {
        name: "UserInfo",
        data(){
            return{
                userInfo:{},
            }
        },
        created() {
            this.axios.get(`${process.env.VUE_APP_BASE_URL}/api/user-info?userId=${this.$route.query.userId}`).then(response=>{
                this.userInfo = response.data;
            })
        }
    }
</script>

<style scoped>

</style>