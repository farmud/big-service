package cn.edu.hit.ices.solution.service;

import cn.edu.hit.ices.solution.dao.NodeInfo;
import com.alibaba.fastjson.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

@Service
public class NodeService {

    @Value("${ios.ip}")
    private String iosIp;

    @Autowired
    private RestTemplate restTemplate;

    public String getIosId(){
        ResponseEntity<String> res = restTemplate.getForEntity(iosIp + "/node/iosid", String.class);
        return res.getBody();
    }

    public NodeInfo getNodeInfo(String nodeId){
        NodeInfo nodeInfo = restTemplate.getForObject(iosIp + "/node/data?nodeId={nodeId}", NodeInfo.class, nodeId);
        return nodeInfo;
    }

    public JSONObject getNodeAddr(String nodeId){
        NodeInfo nodeInfo = getNodeInfo(nodeId);
        String url = "http://" + nodeInfo.ip + "/module/addrs";
        JSONObject addrs = restTemplate.getForObject(url, JSONObject.class);
        return addrs;
    }

}
