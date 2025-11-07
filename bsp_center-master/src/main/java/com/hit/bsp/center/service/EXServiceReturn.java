package com.hit.bsp.center.service;

import com.alibaba.fastjson.JSONObject;
import com.hit.bsp.dao.NodeInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

@Service
public class EXServiceReturn {

    @Autowired
    RestTemplate restTemplate;

    public String returnResult(NodeInfo nodeInfo, JSONObject jsonObject){
        ResponseEntity<String> res = restTemplate.postForEntity("http://" + nodeInfo.ip + "/require/rematch-result", jsonObject, String.class);
        return res.getBody();
    }
}
