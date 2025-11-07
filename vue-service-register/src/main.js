import Vue from 'vue'
import Axios from 'axios'
import App from './App.vue'
import './plugins/element.js'
import { router } from './router';

Vue.config.productionTip = false;

Axios.defaults.baseURL = `http://127.0.0.1:8090/`;
Vue.prototype.$http = Axios;


new Vue({
    router,
    el: '#app',
    render: h => h(App)
}).$mount('#main_div');