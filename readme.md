# 大服务平台部署

服务器上docker部署，把代码中的172.16.17.72换成自己使用的服务器即可。

数据在mysql-data文件夹下

1. 部署mysql

   docker pull mysql:8

   docker run --name mysql8 --privileged=true -p 3306:3306 -v /home/data/mysql/datadir:/var/lib/mysql -v /home/data/mysql/conf.d:/etc/mysql/conf.d -e  MYSQL_ROOT_PASSWORD=123456 -d  mysql:8 --lower_case_table_names=1

   之后配置使能远程连接：

   https://cloud.tencent.com/developer/article/2193764?areaId=106001

   导入数据

2. dockerfile部署requirement组件 ，端口号使用的是8083

2. dockerfile部署activiti组件 ，端口号使用的是8089

2. 打包flowable，放到服务器上tomcat的webapps下，端口号使用的是8080

   用的tomcat8  172.16.17.72:8080

   https://blog.csdn.net/Wwt819635881/article/details/112531094

   If 8080被占用

   https://blog.csdn.net/Jay_1989/article/details/52870760

   403

   https://blog.csdn.net/vtopqx/article/details/81051418

   war包放在tomcat下的webapps下面

   前端文件中有几个地址需要改

    ![img](blob:https://rx5rhi17z8o.feishu.cn/5897ce28-992a-471a-bddf-d3dc94114f91)

   bug看log就行 

5. 部署redis、rabbitmq

   172.16.17.72:6379

   172.16.17.72:5672

5. dockerfile部署sp组件 ，端口号使用的是8088

5. dockerfile部署service-manage组件 ，端口号使用的是8090

5. dockerfile部署bsp-ios组件，端口号使用的是9095

5. dockerfile部署Springboot link admin组件，端口号使用的是8091

5. 部署sp算法组件，端口号使用的是8000

5. 部署前端vue-ios

   sp算法使用的本地127.0.0.1，修改一下

分布式zookeeper部分被注释掉了

没提到的部分没有部署



# todo

线下服务不需要部署

服务注册时选择质量指标但是不能设置值

服务部署（git（原来有被注释了）和docker）

服务质量指标管理  计算类型指什么？

服务连表太多，性能不好

服务模式没设置领域的fulllink

rpsp查询时先搜索所有符合的rp 再搜所有符合的sp，做笛卡尔积。很慢。查询优化__请求改成rpName spName 返回时select from 连表

需求模式检索还没做