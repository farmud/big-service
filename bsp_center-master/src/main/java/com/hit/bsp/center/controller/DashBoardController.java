package com.hit.bsp.center.controller;

import com.alibaba.fastjson.JSONObject;
import com.hit.bsp.center.mapper.NodeInfoMapper;
import com.hit.bsp.center.service.NodeService;
import com.hit.bsp.dao.NodeInfo;
import javafx.beans.property.ReadOnlyIntegerWrapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;

import javax.annotation.Resource;
import java.util.*;

@RestController
@CrossOrigin(origins = "*", allowedHeaders = "*", methods = {RequestMethod.GET, RequestMethod.POST})
@RequestMapping("/dashboard")
public class DashBoardController {

    @Autowired
    public NodeService nodeService;

    @Autowired
    public RestTemplate restTemplate;

    @Resource
    public NodeInfoMapper nodeInfoMapper;

    @Autowired
    public AllResourcesController allResourcesController;

    /**
     * 获取所有节点上的服务，用于在前端驾驶舱展示 （因为前端做多次请求速度太慢）
     * 对各个节点上服务数进行计数；对各个领域上服务数进行计数
     * @return
     */
    @RequestMapping(value = "/service/classify", method = RequestMethod.GET)
    @ResponseBody
    public Object queryAllService(){
        HashMap<String, Object> ret = new HashMap<>();
        Map<String, Object> params = new HashMap<>();
        params.put("name", "");
        params.put("description", "");
        params.put("provider", "");
        params.put("page", 0);
        params.put("limit", 1);
        // 获得节点
        List<NodeInfo> list = nodeService.getConnectedNodes();
        // 获得领域
        List<Object> categories = allResourcesController.listAllRoots();

        // 两个计数器，一个用来记录节点上的服务数量，一个用来记录领域内的服务数量
        HashMap<String, Integer> serviceNumOfNode = new HashMap<>();
        HashMap<String, Integer> serviceNumOfCategory = new HashMap<>();
        // 一个记录节点ID和节点Name的记录表
        HashMap<String, String> recordIDAndName = new HashMap<>();

        for(Object category : categories){
            String tmpCategoryName = ((HashMap<String, String>) category).get("catelogyName");
            params.put("category", tmpCategoryName);
            int tmpServiceNumOfCategory = 0;
            for(NodeInfo nodeInfo : list){
                if(!nodeInfo.id.equals("center")){
                    JSONObject jsonObject = restTemplate.getForObject("http://" + nodeInfo.ip + "/module/k8saddrs", JSONObject.class);
                    System.out.println(jsonObject);
                    String url = jsonObject.get("serviceAddr") + "/service/query";
                    url = url + "?name={name}&description={description}&category={category}&provider={provider}&page={page}&limit={limit}";
                    HashMap<String, Object> tmpRet = restTemplate.getForObject(url, HashMap.class, params);
                    Integer tmpSize = (Integer) tmpRet.get("totalElements");
//                    ArrayList<LinkedHashMap<String, Object>> tmpServices = (ArrayList<LinkedHashMap<String, Object>>)tmpRet.get("content");
                    serviceNumOfNode.put(nodeInfo.id, serviceNumOfNode.getOrDefault(nodeInfo.id, 0) + tmpSize);
                    if(nodeInfo.id.equals("789804397060e46a65b5f71d7f029566")){
                        tmpServiceNumOfCategory = tmpServiceNumOfCategory + tmpSize;
                    }
                    tmpServiceNumOfCategory = tmpServiceNumOfCategory + tmpSize;
                }
            }
            serviceNumOfCategory.put(tmpCategoryName, tmpServiceNumOfCategory);
        }
        for (NodeInfo nodeInfo : list){
            recordIDAndName.put(nodeInfo.id, nodeInfoMapper.getNodeInfo(nodeInfo.id).getDescription());
        }
        ret.put("nodes", serviceNumOfNode);
        ret.put("categories", serviceNumOfCategory);
        ret.put("record", recordIDAndName);
        return ret;
    }
}
