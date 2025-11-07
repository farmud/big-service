package cn.edu.hit.ices.solution.component;

import cn.edu.hit.ices.solution.dao.NodeInfo;
import cn.edu.hit.ices.solution.entity.InvokeResult;
import com.alibaba.fastjson.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;

import java.util.HashMap;

@Component
public class ExServiceComponent {

    @Autowired
    private RestTemplate restTemplate;

    public String remoteCall(NodeInfo nodeInfo, HashMap<String, Object> message){
        String remoteIP = nodeInfo.getIp();
        String msg = JSONObject.toJSONString(message);
        ResponseEntity<String> res = restTemplate.postForEntity( "http://" + remoteIP + "/solution/exServiceStart", JSONObject.parseObject(msg), String.class);
        return res.getBody();
    }

    public String remoteFinish(NodeInfo nodeInfo, JSONObject jsonObject){
        String remoteIP = nodeInfo.getIp();
        ResponseEntity<String> res = restTemplate.postForEntity( "http://" + remoteIP + "/solution/exServiceFinish", jsonObject, String.class);
        return res.getBody();
    }
}
