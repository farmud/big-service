<template>
  <div id="login">
      <Card class="login-card">
          <h1 v-if="isLogin">登录</h1>
          <h1 v-else>注册</h1>
          <Form ref="formInline" :model="formInline" :rules="ruleInline">
            <FormItem prop="user">
                <Input type="text" v-model="formInline.username" placeholder="Username">
                    <Icon type="ios-person-outline" slot="prepend"></Icon>
                </Input>
            </FormItem>
            <FormItem prop="password">
                <Input type="password" v-model="formInline.password" placeholder="Password">
                    <Icon type="ios-lock-outline" slot="prepend"></Icon>
                </Input>
            </FormItem>
            <FormItem v-if="isLogin">
                <Button @click="isLogin=false">注册</Button>
                <Button type="primary" @click="handleSubmit('formInline')">登录</Button>
            </FormItem>
              <FormItem v-else>
                  <Button @click="register()">注册</Button>
                  <Button @click="isLogin=true" type="primary">回到登录</Button>
              </FormItem>
        </Form>
      </Card>
  </div>
</template>
<script>

    export default {
        name: 'login',
        data() {
            return {
                isLogin: true,
                formInline: {
                    username: '',
                    password: ''
                },
                ruleInline: {
                    username: [
                        {required: true, message: 'Please fill in the user name', trigger: 'blur'}
                    ],
                    password: [
                        {required: true, message: 'Please fill in the password.', trigger: 'blur'},
                    ]
                }
            }
        },
        methods: {
            handleSubmit() {
                this.axios.post(`${process.env.VUE_APP_BASE_URL}/api/login`, {
                    username: this.formInline.username,
                    password: this.formInline.password
                }).then(response => {
                    //TODO 失败管理
                    this.$router.push({path: "/home/allRequires", query: {userId: response.data}})
                })
            },
            register() {
                this.axios.post(`${process.env.VUE_APP_BASE_URL}/api/register`, {
                    username: this.formInline.username,
                    password: this.formInline.password
                }).then(response => {
                    //TODO 异常检测
                    console.log(response);
                    this.isLogin = true
                })
            }
        }

    };
</script>

<style scoped>
    #login {
        height: 100%;
        display: flex;
    }
    .login-card {
        width:20%;
        margin: auto;
        text-align: center;
        flex-direction: column;        /*元素的排列方向为垂直*/
        align-items: center;
    }
</style>