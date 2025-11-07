package com.hit.bsp.ios.controller;

import com.alibaba.fastjson.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.RequestEntity;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;


@RestController
@CrossOrigin(origins = "*", allowedHeaders = "*", methods = {RequestMethod.GET, RequestMethod.POST})
public class SolutionController {

    @Value("${module.service.excute.addr}")
    private String serviceExcuteAddr;

    @Autowired
    private RestTemplate restTemplate;

    @ResponseBody
    @RequestMapping(value = "/solution/exServiceStart", method = RequestMethod.POST)
    public String exServiceStart(@RequestBody JSONObject jsonObject){
        ResponseEntity<String> responseEntity = restTemplate.postForEntity(serviceExcuteAddr + "/solution/exServiceStart", jsonObject, String.class);
        return responseEntity.getBody();
    }

    @ResponseBody
    @RequestMapping(value = "/solution/exServiceFinish", method = RequestMethod.POST)
    public String exServiceFinish(@RequestBody JSONObject jsonObject){
        ResponseEntity<String> requestEntity = restTemplate.postForEntity(serviceExcuteAddr + "/solution/exServiceFinish", jsonObject, String.class);
        return requestEntity.getBody();
    }


}
