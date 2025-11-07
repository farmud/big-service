<template>
  <div id="index">
    <dv-full-screen-container class="bg">
      <dv-loading v-if="loading">Loading...</dv-loading>
      <div v-else class="host-body">
        <div class="d-flex jc-center">
          <dv-decoration-10 style="width:33.3%;height:.0625rem;" />
          <div class="d-flex jc-center">
            <dv-decoration-8 :color="['#568aea', '#000000']" style="width:2.5rem;height:.625rem;" />
            <div class="title">
              <span class="title-text">大服务可视化平台</span>
              <dv-decoration-6
                class="title-bototm"
                :reverse="true"
                :color="['#50e3c2', '#67a1e5']"
                style="width:3.125rem;height:.1rem;"
              />
            </div>
            <dv-decoration-8
              :reverse="true"
              :color="['#568aea', '#000000']"
              style="width:2.5rem;height:.625rem;"
            />
          </div>
          <dv-decoration-10 style="width:33.3%;height:.0625rem; transform: rotateY(180deg);" />
        </div>

        <!-- 第二行 -->
        <div class="d-flex jc-between px-2">
          <div class="d-flex" style="width: 40%">
            <div
              class="react-right ml-4"
              style="width: 6.25rem; text-align: left;background-color: #0f1325;"
            >
              <span class="react-before"></span>
              <span class="text">大服务资源管理</span>
            </div>
            <div class="react-right ml-3" style="background-color: #0f1325;">
              <span class="text colorBlue"></span>
            </div>
          </div>
          <div style="width: 40%" class="d-flex">
            <div class="react-left bg-color-blue mr-3"
                 style="width: 6.25rem; text-align: right;background-color: #0f1325;"
            >
            </div>
            <div
              class="react-left mr-4"
              style="width: 6.25rem; background-color: #0f1325; text-align: right;"
            >
              <span class="react-after"></span>
              <span class="text">{{dateYear}} {{dateWeek}} {{dateDay}}</span>
            </div>
          </div>
        </div>

        <div class="body-box">
          <!-- 第三行数据 -->
          <div class="content-box">
            <div>
              <dv-border-box-13>
                <CenterRpList :allrps="allRps" />
              </dv-border-box-13>
            </div>
            <div>
              <dv-border-box-12>
                <CenterRpGraph :all-rps="allRps"/>
              </dv-border-box-12>
            </div>
            <!-- 中间 -->
            <div>
              <CenterInfo />
            </div>
            <!-- 中间 -->
            <div>
              <dv-border-box12>
                <CenterSpGraph :all-sps="allSps"/>
              </dv-border-box12>
            </div>
            <div>
              <dv-border-box-13>
                <CenterSpList :allsps="allSps"/>
              </dv-border-box-13>
            </div>
          </div>

          <!-- 第四行数据 -->
          <div class="bototm-box">
            <dv-border-box-13>
              <CenterRequire />
            </dv-border-box-13>
            <div>
              <dv-border-box12>
                <CenterServiceList :allsvc="allSvc" />
              </dv-border-box12>
            </div>
            <div>
              <dv-border-box-13>
                <CenterServiceGraph :allsvc="allSvc"/>
              </dv-border-box-13>
            </div>
          </div>

        </div>
      </div>
    </dv-full-screen-container>
  </div>
</template>

<script>
import { formatTime } from '../utils/index.js'
import CenterRpList from "./center-rp/center-rp-list";
import CenterRpGraph from "./center-rp/center-rp-graph";
import CenterSpList from  "./center-sp/center-sp-list"
import CenterSpGraph from './center-sp/center-sp-graph';
import CenterServiceList from "./center-service/center-service-list";
import CenterServiceGraph from "./center-service/center-service-graph";
import CenterRequire from "./center-require/center-require"
import CenterInfo from "./center-info/center-info"
export default {
  data () {
    return {
      loading: true,
      dateDay: null,
      dateYear: null,
      dateWeek: null,
      weekday: ["周日", "周一", "周二", "周三", "周四", "周五", "周六"],
      allRps: [],
      allSps: [],
      allSvc: [],
      allCategories: [],
    };
  },
  components: {
    CenterRpList,
    CenterRpGraph,
    CenterSpList,
    CenterSpGraph,
    CenterServiceList,
    CenterServiceGraph,
    CenterRequire,
    CenterInfo
  },
  created() {
    // this.getServicePatterns()
    this.getRequirePatterns()
    this.getServices()
  },
  mounted () {
    this.timeFn();
    this.cancelLoading();
  },
  methods: {
    timeFn () {
      setInterval(() => {
        this.dateDay = formatTime(new Date(), 'HH: mm: ss');
        this.dateYear = formatTime(new Date(), 'yyyy-MM-dd');
        this.dateWeek = this.weekday[new Date().getDay()];
      }, 1000)
    },
    cancelLoading () {
      setTimeout(() => {
        this.loading = false;
      }, 500);
    },
    getRequirePatterns(){
      this.$axios.get(`${process.env.VUE_APP_NODE_ADMIN_URL}/all/api/get-all-rps`).then(res => {
        res.data.forEach(rp => {
          this.allRps.push(rp)
        })
      })
      console.log("allRps", this.allRps)
    },
    getServices(){
      this.$axios.get(`${process.env.VUE_APP_NODE_ADMIN_URL}/dashboard/service/classify`).then(res => {
        this.allSvc = res.data
        console.log("center-allsvc", this.allSvc)
      })
    },
  }
};
</script>

<style lang="scss">
@import '../assets/scss/index.scss';
</style>
