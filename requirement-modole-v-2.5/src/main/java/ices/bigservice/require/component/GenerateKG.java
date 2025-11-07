package ices.bigservice.require.component;

import com.alibaba.fastjson.JSONObject;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.stereotype.Component;
import org.springframework.util.LinkedMultiValueMap;
import org.springframework.util.MultiValueMap;
import org.springframework.web.client.RestTemplate;

import javax.annotation.Resource;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/**
 * 通用知识图谱组件
 */
@Component
public class GenerateKG {
    public static final Logger logger = LoggerFactory.getLogger(GenerateKG.class);

    @Value("${generateKG.url}")
    private String generateKgUrl;

    @Value("${keyword.url}")
    private String keywordUrl;

    @Resource
    private RestTemplate restTemplate;

    // uri
    private static final String URI_PREFIX = "http://rdf.beim.site/#";


    /**
     * 获取关键字对应的uri
     *
     * @param keyword 关键字
     * @return uri
     */
    public String getKeywordUri(String keyword) {
        try {
            String encodingKeyword = URLEncoder.encode(keyword, "UTF-8");
            MultiValueMap<String, String> body = new LinkedMultiValueMap<>();
//            TODO
            body.add("query", "SELECT ?subject ?predicate ?object WHERE { <http://rdf.beim.site/#" + encodingKeyword + "> ?predicate ?object } LIMIT 25");
            HttpHeaders headers = new HttpHeaders();
            headers.add("Content-Type", "application/x-www-form-urlencoded");
            HttpEntity<MultiValueMap<String, String>> httpEntity = new HttpEntity<>(body, headers);
            JSONObject json = restTemplate.postForObject(generateKgUrl, httpEntity, JSONObject.class);
            String tmp = json.toJSONString();
            if (!tmp.contains(encodingKeyword)) {
                return "";
            }
            return "<http://rdf.beim.site/#" + encodingKeyword + ">";
        } catch (Exception e) {
//            e.printStackTrace();
            logger.error("get keywords error");
            return "";
        }
    }

    /**
     * 获取与当前uri连接的所有uri
     *
     * @param uri 当前uri
     * @return 所有连接的uri
     */
    public List<String> getConnUri(String uri) {
        List<String> relatedUri = new ArrayList<>();
        try {
            MultiValueMap<String, String> body = new LinkedMultiValueMap<>();
            body.add("query", "SELECT ?object WHERE { " + uri + " ?predicate ?object } LIMIT 25");
            HttpHeaders headers = new HttpHeaders();
            headers.add("Content-Type", "application/x-www-form-urlencoded");
            HttpEntity<MultiValueMap<String, String>> httpEntity = new HttpEntity<>(body, headers);
            JSONObject res = restTemplate.postForObject(generateKgUrl, httpEntity, JSONObject.class);
//            System.out.println(res);
            List bindings = (List) ((Map) res.get("results")).get("bindings");
            for (Object obj : bindings) {
                String value = (String) ((Map) ((Map) obj).get("object")).get("value");
                if (isUri(value)) {
                    relatedUri.add("<" + value + ">");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            logger.error("get conn uri error");
        }
        return relatedUri;
    }

    /**
     * 判断一个字符串是不是uri
     *
     * @param content 返回结果
     * @return 是否是uri
     */
    public boolean isUri(String content) {
        return content.contains(URI_PREFIX);
    }

    /**
     * 获取一段文字的关键字
     *
     * @param content 文本
     * @param topk    最大关键字数量
     * @return 文本关键字
     */
    public List<String> getKeyWord(String content, int topk) {
        try {
            return restTemplate.getForObject(keywordUrl + "?content=" + content + "&topk=" + topk, List.class);
        } catch (Exception e) {
            return Collections.singletonList(content);
        }
    }
}
