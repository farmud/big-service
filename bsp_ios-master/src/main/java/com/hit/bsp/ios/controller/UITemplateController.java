package com.hit.bsp.ios.controller;


import com.alibaba.fastjson.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;

@RestController
@CrossOrigin(origins = "*", allowedHeaders = "*", methods = {RequestMethod.GET, RequestMethod.POST})
public class UITemplateController {

    @Value("${module.service.excute.addr}")
    private String serviceExcuteAddr;

    @Autowired
    private RestTemplate restTemplate;

    @ResponseBody
    @RequestMapping(value = "/getUITemplate/view", method = RequestMethod.GET)
    public String getUIViewTemplate(@RequestParam(value = "serviceId") Long serviceId){
        ResponseEntity<String> template = restTemplate.getForEntity(serviceExcuteAddr + "/getUITemplate/view?serviceId={serviceId}", String.class, serviceId);
        return template.getBody();
    }

    @ResponseBody
    @RequestMapping(value = "/getUITemplate/after", method = RequestMethod.GET)
    public String getUIAfterTemplate(@RequestParam(value = "serviceId") Long serviceId){
        ResponseEntity<String> template = restTemplate.getForEntity(serviceExcuteAddr + "/getUITemplate/after?serviceId={serviceId}", String.class, serviceId);
        return template.getBody();
    }

}
