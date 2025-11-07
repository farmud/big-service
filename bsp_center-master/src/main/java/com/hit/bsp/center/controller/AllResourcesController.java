package com.hit.bsp.center.controller;

import com.alibaba.fastjson.JSONObject;
import com.hit.bsp.center.mapper.NodeInfoMapper;
import com.hit.bsp.center.service.NodeService;
import com.hit.bsp.dao.NodeInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;

import javax.annotation.Resource;
import java.util.*;

@RestController
@CrossOrigin(origins = "*", allowedHeaders = "*", methods = {RequestMethod.GET, RequestMethod.POST})
@RequestMapping("/all")
public class AllResourcesController {

    @Autowired
    public NodeService nodeService;

    @Autowired
    public RestTemplate restTemplate;

    @Resource
    public NodeInfoMapper nodeInfoMapper;

    /**
     * 获取所有节点的quality，用于各个用户前端中查看所有节点中服务的场景
     * 当前此功能实现为获取一个除中心节点之外的节点资源即返回
     * @return
     */
    @RequestMapping(value = "/qualityIndex/list", method = RequestMethod.GET)
    @ResponseBody
    public List<Object> listAllQualityIndex(){
        List<Object> ret = new ArrayList<>();
        List<NodeInfo> list = nodeService.getConnectedNodes();
        for(NodeInfo nodeInfo : list){
            if(!nodeInfo.id.equals("center")){
                JSONObject jsonObject = restTemplate.getForObject("http://" + nodeInfo.ip + "/module/k8saddrs", JSONObject.class);
                System.out.println(jsonObject);
                String url = (String) jsonObject.get("serviceAddr");
                ret = restTemplate.getForObject(url + "/qualityIndex/list", List.class);
                break;
            }
        }
        return ret;
    }

    /**
     * 获取领域树信息，目前是获取除中心节点外的任一节点信息
     * @return
     */
    @RequestMapping(value = "/serviceCategory/listRoots", method = RequestMethod.GET)
    @ResponseBody
    public List<Object> listAllRoots(){
        List<Object> ret = new ArrayList<>();
        List<NodeInfo> list = nodeService.getConnectedNodes();
        for(NodeInfo nodeInfo : list){
            if(!nodeInfo.id.equals("center")){
                JSONObject jsonObject = restTemplate.getForObject("http://" + nodeInfo.ip + "/module/k8saddrs", JSONObject.class);
                System.out.println(jsonObject);
                String url = (String) jsonObject.get("serviceAddr");
                ret = restTemplate.getForObject(url + "/serviceCategory/listRoots", List.class);
                break;
            }
        }
        return ret;
    }

    /**
     * 获取所有节点上的服务
     * 获取所有活跃节点的信息，逐个访问各节点获取服务并汇总
     * @param name
     * @param description
     * @param category
     * @param provider
     * @param page
     * @param limit
     * @return
     */
    @RequestMapping(value = "/service/query", method = RequestMethod.GET)
    @ResponseBody
    public Object queryAllService(@RequestParam(value = "name",defaultValue = "")String name,
                                             @RequestParam(value = "description",defaultValue = "")String description,
                                             @RequestParam(value = "category",defaultValue = "")String category,
                                             @RequestParam(value = "provider",defaultValue = "")String provider,
                                             @RequestParam(value = "page",defaultValue = "0") int page,
                                             @RequestParam(value = "limit",defaultValue = "10")int limit){
        HashMap<String, Object> ret = null;
        ArrayList<LinkedHashMap<String, Object>> services = new ArrayList<>();
        List<NodeInfo> list = nodeService.getConnectedNodes();
        Map<String, Object> params = new HashMap<>();
        params.put("name", name);
        params.put("description", description);
        params.put("category", category);
        params.put("provider", provider);
        params.put("page", page);
        params.put("limit", 1);
        Integer serviceNum = 0;
        for(NodeInfo nodeInfo : list){
            if(!nodeInfo.id.equals("center")){
                JSONObject jsonObject = restTemplate.getForObject("http://" + nodeInfo.ip + "/module/k8saddrs", JSONObject.class);
                System.out.println(jsonObject);
                String url = (String) jsonObject.get("serviceAddr") + "/service/query";
                url = url + "?name={name}&description={description}&category={category}&provider={provider}&page={page}&limit={limit}";
                HashMap<String, Object> tmpRet = restTemplate.getForObject(url, HashMap.class, params);
                serviceNum = serviceNum + (Integer) tmpRet.get("totalElements");
            }
        }
        params.put("limit", limit/2);
        for(NodeInfo nodeInfo : list){
            if(!nodeInfo.id.equals("center")){
                JSONObject jsonObject = restTemplate.getForObject("http://" + nodeInfo.ip + "/module/k8saddrs", JSONObject.class);
                System.out.println(jsonObject);
                String url = (String) jsonObject.get("serviceAddr") + "/service/query";
                url = url + "?name={name}&description={description}&category={category}&provider={provider}&page={page}&limit={limit}";
                HashMap<String, Object> tmpRet = restTemplate.getForObject(url, HashMap.class, params);
                if(ret == null){
                    ret = tmpRet;
                }
                ArrayList<LinkedHashMap<String, Object>> tmpServices = (ArrayList<LinkedHashMap<String, Object>>)tmpRet.get("content");
                for(LinkedHashMap curService : tmpServices){
                    curService.put("nodeID", nodeInfo.id);
                    curService.put("nodeDescription", nodeInfoMapper.getNodeInfo(nodeInfo.id).getDescription());
                    curService.put("serviceAddr", (String) jsonObject.get("serviceAddr"));
                    services.add(curService);
                }
            }
        }
        ret.put("content", services);
        ret.put("totalElements", serviceNum);
        return ret;
    }

    @RequestMapping(value = "/findspbyall", method = RequestMethod.POST)
    @ResponseBody
    public List queryAllSpInfo(@RequestBody HashMap<String, Object> params){
        List<HashMap<String, String>> ret = new ArrayList<>();
        List<NodeInfo> nodeInfoList = nodeService.getConnectedNodes();
        for(NodeInfo nodeInfo : nodeInfoList){
            if(nodeInfo.id.equals("center")){
                continue;
            }
            JSONObject jsonObject = restTemplate.getForObject("http://" + nodeInfo.ip + "/module/k8saddrs", JSONObject.class);
            String url = jsonObject.get("spAddr") + "/findspbyall";
            List<HashMap<String, String>> tmpRet = restTemplate.postForObject(url, params, List.class);
            for(HashMap<String, String> tmpSp : tmpRet){
                tmpSp.put("nodeId", nodeInfo.id);
                tmpSp.put("nodeDescription", nodeInfoMapper.getNodeInfo(nodeInfo.id).getDescription());
                ret.add(tmpSp);
            }
        }
        return ret;
    }

    @RequestMapping(value = "/find_model_extra", method = RequestMethod.GET)
    @ResponseBody
    public byte[] querySpPicture(@RequestParam("id") String id, @RequestParam("nodeId") String nodeId){
        NodeInfo nodeInfo = nodeService.getNodeData(nodeId);
        JSONObject jsonObject = restTemplate.getForObject("http://" + nodeInfo.ip + "/module/k8saddrs", JSONObject.class);
        String url = jsonObject.get("activitiAddr") + "/find_model_extra?id=" + id;
        System.out.println(url);
        byte[] bytes = restTemplate.getForObject(url, byte[].class);
        return bytes;
    }

    @RequestMapping(value = "/api/all-requests", method = RequestMethod.GET)
    @ResponseBody
    public List queryAllRequires(){
        List<HashMap<String, Object>> ret = new ArrayList<>();
        List<NodeInfo> nodeInfoList = nodeService.getConnectedNodes();
        for(NodeInfo nodeInfo : nodeInfoList){
            if(nodeInfo.id.equals("center")){
                continue;
            }
            JSONObject jsonObject = restTemplate.getForObject("http://" + nodeInfo.ip + "/module/k8saddrs", JSONObject.class);
            String url = jsonObject.get("rpAddr") + "/api/all-requests";
            List<HashMap<String, Object>> tmpRet = restTemplate.getForObject(url, List.class);
            for(HashMap<String, Object> tmpRequire : tmpRet){
                tmpRequire.put("nodeId", nodeInfo.id);
                tmpRequire.put("nodeDescription", nodeInfoMapper.getNodeInfo(nodeInfo.id).getDescription());
                tmpRequire.put("serviceAddr", jsonObject.get("serviceAddr"));
            }
            ret.addAll(tmpRet);
        }
        return ret;
    }

    @RequestMapping(value = "/api/get-all-rps", method = RequestMethod.GET)
    @ResponseBody
    public List queryAllRPS(){
        List<HashMap<String, Object>> ret = new ArrayList<>();
        List<NodeInfo> nodeInfoList = nodeService.getConnectedNodes();
        for(NodeInfo nodeInfo : nodeInfoList){
            if(nodeInfo.id.equals("center")){
                continue;
            }
            JSONObject jsonObject = restTemplate.getForObject("http://" + nodeInfo.ip + "/module/k8saddrs", JSONObject.class);
            String url = jsonObject.get("rpAddr") + "/api/get-all-rps";
            List<HashMap<String, Object>> tmpRet = restTemplate.getForObject(url, List.class);
            for(HashMap<String, Object> tmpRequire : tmpRet){
                tmpRequire.put("nodeId", nodeInfo.id);
                NodeInfo ttt = nodeInfoMapper.getNodeInfo(nodeInfo.id);
                tmpRequire.put("nodeDescription", nodeInfoMapper.getNodeInfo(nodeInfo.id).getDescription());
            }
            ret.addAll(tmpRet);
        }
        return ret;
    }

    /**
     * 前端查询偶对表，需要针对每个节点对该节点上的需求模式以及服务模式进行笛卡尔乘积，再进行过滤
     * 因此为复用前端代码，以支持前端查看全部偶对资源，后端提供所有存活节点对应的地址
     * @return
     */
    @RequestMapping(value = "/rpsp/nodes/addrs", method = RequestMethod.GET)
    @ResponseBody
    public List queryRpSpNodesAddrs(){
        List<JSONObject> ret = new ArrayList<>();
        List<NodeInfo> nodeInfoList = nodeService.getConnectedNodes();
        for(NodeInfo nodeInfo : nodeInfoList){
//            if(nodeInfo.id.equals("center")){
//                continue;
//            }
            JSONObject jsonObject = restTemplate.getForObject("http://" + nodeInfo.ip + "/module/k8saddrs", JSONObject.class);
            jsonObject.put("nodeId", nodeInfo.id);
            jsonObject.put("nodeDescription", nodeInfoMapper.getNodeInfo(nodeInfo.id).getDescription());
            ret.add(jsonObject);
        }
        return ret;
    }

    @RequestMapping(value = "/solution/query", method = RequestMethod.GET)
    @ResponseBody
    public HashMap queryAllSolution(@RequestParam(value = "creator",defaultValue = "") String creator,
                                 @RequestParam(value = "description",defaultValue = "")String description,
                                 @RequestParam(value = "state",defaultValue = "")String state,
                                 @RequestParam(value = "page",defaultValue = "0") int page,
                                 @RequestParam(value = "limit",defaultValue = "10")int limit){
        HashMap<String, Object> ret = new HashMap<>();
        ArrayList<HashMap<String, Object>> solutions = new ArrayList<>();
        List<NodeInfo> nodeInfoList = nodeService.getConnectedNodes();
        Map<String, Object> params = new HashMap<>();
        params.put("creator", creator);
        params.put("description", description);
        params.put("state", state);
        params.put("page", page);
        params.put("limit", limit);
        for(NodeInfo nodeInfo : nodeInfoList){
            if(nodeInfo.id.equals("center")){
                continue;
            }
            JSONObject jsonObject = restTemplate.getForObject("http://" + nodeInfo.ip + "/module/k8saddrs", JSONObject.class);
            String url = jsonObject.get("serviceAddr") + "/solution/query";

            HashMap<String, Object> tmpRet = restTemplate.getForObject(url, HashMap.class, params);
            if(ret == null){
                ret = tmpRet;
            }
            ArrayList<LinkedHashMap<String, Object>> tmpSolutions = (ArrayList<LinkedHashMap<String, Object>>)tmpRet.get("content");
            for(HashMap<String, Object> curSolution : tmpSolutions){
                curSolution.put("nodeId", nodeInfo.id);
                curSolution.put("nodeDescription", nodeInfoMapper.getNodeInfo(nodeInfo.id).getDescription());
            }
            solutions.addAll(tmpSolutions);
        }
        ret.put("content", solutions);
        ret.put("totalElements", solutions.size());
        return ret;
    }

    @RequestMapping(value = "/node/addrs", method = RequestMethod.GET)
    @ResponseBody
    public List queryAllNodeAddrs(){
        List<JSONObject> ret = new ArrayList<>();
        List<NodeInfo> nodeInfoList = nodeService.getConnectedNodes();
        for(NodeInfo nodeInfo : nodeInfoList){
            if(nodeInfo.id.equals("center")){
                continue;
            }
            JSONObject jsonObject = restTemplate.getForObject("http://" + nodeInfo.ip + "/module/k8saddrs", JSONObject.class);
            jsonObject.put("nodeId", nodeInfo.id);
            jsonObject.put("nodeDescription", nodeInfoMapper.getNodeInfo(nodeInfo.id).getDescription());
            ret.add(jsonObject);
        }
        return ret;
    }

}
