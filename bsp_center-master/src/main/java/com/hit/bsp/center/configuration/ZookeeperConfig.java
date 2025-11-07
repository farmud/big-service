package com.hit.bsp.center.configuration;

import org.apache.zookeeper.*;
import org.apache.zookeeper.data.ACL;
import org.apache.zookeeper.data.Id;
import org.apache.zookeeper.data.Stat;
import org.apache.zookeeper.server.auth.DigestAuthenticationProvider;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.io.IOException;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;

@Configuration
public class ZookeeperConfig {

    /**
     * @value 在创建对象后通过set注入
     */
    @Value("${zookeeper.addr}")
    private String connectString;

    @Value("${zookeeper.timeout}")
    private int sessionTimeout;

    @Value("${zookeeper.rootpath}")
    private String rootPath;

    @Value("${zookeeper.user}")
    private String userName;

    @Value("${zookeeper.password}")
    private String password;

    private ACL ANYONE_READ;
    private ACL ADMIN_ALL_AUTH;
    private Id ADMIN;

    @Bean
    public ZooKeeper zooKeeper() throws InterruptedException, IOException {
        try {
            System.out.println(connectString);
            ZooKeeper zkClient = new ZooKeeper(
                    connectString,
                    sessionTimeout,
                    // 监听器，可以根据发生事件类型做反应
                    new Watcher() {
                        public void process(WatchedEvent watchedEvent) {
                            System.out.println("Zookeeper连接 初始化");
                        }
                    }
            );
            // 指定用户名和密码字串
            String adminStr = userName + ":" + password;
            // 给当前连接授权
            zkClient.addAuthInfo("digest", adminStr.getBytes());
            // 生成对应的授权对象字符串
            String authStr = DigestAuthenticationProvider.generateDigest(adminStr);
            // 使用授权对象字符串生成ID对象
            this.ADMIN = new Id("digest", authStr);
            // 指定管理员有任意权限
            this.ADMIN_ALL_AUTH = new ACL(31, ADMIN);
            // 指定任何连接的人有可以读的权限
            this.ANYONE_READ = new ACL(1, ZooDefs.Ids.ANYONE_ID_UNSAFE);
            Stat result = zkClient.exists(rootPath, false);
            if(result == null){
                ArrayList<ACL> myAuth = new ArrayList();
                myAuth.add(ANYONE_READ);
                myAuth.add(ADMIN_ALL_AUTH);
                zkClient.create(rootPath, null, myAuth, CreateMode.PERSISTENT);
            }
//            zkClient.getChildren(rootPath, new Watcher() {
//                @Override
//                public void process(WatchedEvent watchedEvent) {
//                    System.out.println("构造方法中");
//                    System.out.println(watchedEvent);
//                    processData(getDataAndWatch());
//                }
//            });
            return zkClient;
        } catch (KeeperException | NoSuchAlgorithmException | InterruptedException e) {
            e.printStackTrace();
        }
        return null;
    }
}
