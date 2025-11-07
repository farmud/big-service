package com.hit.bsp.center.service;
import com.hit.bsp.dao.NodeInfo;
import com.hit.bsp.center.mapper.NodeInfoMapper;
import org.apache.zookeeper.*;
import org.apache.zookeeper.data.ACL;
import org.apache.zookeeper.data.Id;
import org.apache.zookeeper.data.Stat;
import org.apache.zookeeper.server.auth.DigestAuthenticationProvider;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.DependsOn;
import org.springframework.stereotype.Service;
import org.springframework.util.DigestUtils;

import javax.annotation.Resource;
import java.io.*;
import java.security.NoSuchAlgorithmException;
import java.util.*;

@DependsOn({"zooKeeper"})
@Service
public class NodeService {

    public static final String CONNECTED = "CONNECTED";
    public static final String DISCONNECTED = "DISCONNECTED";

    private String rootPath;

    private ZooKeeper zkClient;

    @Value("${ios.id}")
    private String iosId;

    @Value("${ios.ip}")
    private String iosIp;

    @Value("${zookeeper.user}")
    private String userName;

    @Value("${zookeeper.password}")
    private String password;

    @Resource
    private NodeInfoMapper nodeInfoMapper;

    private static int count = 0;

    public NodeService(@Autowired ZooKeeper zkClient,
                       @Value("${zookeeper.rootpath}") String rootPath){
        System.out.println("NodeService 初始化");
        this.zkClient = zkClient;
        this.rootPath = rootPath;
        this.processData(this.watchRootChildren());
    }

    /**
     * 监听 /ios 路径下子节点变化情况
     * @return
     */
    public List<String> watchRootChildren(){
        List<String> data = null;
        try {
            // 获取对应路径下数据并继续监听
            data = zkClient.getChildren(rootPath, new Watcher() {
                @Override
                public void process(WatchedEvent watchedEvent) {
                    System.out.println("成员方法中监听--" + "第" + NodeService.count++ + "次");
                    System.out.println(watchedEvent);
                    processData(watchRootChildren());
                }
            });
        } catch (KeeperException e) {
            e.printStackTrace();
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        return data;
    }

    /**
     * 处理数据
     * @param data
     */
    public void processData(List<String> data){
        System.out.println("-----------start processing data------------");
        for(String d : data){
            System.out.println(d);
        }
        System.out.println("-----------finish processing data------------");
    }

    /**
     * 通过查询数据库获取所有已经注册的节点信息，通过zookeeper判断每个节点的连接状态
     * @return
     */
    public ArrayList<Map<String, String>> getAllNodeInfos() {
        List<NodeInfo> nodeInfos = nodeInfoMapper.getAllNodeInfo();
        ArrayList<Map<String, String>> ret = new ArrayList<>();
        for(NodeInfo curNodeInfo : nodeInfos){
            Map<String, String> tmp = new HashMap<>();
            String curNodeId = curNodeInfo.getId();
            tmp.put("id", curNodeId);
            tmp.put("ip", curNodeInfo.getIp());
            tmp.put("location", curNodeInfo.getLocation());
            tmp.put("description", curNodeInfo.getDescription());
            try {
                Stat stat = zkClient.exists(rootPath + "/" + curNodeId, false);
                if (stat != null){
                    tmp.put("status", CONNECTED);
                }else{
                    tmp.put("status", DISCONNECTED);
                }
            } catch (KeeperException e) {
                e.printStackTrace();
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
            ret.add(tmp);
        }
        return ret;
    }

    public ArrayList<NodeInfo> getConnectedNodes(){
        ArrayList<NodeInfo> ret = new ArrayList<>();
        try {
            List<String> children = zkClient.getChildren(rootPath, false);
            for (String child : children){
                NodeInfo curNodeInfo = getNodeData(child);
                ret.add(curNodeInfo);
            }
        } catch (KeeperException e) {
            e.printStackTrace();
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        return ret;
    }

    /**
     * 注册新加入的节点，有两部分工作，一是将节点信息写入数据库，二是增加节点权限
     * @param nodeInfo
     */
    public String addNode(NodeInfo nodeInfo){
        try {
            String seed = nodeInfo.getIp() + "@" + nodeInfo.getLocation() + "@" + nodeInfo.getDescription();
            String id = DigestUtils.md5DigestAsHex(seed.getBytes());
            nodeInfo.setId(id);
            int ret = nodeInfoMapper.addNodeInfo(nodeInfo);
            if(ret == 0)
                throw new Exception("数据库添加错误");
            addNodeACL(nodeInfo);
        } catch (Exception e){
            e.printStackTrace();
            return "error";
        }
        return "success";
    }

    /**
     * 删除节点，同样分为两部分工作，一是将节点权限删除，二是将数据库内对应的数据删除
     * @param nodeInfo
     */
    public String deleteNode(NodeInfo nodeInfo){
        try {
            deleteNodeACL(nodeInfo);
            int ret = nodeInfoMapper.deleteNodeInfo(nodeInfo.getId());
            if(ret == 0)
                throw new Exception("数据库删除错误");
        }catch (Exception e){
            e.printStackTrace();
            return "error";
        }
        return "success";
    }

    /**
     * 根据nodeId，修改对应的nodeInfo信息
     * @param nodeInfo
     * @return
     */
    public String updateNode(NodeInfo nodeInfo){
        System.out.println(nodeInfo);
        try {
            int ret = nodeInfoMapper.updateNodeInfo(nodeInfo);
            if(ret == 0)
                throw new Exception("数据库添加错误");
        } catch (Exception e){
            return "error";
        }
        return "success";
    }

    /**
     * 赋予IoS节点可以在 /ios 路径下创建子节点、读写数据的权限
     * @param nodeInfo
     */
    public void addNodeACL(NodeInfo nodeInfo) throws KeeperException, InterruptedException, NoSuchAlgorithmException {
        String nodeID = nodeInfo.getId();
        System.out.println("addNodeACL: " + nodeInfo);

        // 获取 /ios 路径在当前的所有权限
        Stat s = new Stat();
        List<ACL> myAuth = zkClient.getACL(rootPath, s);

        //增加新节点的权限
        String newUserStr = nodeID + ":" + nodeID;
        String newAuthStr = DigestAuthenticationProvider.generateDigest(newUserStr);
        ACL newACL = new ACL(7, new Id("digest", newAuthStr));
        myAuth.add(newACL);
        System.out.println(myAuth);
        System.out.println(s.getAversion());

        // 给 /ios 路径设置新的权限
        zkClient.setACL(rootPath, myAuth, s.getAversion());

    }


    /**
     * 删除IoS节点可以在 /ios 路径下创建子节点、读写数据的权限
     * @param nodeInfo
     */
    public void deleteNodeACL(NodeInfo nodeInfo) throws KeeperException, InterruptedException, NoSuchAlgorithmException {
        String nodeID = nodeInfo.getId();
        System.out.println("deleteNodeACL: " + nodeInfo);

        // 应该删除的权限
        String userStr = nodeID + ":" + nodeID;
        String authStr = DigestAuthenticationProvider.generateDigest(userStr);
        ACL authACL = new ACL(7, new Id("digest", authStr));

        // 获取 /ios 路径在当前的所有权限
        Stat s = new Stat();
        List<ACL> myAuth = zkClient.getACL(rootPath, s);

        // 从权限列表中删除权限
        Iterator<ACL> authIterator = myAuth.iterator();
        while(authIterator.hasNext()){
            ACL tmpACL = authIterator.next();
            if(tmpACL.equals(authACL)){
                authIterator.remove();
                break;
            }
        }
        System.out.println(myAuth);

        // 给 /ios 路径设置新的权限
        zkClient.setACL(rootPath, myAuth, s.getAversion());

    }

    /**
     * 根据nodeId获取相应节点下的数据
     * @param nodeId
     * @return
     */
    public NodeInfo getNodeData(String nodeId) {
        try {
            byte[] nodeBytes = zkClient.getData("/ios/" + nodeId, null, null);
            ByteArrayInputStream byteArrayOutputStream = new ByteArrayInputStream(nodeBytes);
            ObjectInputStream objectInputStream = new ObjectInputStream(byteArrayOutputStream);
            NodeInfo nodeInfo = (NodeInfo) objectInputStream.readObject();
//            System.out.println(nodeInfo);
            return nodeInfo;
        } catch (KeeperException e) {
//            e.printStackTrace();
            System.out.println(e.getMessage());
        } catch (InterruptedException e){
            e.printStackTrace();
            System.out.println("发生异常----" + e.getMessage());
        } catch (IOException e) {
            e.printStackTrace();
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        return null;
    }

    /**
     * 应用启动自动将中心机器信息注册在zookeeper上
     */
    public void autoRegistry(){
        NodeInfo nodeInfo = new NodeInfo();
        nodeInfo.setIp(iosIp);
        nodeInfo.setId(iosId);
        createNode(nodeInfo);
    }

    /**
     * 以相应的nodeInfo注册一个临时节点
     * @param nodeInfo
     */
    public void createNode(NodeInfo nodeInfo){
        try {
            String path = rootPath + "/" + nodeInfo.getId();
            System.out.println(nodeInfo);
            // 认证本节点身份
            String userStr = userName + ":" + password;
            zkClient.addAuthInfo("digest", userStr.getBytes());
            // 生成任意节点可读权限
            ACL ANYONE_READ = new ACL(1, ZooDefs.Ids.ANYONE_ID_UNSAFE);
            // 组合权限，创建者拥有全部权限，其他任意节点仅可读
            ArrayList<ACL> myAuth = ZooDefs.Ids.CREATOR_ALL_ACL;
            myAuth.add(ANYONE_READ);
            // 创建IoS节点在zookeeper上的ZNode节点
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            ObjectOutputStream objectOutputStream = new ObjectOutputStream(byteArrayOutputStream);
            objectOutputStream.writeObject(nodeInfo);
            zkClient.create(path, byteArrayOutputStream.toByteArray(), myAuth, CreateMode.EPHEMERAL);
        } catch (KeeperException e) {
            e.printStackTrace();
        } catch (InterruptedException e) {
            e.printStackTrace();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

}
