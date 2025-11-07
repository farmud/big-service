//package com.hit.bsp.ios.configuration;
//
//import org.apache.zookeeper.WatchedEvent;
//import org.apache.zookeeper.Watcher;
//import org.apache.zookeeper.ZooKeeper;
//import org.springframework.beans.factory.annotation.Value;
//import org.springframework.boot.autoconfigure.condition.ConditionalOnBean;
//import org.springframework.context.annotation.Bean;
//import org.springframework.context.annotation.Configuration;
//
//import java.io.IOException;
//import java.util.List;
//
//@Configuration
//public class ZookeeperConfig {
//    /**
//     * @value 在创建对象后通过set注入
//     */
//    @Value("${zookeeper_addr}")
//    private String connectString;
//
//    @Value("${zookeeper_timeout}")
//    private int sessionTimeout;
//
//    @Value("${zookeeper_root}")
//    private String rootPath;
//
//
//    /**
//     *
//     * @param connectString zookeeper连接地址，多个地址用“，”隔开
//     * @param sessionTimeout 超时时间，单位ms
//     *
//     * 将配置文件内容注入到参数才能在构造函数中用
//     *
//     * 当有多个构造函数，使用默认构造函数，没有默认构造函数报错
//     */
//    @Bean
//    public ZooKeeper zooKeeper(@Value("${zookeeper_addr}") String connectString,
//                           @Value("${zookeeper_timeout}") int sessionTimeout) throws InterruptedException {
//
//        try {
//            System.out.println(connectString);
//            ZooKeeper zkClient = new ZooKeeper(
//                    connectString,
//                    sessionTimeout,
//                    // 监听器，可以根据发生事件类型做反应
//                    new Watcher() {
//                        public void process(WatchedEvent watchedEvent) {
//                            System.out.println("Zookeeper 连接初始化");
//                        }
//                    }
//            );
//            return zkClient;
//        } catch (IOException e) {
//            e.printStackTrace();
//        }
//        return null;
//    }
//}
