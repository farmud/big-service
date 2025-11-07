<!--<template>-->
<!--  <div class="sidebar-logo-container" :class="{'collapse':collapse}">-->
<!--    <transition name="sidebarLogoFade">-->
<!--      <router-link v-if="collapse" key="collapse" class="sidebar-logo-link" to="/">-->
<!--        <img v-if="logo" :src="logo" class="sidebar-logo">-->
<!--        <h1 v-else class="sidebar-title">{{ title }} </h1>-->
<!--      </router-link>-->
<!--      <router-link v-else key="expand" class="sidebar-logo-link" to="/">-->
<!--&lt;!&ndash;        <img v-if="logo" :src="logo" class="sidebar-logo">&ndash;&gt;-->
<!--        <h1 class="sidebar-title">{{ title }} </h1>-->
<!--        <h1 class="sidebar-title">{{ title1 }} </h1>-->
<!--      </router-link>-->
<!--    </transition>-->
<!--  </div>-->
<!--</template>-->
<template>
  <div :class="'logo-container-vertical'">
    <router-link to="/">
      <!-- 这里是logo变更的位置 -->
      <!--      <img v-if="logo" class="logo" :icon-class="logo" />-->
      <span
        class="title"
        :class="{ 'hidden-xs-only': layout === 'horizontal' }"
        :title="title"
      >
        {{ title }}
      </span>
    </router-link>
  </div>
</template>
<script>
export default {
  name: 'SidebarLogo',
  props: {
    collapse: {
      type: Boolean,
      required: true
    }
  },
  data() {
    return {
      title: '分布式协同平台服务方案匹配数据管理工具',
      title1: '分布式协同平台服务方案匹配数据管理工具',
      logo: 'https://wpimg.wallstcn.com/69a1c46c-eb1c-4b46-8bd4-e9e686ef5251.png'
    }
  }
}
</script>

<style lang="scss" scoped>
@mixin container {
  position: relative;
  height: 65px;
  overflow: hidden;
  line-height: 65px;
  background: rgb(40, 44, 52);
}
@mixin logo {
  display: inline-block;
  width: 32px;
  height: 32px;
  margin-right: 5px;
  color: #fff;
  vertical-align: middle;
}

@mixin title {
  display: inline-block;
  overflow: hidden;
  font-size: 16px;
  line-height: 20px;
  color: #fff;
  text-overflow: ellipsis;
  white-space: pre-wrap;
  vertical-align: middle;
}
.logo-container-vertical {
  @include container;

  height: 75px;
  line-height: 75px;
  text-align: center;

  .logo {
    @include logo;
  }

  .title {
    @include title;

    max-width: calc(#{256px} - 60px);
  }
}
.logo-container-horizontal {
  @include container;

  .logo {
    @include logo;
  }

  .title {
    @include title;
  }
}
.sidebarLogoFade-enter-active {
  transition: opacity 1.5s;
}

.sidebarLogoFade-enter,
.sidebarLogoFade-leave-to {
  opacity: 0;
}

.sidebar-logo-container {
  position: relative;
  width: 100%;
  height: 50px;
  line-height: 50px;
  background: #2b2f3a;
  text-align: center;
  overflow: hidden;

  & .sidebar-logo-link {
    height: 100%;
    width: 100%;

    & .sidebar-logo {
      width: 12px;
      height: 12px;
      vertical-align: middle;
      margin-right: 10px;
    }

    & .sidebar-title {
      display: inline-block;
      margin: 0;
      color: #fff;
      font-weight: 600;
      line-height: 50px;
      font-size: 12px;
      font-family: Avenir, Helvetica Neue, Arial, Helvetica, sans-serif;
      vertical-align: top;
    }
  }

  &.collapse {
    .sidebar-logo {
      margin-right: 0px;
    }
  }
}
</style>
