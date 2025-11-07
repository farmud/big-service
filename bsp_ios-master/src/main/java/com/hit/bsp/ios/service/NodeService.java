//package com.hit.bsp.ios.service;
//
//import com.hit.bsp.dao.NodeInfo;
//import org.apache.zookeeper.*;
//import org.apache.zookeeper.data.ACL;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.beans.factory.annotation.Value;
//import org.springframework.stereotype.Service;
//
//import java.io.*;
//import java.util.ArrayList;
//import java.util.HashMap;
//import java.util.List;
//import java.util.Map;
//
//@Service
//public class NodeService {
//
//    private String rootPath;
//
//    private ZooKeeper zkClient;
//
//    private static int count = 0;
//
//    @Value("${ios.id}")
//    private String iosId;
//
//    @Value("${ios.ip}")
//    private String iosIp;
//
//    public NodeService(@Autowired ZooKeeper zkClient,
//                       @Value("${zookeeper_root}") String rootPath){
//        System.out.println("NodeService 初始化");
//        this.zkClient = zkClient;
//        this.rootPath = rootPath;
//        this.processChildrenList(this.watchRootChildren());
//    }
//
//    /**
//     * 监听 /ios 路径下子节点变化情况
//     * @return
//     */
//    public List<String> watchRootChildren(){
//        List<String> data = null;
//        try {
//            // 获取对应路径下数据并继续监听
//            data = zkClient.getChildren(rootPath, new Watcher() {
//                @Override
//                public void process(WatchedEvent watchedEvent) {
//                    System.out.println("成员方法中监听--" + "第" + NodeService.count++ + "次");
//                    System.out.println(watchedEvent);
//                    processChildrenList(watchRootChildren());
//                }
//            });
//        } catch (KeeperException e) {
//            e.printStackTrace();
//        } catch (InterruptedException e) {
//            e.printStackTrace();
//        }
//        return data;
//    }
//
//    /**
//     * 处理数据
//     * @param data
//     */
//    public void processChildrenList(List<String> data){
//        System.out.println("-----------start processing data------------");
////        for(String d : data){
////            System.out.println(d);
////        }
//        System.out.println("-----------finish processing data------------");
//    }
//
//    public void createNode(NodeInfo nodeInfo){
//        try {
//            String path = rootPath + "/" + nodeInfo.getId();
//            System.out.println(nodeInfo);
//            // 认证本节点身份
//            String userStr = nodeInfo.getId() + ":" + nodeInfo.getId();
//            zkClient.addAuthInfo("digest", userStr.getBytes());
//            // 生成任意节点可读权限
//            ACL ANYONE_READ = new ACL(1, ZooDefs.Ids.ANYONE_ID_UNSAFE);
//            // 组合权限，创建者拥有全部权限，其他任意节点仅可读
//            ArrayList<ACL> myAuth = ZooDefs.Ids.CREATOR_ALL_ACL;
//            myAuth.add(ANYONE_READ);
//            // 创建IoS节点在zookeeper上的ZNode节点
//            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
//            ObjectOutputStream objectOutputStream = new ObjectOutputStream(byteArrayOutputStream);
//            objectOutputStream.writeObject(nodeInfo);
//            zkClient.create(path, byteArrayOutputStream.toByteArray(), myAuth, CreateMode.EPHEMERAL);
//        } catch (KeeperException e) {
//            e.printStackTrace();
//        } catch (InterruptedException e) {
//            e.printStackTrace();
//        } catch (IOException e) {
//            e.printStackTrace();
//        }
//    }
//
//    public void autoRegistry(){
//        NodeInfo nodeInfo = new NodeInfo();
//        nodeInfo.setIp(iosIp);
//        nodeInfo.setId(iosId);
//        createNode(nodeInfo);
//    }
//
//    public NodeInfo getNodeData(String nodeId) {
//        try {
//            byte[] nodeBytes = zkClient.getData(rootPath + "/" + nodeId, null, null);
//            ByteArrayInputStream byteArrayOutputStream = new ByteArrayInputStream(nodeBytes);
//            ObjectInputStream objectInputStream = new ObjectInputStream(byteArrayOutputStream);
//            NodeInfo nodeInfo = (NodeInfo) objectInputStream.readObject();
//            System.out.println(nodeInfo);
//            return nodeInfo;
//        } catch (KeeperException e) {
//            System.out.println(e.getMessage());
//        } catch (InterruptedException e){
//            e.printStackTrace();
//            System.out.println("发生异常----" + e.getMessage());
//        } catch (IOException e) {
//            e.printStackTrace();
//        } catch (ClassNotFoundException e) {
//            e.printStackTrace();
//        }
//        return null;
//    }
//
//    public ArrayList<Map<String, String>> getAllNodeInfos() {
//        ArrayList<Map<String, String>> ret = new ArrayList<>();
//        try {
//            List<String> children = zkClient.getChildren(rootPath, false);
//            for(String child : children){
//                NodeInfo curNodeInfo = getNodeData(child);
//                Map<String, String> tmp = new HashMap<>();
//                String curNodeId = curNodeInfo.getId();
//                tmp.put("id", curNodeId);
//                tmp.put("ip", curNodeInfo.getIp());
//                ret.add(tmp);
//            }
//        } catch (KeeperException e) {
//            e.printStackTrace();
//        } catch (InterruptedException e) {
//            e.printStackTrace();
//        }
//        return ret;
//    }
//}
