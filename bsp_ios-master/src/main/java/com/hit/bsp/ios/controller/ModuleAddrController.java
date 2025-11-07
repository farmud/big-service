package com.hit.bsp.ios.controller;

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

    @Value("${module.sp.addr}")
    private String spAddr;

    @Value("${module.sp_algorithm.addr}")
    private String spAlgorithmAddr;

    @Value("${module.activiti.addr}")
    private String activitiAddr;

    @Value("${module.flowable.addr}")
    private String flowableAddr;

    @Value("${module.service.excute.addr}")
    private String serviceAddr;



    @Value("${module.require.k8saddr}")
    private String rpK8sAddr;

    @Value("${module.sp.k8saddr}")
    private String spK8sAddr;

    @Value("${module.sp_algorithm.k8saddr}")
    private String spAlgorithmK8sAddr;

    @Value("${module.activiti.k8saddr}")
    private String activitiK8sAddr;

    @Value("${module.flowable.k8saddr}")
    private String flowableK8sAddr;

    @Value("${module.service.excute.k8saddr}")
    private String serviceK8sAddr;


    @ResponseBody
    @RequestMapping(value = "/module/rpAddr", method = RequestMethod.GET)
    public String getRequireModuleAddr(){
        return rpAddr;
    }

    @ResponseBody
    @RequestMapping(value = "/module/addrs", method = RequestMethod.GET)
    public JSONObject getModuleAddrs() {
        JSONObject jsonObject = new JSONObject();
        jsonObject.put("rpAddr", rpAddr);
        jsonObject.put("spAddr", spAddr);
        jsonObject.put("spAlgorithmAddr", spAlgorithmAddr);
        jsonObject.put("activitiAddr", activitiAddr);
        jsonObject.put("flowableAddr", flowableAddr);
        jsonObject.put("serviceAddr", serviceAddr);
        return jsonObject;
    }


    @ResponseBody
    @RequestMapping(value = "/module/k8saddrs", method = RequestMethod.GET)
    public JSONObject getModuleK8sAddrs() {
        JSONObject jsonObject = new JSONObject();
        jsonObject.put("rpAddr", rpK8sAddr);
        jsonObject.put("spAddr", spK8sAddr);
        jsonObject.put("spAlgorithmAddr", spAlgorithmK8sAddr);
        jsonObject.put("activitiAddr", activitiK8sAddr);
        jsonObject.put("flowableAddr", flowableK8sAddr);
        jsonObject.put("serviceAddr", serviceK8sAddr);
        return jsonObject;
    }

}
