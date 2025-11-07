package cn.edu.hit.ices.service.controller.vo;

import cn.edu.hit.ices.deploy.entity.ServiceDeployment;
import cn.edu.hit.ices.service.entity.Service;
import cn.edu.hit.ices.service.entity.ServiceCategory;
import cn.edu.hit.ices.service.entity.ServiceProvider;

import java.util.Date;
import java.util.Set;

public class ServiceResponse {
    private Long serviceId;
    private String serviceName;
    private Long serviceCategory;
    private Long providerId;
    private String textDescription;
    private String version;

    private Date createTimestamp;
    public ServiceResponse(Service service) {
        this.serviceId = service.getServiceId();
        this.serviceName = service.getServiceName();
        this.serviceCategory = Long.valueOf(6);
        this.providerId = service.getProvider().getProviderId();

        this.textDescription = service.getTextDescription();
        this.version = service.getVersion();
        this.createTimestamp=service.getCreateTimestamp();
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

    public Long getServiceCategory() {
        return serviceCategory;
    }

    public void setServiceCategory(Long serviceCategory) {
        this.serviceCategory = serviceCategory;
    }

    public Long getProviderId() {
        return providerId;
    }

    public void setProviderId(Long providerId) {
        this.providerId = providerId;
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

    public Date getCreateTimestamp() {
        return createTimestamp;
    }

    public void setCreateTimestamp(Date createTimestamp) {
        this.createTimestamp = createTimestamp;
    }
}
