## 本地
1. 修改成自己的数据库
  flowable-explorer/WEB-INF/classes/db.properties  
   <property name="databaseSchemaUpdate" value="false" /> 修改成false  如果是true会自动生成表
2. build artifact 生成war文件
   mvn package

3. 放到tomcat的webapps下面运行  

   用户名tomcat 密码123456


**它和activiti的数据库是一样的**
