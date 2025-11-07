//package com.hit.bsp.ios.controller;
//
////import com.hit.bsp.ios.connectmodule.MysqlConnection;
////import com.hit.bsp.ios.connectmodule.RabbitMQProducer;
//import com.hit.bsp.dao.NodeInfo;
//import com.hit.bsp.ios.service.NodeService;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.beans.factory.annotation.Value;
//import org.springframework.web.bind.annotation.*;
//
//import java.util.*;
//
//@RestController
//@CrossOrigin(origins = "*", allowedHeaders = "*", methods = {RequestMethod.GET, RequestMethod.POST})
//public class NodeController {
//
//    @Autowired
//    public NodeService nodeService;
//;
//    @Value("${ios.id}")
//    private String iosId;
////
////    @Autowired
////    public RabbitMQProducer rabbitMQProducer;
////
////    @Autowired
////    public MysqlConnection mysqlConnection;
//
//    @ResponseBody
//    @RequestMapping(value = "/node/add", method = RequestMethod.POST)
//    public Map<String, String> nodeAdd(@RequestParam Map<String, String> param){
//        System.out.println(param);
////        System.out.println(param.get("ip"));
////        System.out.println(param.get("location"));
////        System.out.println(param.get("description"));
//        Map<String, String> ret = new HashMap<>();
//        ret.put("id", param.get("ip") + "@" + param.get("location") + "@" + param.get("description"));
//        return ret;
//    }
//
//    @ResponseBody
//    @RequestMapping(value = "/node/info", method = RequestMethod.GET)
//    public ArrayList<Map<String, String>> nodeInfo(){
//        ArrayList<Map<String, String>> ret = nodeService.getAllNodeInfos();
//        return ret;
//    }
//
//    @RequestMapping(value = "/node/create", method = RequestMethod.POST)
//    public String nodeRegistry(@RequestBody NodeInfo nodeInfo){
//        System.out.println(nodeInfo);
//        nodeService.createNode(nodeInfo);
//        return "success";
//    }
//
//    @ResponseBody
//    @RequestMapping(value = "/node/data", method = RequestMethod.GET)
//    public NodeInfo nodeData(@RequestParam(name = "nodeId") String nodeId){
//        return nodeService.getNodeData(nodeId);
//    }
//
//    @ResponseBody
//    @RequestMapping(value = "/node/iosid", method = RequestMethod.GET)
//    public String getIosId(){
//        return iosId;
//    }
//
//}
