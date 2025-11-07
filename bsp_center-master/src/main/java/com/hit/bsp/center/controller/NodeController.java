package com.hit.bsp.center.controller;

import com.hit.bsp.dao.NodeInfo;
import com.hit.bsp.center.service.NodeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.util.DigestUtils;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@CrossOrigin(origins = "*", allowedHeaders = "*", methods = {RequestMethod.GET, RequestMethod.POST})
public class NodeController {

    @Autowired
    public NodeService nodeService;

    /**
     * 根据 IOS 节点的信息，生成对应的IOS id
     * @param nodeInfo
     * @return
     */
    @ResponseBody
    @RequestMapping(value = "/node/add", method = RequestMethod.POST)
    public String nodeAdd(@RequestBody NodeInfo nodeInfo){
        System.out.println(nodeInfo);
        if("success".equals(nodeService.addNode(nodeInfo))){
            return nodeInfo.id;
        }
        return "分配节点ID失败";
    }

    @ResponseBody
    @RequestMapping(value = "/node/info", method = RequestMethod.GET)
    public ArrayList nodeInfo(){
        ArrayList<Map<String, String>> ret = nodeService.getAllNodeInfos();
        return ret;
    }

    @RequestMapping(value = "/node/delete", method = RequestMethod.POST)
    public String nodeDelete(@RequestBody NodeInfo nodeInfo){
        return nodeService.deleteNode(nodeInfo);
    }

    @RequestMapping(value = "/node/update", method = RequestMethod.POST)
    public String nodeUpdate(@RequestBody NodeInfo nodeInfo){
        return nodeService.updateNode(nodeInfo);
    }

    @RequestMapping(value = "/node/data", method = RequestMethod.GET)
    public String nodeData(@RequestParam(name = "nodeId") String nodeId){
        return nodeService.getNodeData(nodeId).toString();
    }

    // 目前没用
//    @RequestMapping(value = "/node/registry", method = RequestMethod.POST)
//    public String nodeRegistry(@RequestBody NodeInfo nodeInfo){
//        nodeService.addNodeACL(nodeInfo);
//        return "success";
//    }

//
//    @ResponseBody
//    @RequestMapping("/p")
//    public String some1(HttpServletRequest request){
//        System.out.println(Integer.parseInt(request.getParameter("id")));
//        rabbitMQProducer.sendMsg(neew Date().toString(),Integer.parseInt(request.getParameter("id")));
//        return "Hello,Wolrd";
//    }
//


}
