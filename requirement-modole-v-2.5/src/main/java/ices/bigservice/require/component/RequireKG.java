package ices.bigservice.require.component;

import com.alibaba.fastjson.JSONObject;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;

import javax.annotation.Resource;
import java.util.Map;

/**
 * 需求知识图谱组件
 */
@Component
public class RequireKG {
    public static final Logger logger = LoggerFactory.getLogger(RequireKG.class);
    @Value("${requireKG.baseUrl}")
    private String requireKgUrl;

    @Value("${requireKG.sid}")
    private String sid;

    @Resource
    private RestTemplate restTemplate;

    /**
     * 登录
     *
     * @return 登录态cookies
     */
    public String login() {
        try {
            JSONObject body = new JSONObject();
            body.put("username", "linan");
            body.put("password", "111111");
            ResponseEntity<String> res = restTemplate.postForEntity(requireKgUrl + "/user/login", body, String.class);
            String set_cookie = res.getHeaders().getFirst(HttpHeaders.SET_COOKIE);
            return set_cookie;
        } catch (Exception e) {
            logger.error("requireKG login error");
            throw new RuntimeException();
        }
    }

    public JSONObject postCypher(JSONObject body) {
        String cookie = login();
        HttpHeaders headers = new HttpHeaders();
        headers.add("Cookie", cookie);
        HttpEntity<JSONObject> httpEntity = new HttpEntity<>(body, headers);
        return restTemplate.postForObject(requireKgUrl + "/resource/cypher", httpEntity, JSONObject.class);
    }

    public void insert(Map[] data, String cookie) {
        JSONObject body = new JSONObject();
        body.put("sid", sid);
        body.put("data", data);
        HttpHeaders headers = new HttpHeaders();
        headers.add("Cookie", cookie);
        HttpEntity<JSONObject> httpEntity = new HttpEntity<>(body, headers);
        restTemplate.postForObject(requireKgUrl + "/resource/user/new", httpEntity, JSONObject.class);
    }

}
