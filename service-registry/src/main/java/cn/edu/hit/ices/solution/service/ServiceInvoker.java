package cn.edu.hit.ices.solution.service;

import cn.edu.hit.ices.solution.entity.InvokeResult;
import com.jayway.jsonpath.JsonPath;
import freemarker.template.Configuration;
import freemarker.template.Template;
import freemarker.template.Version;
import net.sf.json.JSONArray;
import net.sf.json.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Scope;
import org.springframework.http.*;
import org.springframework.stereotype.Service;
import org.springframework.util.LinkedMultiValueMap;
import org.springframework.util.MultiValueMap;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.util.UriComponentsBuilder;
import org.w3c.dom.Document;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathConstants;
import javax.xml.xpath.XPathExpression;
import javax.xml.xpath.XPathFactory;
import java.io.ByteArrayInputStream;
import java.io.Reader;
import java.io.StringReader;
import java.io.StringWriter;
import java.net.URI;
import java.util.Arrays;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;
import java.util.stream.IntStream;
import java.util.stream.Stream;

@Service
@Scope("singleton")
public class ServiceInvoker {
    /**
    获取接口配置中的解析器 及 数据提取路径
    deserializer:
    XML  以XML方式解析
    JSON 以JSON方式解析
    TEXT  直接作为字符串，待后续处理
    ASSIGN 不做解析，抛弃结果
    */

    @Autowired
    private RestTemplate restTemplate;

    public Object doExtract(String responseString, String deserializer, String extract_path) throws Exception {
        switch (deserializer){
            case "XML":
                DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
                factory.setNamespaceAware(false);
                DocumentBuilder builder = factory.newDocumentBuilder();
                Document doc = builder.parse(new ByteArrayInputStream(responseString.getBytes()));
                XPathFactory xFactory = XPathFactory.newInstance();
                XPath xpath = xFactory.newXPath();
                XPathExpression expr = xpath.compile(extract_path);
                Object result = expr.evaluate(doc, XPathConstants.NODE);
                return result.toString();
            case "JSON":
                JsonPath jsonPath = JsonPath.compile(extract_path);
                Object o = jsonPath.read(responseString);
                if (o instanceof Map){
                    o = JSONObject.fromObject(o);
                }
                return o;
            case "TEXT":
                Pattern pattern = Pattern.compile(extract_path);
                Matcher matcher = pattern.matcher(responseString);
                if (matcher.matches()){
                    return matcher.groupCount()==0?"":matcher.group(1);
                }else {
                    return "";
                }
            default:
                return extract_path;
        }
    }

    public InvokeResult invoke(String templateContext, Map<String, Object> context) throws Exception {
        Configuration configuration = new Configuration(new Version("2.3.30"));
        Reader templateReader = new StringReader(templateContext);
        Template template = new Template("template1",templateReader, configuration);
        StringWriter writer = new StringWriter();
        template.process(context,writer);
        JSONObject jsonObject = JSONObject.fromObject(writer.toString());

        JSONObject request = jsonObject.optJSONObject("request");
        String method = request.optString("method","GET");
        HttpMethod httpMethod = HttpMethod.resolve(method);
        String baseUrl = request.getString("base_url");

        JSONObject headers = request.optJSONObject("headers");
        JSONArray responses = jsonObject.optJSONArray("responses");

        HttpHeaders httpHeaders = new HttpHeaders();
        if (headers!=null)
        for (Object key: headers.keySet()) {
            httpHeaders.add(key.toString(),headers.getString(key.toString()));
        }
        URI baseURL = null;
        JSONObject queryParams = request.optJSONObject("query_params");
        //TODO 将来加入对矩阵参数的支持 JSONObject matrix_params = request.optJSONObject("matrix_params");
        if (queryParams!=null && queryParams.size()>0){
            UriComponentsBuilder builder = UriComponentsBuilder.fromHttpUrl(baseUrl);
            for (Object key : queryParams.keySet()) {
                builder.queryParam(key.toString(),queryParams.optString(key.toString()));
            }
            baseURL = builder.build().encode().toUri();
//            String query = queryParams.entrySet().stream().map(entry->
//                    ""+((Map.Entry) entry).getKey()+"="+ ((Map.Entry) entry).getValue())
//                    .collect(Collectors.joining("&")).toString();
//            if (baseUrl.contains("?")){
//                if (baseUrl.endsWith("?")){
//                    baseURL = URI.create(baseUrl+query);
//                }else {
//                    baseURL = URI.create(baseUrl+"&"+query);
//                }
//            }else {
//                baseURL = URI.create(baseUrl+"?"+query);
//            }
        }else {
            baseURL = URI.create(baseUrl);
        }

        JSONObject body = request.optJSONObject("body");
        ResponseEntity<String> response = null;
        RequestEntity requestEntity = null;
        InvokeResult invokeResult = new InvokeResult();
        switch (httpMethod){
            case PUT://PUT 和 PATCH 请求同POST 其中PUT只管发送不需要处理返回数据包
            case PATCH://POST 和 PATCH需解析返回结果
            case POST:
                //构建请求包
                if (body!=null){
                    //请求体格式，目前支持3种，form-data表单形式，json形式，text-plain纯文本形式
                    String dataType = body.optString("format","text-plain");
                    switch (dataType){
                        case "form-data":
                            if (headers!=null && !headers.containsKey("Content-Type")){
                                httpHeaders.setContentType(MediaType.APPLICATION_FORM_URLENCODED);
                            }
                            MultiValueMap<String, String> formMap = new LinkedMultiValueMap<>();
                            JSONObject bodyContext = body.optJSONObject("context");
                            if (bodyContext!=null)
                            bodyContext.forEach((k,v)->{
                                formMap.add(k.toString(),v.toString());
                            });
                            requestEntity = new RequestEntity<>(formMap,httpHeaders,httpMethod, baseURL);
                            break;
                        case "json":
                            if (headers!=null && !headers.containsKey("Content-Type")){
                                httpHeaders.setContentType(MediaType.APPLICATION_JSON);
                            }
                            Object jsonBodyContext = body.opt("context");
                            requestEntity = new RequestEntity<>(jsonBodyContext.toString(),httpHeaders,httpMethod,baseURL);
                            break;
                            default:
                                Object jsonTextContext = body.opt("context");
                                requestEntity = new RequestEntity<>(jsonTextContext.toString(),httpHeaders,httpMethod,baseURL);
                    }
                }
                //进行请求
                if (httpMethod==HttpMethod.PUT){
                    restTemplate.put(baseURL,requestEntity);
                }else {
                    response = restTemplate.exchange(requestEntity,String.class);
                }
                break;
            case DELETE://请求同GET 但无需处理返回结果
                restTemplate.delete(baseURL);
            default://默认按照GET处理
                    HttpEntity entity = new HttpEntity(httpHeaders);
                    response = restTemplate.exchange(baseURL,HttpMethod.GET,entity,String.class);
        }

        //处理请求结果
        if (response!=null){
            String textResult = response.getBody();
            invokeResult.setRawText(textResult);
            //解析返回结果
            if (responses!=null && responses.size()>0){
                JSONObject matchedResponseSetting = null;
                //根据接口返回包的状态码，选择对应的返回处理配置
                for (int i = 0; i < responses.size(); i++) {
                    JSONObject response_setting = responses.getJSONObject(i);
                    String status_code_range = response_setting.optString("status_code");
                    if (status_code_range==null && matchedResponseSetting==null){
                        matchedResponseSetting = response_setting;
                    }else {
                        Set<Integer> status_range = Arrays.stream(status_code_range.split(","))
                                .flatMap(rangeString->{
                                    if (rangeString.matches("^\\d+-\\d+$")){
                                        String[] range = rangeString.split("-");
                                        return IntStream.range(Integer.parseInt(range[0]),Integer.parseInt(range[1])).boxed();
                                    }else if (rangeString.matches("^\\d+$")){
                                        return Stream.of(Integer.parseInt(rangeString));
                                    }else {
                                        return Stream.empty();
                                    }
                                }).collect(Collectors.toSet());
                        if (status_range.contains(response.getStatusCodeValue())){
                            matchedResponseSetting = response_setting;
                            break;
                        }
                    }
                }
                if (matchedResponseSetting!=null){
                    String deserializer = matchedResponseSetting.optString("deserializer","ASSIGN");
                    String extract_path = matchedResponseSetting.optString("extract_path");
                    Object extracted = doExtract(textResult,deserializer,extract_path);
                    invokeResult.setResult(extracted);
                    invokeResult.setSuccess(true);
                    return invokeResult;
                }
            }
        }
        return null;
    }

//    public void setRestTemplate(RestTemplate restTemplate) {
//        this.restTemplate = restTemplate;
//    }

    //TODO: 测试jsonpath，让他返回json形式
    public static void main(String[] args) {
        String s = "{\"api_type\":\"VIEW\",\"description\":\"保姆浏览\",\"has_input\":[{\"a\":\"34\"},2,3,4],\"request\":{\"method\":\"GET\",\"base_url\":\"http://58.59.92.190:18078/assets/YangLao/public/baomu_list.html\",\"query_params\":{\"servType\":1}}}";
        JsonPath jsonPath = JsonPath.compile("$.request");
        Object o = jsonPath.read(s);

        if (o instanceof Map){
            o = JSONObject.fromObject(o);
        }

        System.out.println(o.getClass());
        System.out.println(o);
    }
}
