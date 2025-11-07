package cn.edu.hit.ices.service.controller.vo;

import cn.edu.hit.ices.deploy.entity.ServiceDeployment;
import cn.edu.hit.ices.service.entity.ServiceType;

import java.util.*;

public class ServiceCreateVO {
    private String serviceName;
    private Set<Long> features =new HashSet<>();//对应的Feature ID
    private Map<Long,Boolean> categories =new HashMap<>();//对应的Feature ID
    private ServiceType serviceType;
    private Long provider;//ServiceProvider::id
    private String textDescription;
    private String version;
    private String region;
    private String workTime;
    private Date createTimestamp;

    private Set<Long> qualityIndexes = new HashSet<>();
    private String apiDefine;//json定义的API

    private ServiceDeployment deployment;

    public String getServiceName() {
        return serviceName;
    }

    public void setServiceName(String serviceName) {
        this.serviceName = serviceName;
    }

    public Set<Long> getFeatures() {
        return features;
    }

    public void setFeatures(Set<Long> features) {
        this.features = features;
    }

    public Map<Long, Boolean> getCategories() {
        return categories;
    }

    public void setCategories(Map<Long, Boolean> categories) {
        this.categories = categories;
    }

    public ServiceType getServiceType() {
        return serviceType;
    }

    public void setServiceType(ServiceType serviceType) {
        this.serviceType = serviceType;
    }

    public Long getProvider() {
        return provider;
    }

    public void setProvider(Long provider) {
        this.provider = provider;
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

    public String getRegion() {
        return region;
    }

    public void setRegion(String region) {
        this.region = region;
    }

    public String getWorkTime() {
        return workTime;
    }

    public void setWorkTime(String workTime) {
        this.workTime = workTime;
    }

    public Date getCreateTimestamp() {
        return createTimestamp;
    }

    public void setCreateTimestamp(Date createTimestamp) {
        this.createTimestamp = createTimestamp;
    }

    public Set<Long> getQualityIndexes() {
        return qualityIndexes;
    }

    public void setQualityIndexes(Set<Long> qualityIndexes) {
        this.qualityIndexes = qualityIndexes;
    }

    public String getApiDefine() {
        return apiDefine;
    }

    public void setApiDefine(String apiDefine) {
        this.apiDefine = apiDefine;
    }

    public ServiceDeployment getDeployment() {
        return deployment;
    }

    public void setDeployment(ServiceDeployment deployment) {
        this.deployment = deployment;
    }
}
