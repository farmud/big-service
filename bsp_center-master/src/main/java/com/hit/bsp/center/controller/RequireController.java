package com.hit.bsp.center.controller;

import com.alibaba.fastjson.JSONObject;
import com.hit.bsp.center.configuration.RabbitConfig;
import com.hit.bsp.center.component.RabbitMQProducer;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;

@RestController
@CrossOrigin(origins = "*", allowedHeaders = "*", methods = {RequestMethod.GET, RequestMethod.POST})
public class RequireController {

    @Autowired
    RabbitMQProducer rabbitMQProducer;

    @Value("${module.require.addr}")
    String requireAddr;

    @Autowired
    RestTemplate restTemplate;

    @ResponseBody
    @RequestMapping(value = "/require/match", method = RequestMethod.POST)
    public String requireMatch(@RequestBody JSONObject jsonObject){
        rabbitMQProducer.sendServiceInfo(jsonObject.toJSONString(), RabbitConfig.ROUTEKEY_MATCH);
        return "success";
    }

    @ResponseBody
    @RequestMapping(value = "/upload/requires", method = RequestMethod.POST)
    public String uploadRequires(@RequestBody JSONObject[] requires){
        String url = requireAddr + "/api/back-up-requires";
        ResponseEntity<String> responseEntity = restTemplate.postForEntity(url, requires, String.class);
        return responseEntity.getBody();
    }
}
