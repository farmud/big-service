import Vue from "vue";
import VueRouter from "vue-router";

Vue.use(VueRouter);
// Router的内置属性

const Layout = ()=>import("../components/Layout.vue");
const Login = ()=>import("../components/Login.vue");
const AllRequires = ()=>import("../components/AllRequires.vue");
const AddRequire = ()=>import("../components/AddRequire.vue");
const AllRPOld = () => import("../components/AllRP-old.vue");
const AddRP = () => import("../components/AddRP.vue");
const Search = () => import("../components/Search.vue");
const UserInfo = () => import("../components/UserInfo.vue");
const AllRequiresOld = () => import("../components/AllRequires-old.vue")
const AllRP = () => import("../components/AllRP.vue");

export default new VueRouter({
    // mode: 'hash',  //要使用hash模式还是 history模式 我们一般情况下还是用 hash模式 history在后台支持的情况下可以开启
    base: process.env.BASE_URL,  // 应用的基路径。例如，如果整个单页应用服务在 /app/ 下，然后 base 就应该设为 "/app/"
    routes: [              //这就是真正写路由的地方了
        {
            path: '/home',
            component: Layout,
            children: [
                {
                    path: 'allRequires',
                    name: 'allRequires',
                    component: AllRequires,
                },
                {
                    path: 'addRequire',
                    name: 'addRequire',
                    component: AddRequire,
                },
                {
                    path: 'addRP',
                    name: 'addRP',
                    component: AddRP,
                },
                {
                    path: 'allRP',
                    name: 'allRP',
                    component: AllRP
                },
                {
                    path: 'search',
                    name: 'search',
                    component: Search
                },
                //TODO 删除不用的router
                {
                    path: 'user-info',
                    name: 'user-info',
                    component: UserInfo
                },
                {
                    path: 'tree-table',
                    name: 'tree-table',
                    component: AllRP
                },
                {
                    path: 'old-requires',
                    component: AllRequiresOld
                },
                {
                    path: '',
                    component: AllRequires,
                },

            ]
        },
        {
            path: '/',        //  当路由是/的时候 我们匹配哪个组件(这里是Home.vue)
            name: 'allRequires',
            component: AllRequires
            // name: 'login',
            // component: Login
        }
    ]
})
