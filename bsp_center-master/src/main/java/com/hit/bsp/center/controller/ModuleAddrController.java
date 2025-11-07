package com.hit.bsp.center.controller;

import com.alibaba.fastjson.JSONObject;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
@CrossOrigin(origins = "*", allowedHeaders = "*", methods = {RequestMethod.GET, RequestMethod.POST})
public class ModuleAddrController {

    @Value("${module.require.addr}")
    private String rpAddr;

//    @Value("${module.sp.addr}")
    private String spAddr;

//    @Value("${module.sp_algorithm.addr}")
    private String spAlgorithmAddr;

//    @Value("${module.activiti.addr}")
    private String activitiAddr;

//    @Value("${module.flowable.addr}")
    private String flowableAddr;


//    @Value("${module.service.excute.addr}")
    private String serviceAddr;



    @ResponseBody
    @RequestMapping(value = "/module/rpAddr", method = RequestMethod.GET)
    public String getRequireModuleAddr(){
        return rpAddr;
    }

    @ResponseBody
    @RequestMapping(value = "/module/addrs", method = RequestMethod.GET)
    public JSONObject getSpModuleAddrs() {
        JSONObject jsonObject = new JSONObject();
        jsonObject.put("rpAddr", rpAddr);
        jsonObject.put("spAddr", spAddr);
        jsonObject.put("spAlgorithmAddr", spAlgorithmAddr);
        jsonObject.put("activitiAddr", activitiAddr);
        jsonObject.put("flowableAddr", flowableAddr);
        jsonObject.put("serviceAddr", serviceAddr);
        return jsonObject;
    }



}
