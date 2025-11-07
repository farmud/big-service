package com.hit.bsp.ios.service;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import org.apache.catalina.connector.Response;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.util.HashMap;

@Service
public class RequireService {

    @Autowired
    private RestTemplate restTemplate;

    @Autowired
    private SPService spService;

    @Value("${module.require.addr}")
    public String requireModuleAddr;

    @Value("${center.addr}")
    public String centerAddr;

    @Value("${ios.id}")
    private String iosId;


    public String matchRequire(JSONObject jsonObject){
        ResponseEntity<String> res = restTemplate.postForEntity(requireModuleAddr + "/api/matching", jsonObject, String.class);
        if(res.getStatusCodeValue() != 200){
            return "error:" + res.getStatusCodeValue();
        }
        System.out.println(res.getBody());
        return "success";
    }

    public ResponseEntity<String> rematchRequire(int requireId, String solutionId){
        HashMap<String, Object> requestBody = new HashMap<>();
        requestBody.put("requireId", requireId);
        requestBody.put("solutionId", solutionId);
        requestBody.put("nodeId", iosId);

        // TODO: 通过api根据requireId获得意图树，调用数据中心重新匹配
        ResponseEntity<JSONObject> goalTree = restTemplate.getForEntity(requireModuleAddr + "/api/get-require?id={id}", JSONObject.class, requireId);
        System.out.println(goalTree);
        requestBody.put("goalTree", goalTree.getBody());
        ResponseEntity<String> res = restTemplate.postForEntity(centerAddr + "/require/match", requestBody, String.class);
        System.out.println(res.getBody());

        return res;
    }

    public void rematchResult(JSONObject jsonObject){
        // TODO: 将匹配结果重新写入数据库中，更新，调用sp方法
        JSONObject result = jsonObject.getJSONObject("result");
        JSONObject requestBody = new JSONObject();
        requestBody.put("requireId", jsonObject.getIntValue("requireId"));
        result.getJSONObject("contexts").put("test", "test");
        System.out.println(result.toJSONString());
        requestBody.put("result", result);
        System.out.println(requestBody.toJSONString());

        restTemplate.postForEntity(requireModuleAddr + "/api/match-result", requestBody, String.class);
        System.out.println("重新匹配完成");
//        restTemplate.getForEntity("http://sp.ngrok2.xiaomiqiu.cn/#/solution-config?solutionId={solutionId}&requireId={requireId}", JSONObject.class, jsonObject.getIntValue("requireId"), jsonObject.getIntValue("solutionId"));
    }

    public JSONObject[] getRequireByTime(String startTime){
        String url = requireModuleAddr + "/api/all-requests?end=2999-12-31&start={startTime}";
        JSONObject[] requiresByTime = restTemplate.getForObject(url, JSONObject[].class, startTime);
        System.out.println(requiresByTime);
        return requiresByTime;
    }

    public String uploadRequires(JSONObject[] requires){
        String url = centerAddr + "/upload/requires";
        ResponseEntity<String> responseEntity = restTemplate.postForEntity(url, requires, String.class);
        return responseEntity.getBody();

    }

}
