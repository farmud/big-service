package cn.edu.hit.ices.service;

import cn.edu.hit.ices.service.entity.*;
import com.fasterxml.jackson.core.JsonProcessingException;
import org.springframework.http.converter.json.Jackson2ObjectMapperBuilder;

import java.util.Collections;
import java.util.HashSet;

public class EntityTest {
    public static void main(String[] args) throws JsonProcessingException {
        Service service = new Service();
        service.setId(3L);
//        ServiceDeployment deployment = new ServiceDeployment();
//        deployment.setService(service);
//        deployment.setDeploymentType(ServiceDeploymentType.GIT_S2I);
//        deployment.setGitUrl("http://192.168.1.104:12345/big-service-platform/ui-demo1.git");
//        deployment.setGitBranch("master");
//        deployment.setS2iImage("s2i-java");
//        deployment.setS2iVersion("latest");
        Jackson2ObjectMapperBuilder mapperBuilder = new Jackson2ObjectMapperBuilder();
//        System.out.println(mapperBuilder.build().writeValueAsString(deployment));
        ServiceRole role = new ServiceRole();
//        role.setService(service);
        role.setId(new ServiceRoleId());
//        role.getId().setServiceId(service.getId());
        role.getId().setName("送货员");
//        System.out.println(mapperBuilder.build().writeValueAsString(role));

        ServiceApi api = new ServiceApi();
        api.setRoles(Collections.singleton(role));
        api.setApiType(ServiceApiType.ASYNC_REQUEST);
        ServiceOutput output = new ServiceOutput();
        output.setXsdType("xsd:bool");
        output.setComment("请求是否成功");
        api.setHasOutput(output);
        ServiceInput input = new ServiceInput();
        input.setXsdType("xsd:int");
        input.setComment("货单号");
        api.setHasInput(Collections.singletonList(input));
        api.setDescription("发起请求");
        api.setTemplateContext("http://${service_name}/rest/create/${sessionId}/${param_food_id}"
//                + "?callback=http%3A%2F%2F10.147.18.105%3A30534%2Fprocess%2Ffinish%2F${sessionId}%2F${serviceId}"
        );

        ServiceApi viewApi = new ServiceApi();
        viewApi.setApiType(ServiceApiType.VIEW);
        ServiceOutput viewOutput = new ServiceOutput();
        viewOutput.setXsdType("xsd:string");
        viewOutput.setComment("查看进度的链接");
        viewApi.setHasOutput(viewOutput);
        viewApi.setDescription("获取查询的链接");
        viewApi.setTemplateContext("http://${service_name}/rest/view/${sessionId}");

        ServiceApi finishApi = new ServiceApi();
        finishApi.setApiType(ServiceApiType.FINISH);
        ServiceOutput finishOutput = new ServiceOutput();
        finishOutput.setComment("是否送达");
        finishOutput.setXsdType("xsd:bool");
        finishApi.setDescription("结束线下服务");
        finishApi.setTemplateContext("http://${service_name}/rest/finish/${sessionId}");

        HashSet<ServiceApi> apis = new HashSet<>();
        apis.add(api);
        apis.add(viewApi);
        apis.add(finishApi);
        service.setApis(apis);

        System.out.println(mapperBuilder.build().writeValueAsString(service));
    }
}
