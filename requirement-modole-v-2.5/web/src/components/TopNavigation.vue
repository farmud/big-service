<template>
    <div id="top-navigation">
        <Menu mode="horizontal" theme="dark" active-name="1">
            <Submenu name="1">
                <template slot="title">
                    <Icon type="ios-body-outline" />
                    需求
                </template>
                <MenuItem name="1-1" :to="{path:'allRequires',query:{userId:$route.query.userId}}">所有需求</MenuItem>
                <MenuItem name="1-2" :to="{path:'addRequire',query:{userId:$route.query.userId}}">增加需求</MenuItem>
                <MenuItem name="1-3" :to="{path:'tree-table',query:{userId:$route.query.userId}}">树表格</MenuItem>
            </Submenu>
            <Submenu name="2">
                <template slot="title">
                    <Icon type="md-filing" />
                    需求模式
                </template>
                <MenuItem name="2-1" :to="{path:'allRP',query:{userId:$route.query.userId}}">所有需求模式</MenuItem>
                <MenuItem name="2-2" :to="{path:'addRP',query:{userId:$route.query.userId}}">增加需求模式</MenuItem>
            </Submenu>
            <span id="search-input">
            <Input v-model="detail" style="width: auto">
<!--                TODO 加检索功能： 支持查询子目标，但是显示完整需求；-->
                <Select v-model="option" slot="prepend" style="width: 80px">
                    <Option value="require">需求</Option>
                    <Option value="require-pattern">需求模式</Option>
                </Select>
                <Button slot="append" icon="ios-search" @click="search"></Button>
            </Input>
            </span>
            <span id="user-head">
                <Avatar icon="ios-person" @click.native="userInfo" size="small" />
            </span>
        </Menu>
    </div>
</template>

<script>
    export default {
        name: "TopNavigation",
        data() {
            return {
                option:'',
                detail:'',
            }
        },
        methods:{
            search(){
                this.$router.push({
                    path:"/home/search",
                    query:{
                        detail: this.detail,
                        option: this.option,
                        userId: this.$route.query.userId
                    }
                })
            },
            userInfo(){
                this.$router.push({
                    path:"/home/user-info",
                    query:{
                        userId: this.$route.query.userId
                    }
                })
            }
        }
    }
</script>

<style scoped>
    #top-navigation {
        position: fixed;
        width: 100%;
        top: 0;
        right: 0;
    }

    #search-input {
        width:50%;
        height: 50%;
        position: absolute;
        margin: auto;
        top:0;
        bottom:0;
        left:0;
        right:20%;
    }

    #user-head {
        position: absolute;
        right:3%;
    }

</style>