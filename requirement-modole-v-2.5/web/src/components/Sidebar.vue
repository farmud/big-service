<template>
    <div id="sidebar">
        <el-menu router class="el-menu-vertical-demo">
            <el-menu-item index="1" :route="{path:'allRequires',query:{userId:$route.query.userId}}">
                <i class="el-icon-menu"></i>
                <span slot="title">需求维护</span>
            </el-menu-item>
            <el-menu-item index="1" :route="{path:'allRP',query:{userId:$route.query.userId}}">
                <i class="el-icon-document"></i>
                <span slot="title">需求模式维护</span>
            </el-menu-item>
<!--            <el-menu-item index="1" :route="{path:'addRequire',query:{userId:$route.query.userId}}">-->
<!--                <i class="el-icon-document"></i>-->
<!--                <span slot="title">增加需求</span>-->
<!--            </el-menu-item>-->
<!--            <el-menu-item index="1" :route="{path:'addRP',query:{userId:$route.query.userId}}">-->
<!--                <i class="el-icon-document"></i>-->
<!--                <span slot="title">增加需求模式</span>-->
<!--            </el-menu-item>-->

        </el-menu>
    </div>
</template>

<script>
    export default {
        name: "Sidebar"
    }
</script>

<style scoped>

</style>