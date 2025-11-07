# 大服务平台需求模块后端部分
1. 本地配置一下数据库用的v_2版本的 D:\Projects\BigService\requirement-modole-v-2.5\big_service_v2_distributed.sql
2. 前端修改了一个版本；
3. 没有登录接口，先去掉这个页面，直接跳转进去。需要用户id的地方固定
4. 运行前端yarn insatll-》 yarn run serve
5. 8080运行
6. 知识图谱平台还没配置

## 开发环境
- java1.8及以上
- maven
- mysql5.7

## 文档
> 文档使用swagger生成，可以运行项目后可以进入{baseUrl}/swagger-ui.html查看文档和*测试*接口
> 运行[SwaggerDocGenerator](./src/test/java/ices/bigservice/require/SwaggerDocGenerator.java)可以在[./docs/markdown](./docs/markdown)文件夹中生成md格式的离线文档
- 项目信息[overview](./docs/markdown/overview.md)
- 实体类定义[definitions](./docs/markdown/definitions.md)
- API定义[paths.md](./docs/markdown/paths.md)

## 分支
- v-1.0:大服务平台1.0版本，已经停止维护。
- v-2.0:大服务平台2.0版本
- v-2.5:大服务平台2.5版本
- dev:开发分支
- dev-paper:针对论文实验做出的了一部分的修改，后续会合并到2.0分支
- master:主分支，已经不再使用

## 数据库
- 2.0版本数据库为:[big_service_v2](./big_service_v2.sql)
- 分布式数据库为:[big_service_v2_distributed](./big_service_v2_distributed.sql)
- [db](./db)文件夹下为各个时期的数据库备份文件，带有后缀structure的是不包含数据的结构文件

## 用户需求状态定义
- BEFORE_MATCH_RP(0):创建成功
- BEFORE_MATCH_SP(1):匹配rp成功
- BEFORE_GENERATE_PLAN(2):匹配sp成功
- FINISH(3):结束
- TEMP_SAVE(4):临时保存