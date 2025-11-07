package cn.edu.hit.ices.service.controller.vo;

import cn.edu.hit.ices.deploy.entity.ServiceDeployment;
import cn.edu.hit.ices.service.entity.*;

import java.util.*;
import java.util.stream.Collectors;
import java.util.stream.Stream;

public class ServiceWithInput {
    private Long serviceId;
    private String serviceName;
    private Set<ServiceCategory> categories;
    private ServiceProvider provider;
    private String textDescription;
    private String version;

    private ServiceDeployment deployment;
    private Set<ServiceApi> apis;

    private List<Map<String,String>> inputs;

    public ServiceWithInput() {
    }

    public ServiceWithInput(Service service){
        this.serviceId = service.getServiceId();
        this.serviceName = service.getServiceName();
        this.deployment = service.getDeployment();
        this.categories = service.getCategories();
        this.provider = service.getProvider();
        this.apis = service.getApis();

        this.textDescription = service.getTextDescription();
        this.version = service.getVersion();
        this.inputs = apis.stream().filter(api ->
                api.getApiType()== ServiceApiType.ASYNC_REQUEST ||
                api.getApiType()==ServiceApiType.SYNC_REQUEST
        ).flatMap(api -> api.getHasInput()==null? Stream.empty():api.getHasInput().stream())
                .map(input->{
            Map<String,String> map = new HashMap<>();
            map.put("parameterName",input.getParameterName());
            map.put("hasInput",input.getXsdType());
            return map;
        }).collect(Collectors.toList());
    }

    public Long getServiceId() {
        return serviceId;
    }

    public void setServiceId(Long serviceId) {
        this.serviceId = serviceId;
    }

    public String getServiceName() {
        return serviceName;
    }

    public void setServiceName(String serviceName) {
        this.serviceName = serviceName;
    }

    public String getTextDescription() {
        return textDescription;
    }

    public void setTextDescription(String textDescription) {
        this.textDescription = textDescription;
    }

    public String getVersion() {
        return version;
    }

    public void setVersion(String version) {
        this.version = version;
    }

    public List<Map<String, String>> getInputs() {
        return inputs;
    }

    public void setInputs(List<Map<String, String>> inputs) {
        this.inputs = inputs;
    }

    public Set<ServiceCategory> getCategories() {
        return categories;
    }

    public void setCategories(Set<ServiceCategory> categories) {
        this.categories = categories;
    }

    public ServiceProvider getProvider() {
        return provider;
    }

    public void setProvider(ServiceProvider provider) {
        this.provider = provider;
    }

    public ServiceDeployment getDeployment() {
        return deployment;
    }

    public void setDeployment(ServiceDeployment deployment) {
        this.deployment = deployment;
    }

    public Set<ServiceApi> getApis() {
        return apis;
    }

    public void setApis(Set<ServiceApi> apis) {
        this.apis = apis;
    }
}
