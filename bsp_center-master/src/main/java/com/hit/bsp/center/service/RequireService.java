package com.hit.bsp.center.service;

import com.alibaba.fastjson.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

@Service
public class RequireService {

    @Autowired
    private RestTemplate restTemplate;

    @Value("${module.require.addr}")
    public String requireModuleAddr;


    public ResponseEntity<String> matchRequire(JSONObject jsonObject){
        ResponseEntity<String> res = restTemplate.postForEntity(requireModuleAddr + "/api/matching", jsonObject, String.class);
        System.out.println(res.getBody());
        return res;
    }
}
