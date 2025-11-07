package cn.edu.hit.ices.deploy.entity;

import cn.edu.hit.ices.service.entity.Service;
import com.fasterxml.jackson.annotation.JsonIdentityInfo;
import com.fasterxml.jackson.annotation.ObjectIdGenerators;

import javax.persistence.*;

@Entity
@Table(name = "service_deployment")
@JsonIdentityInfo(generator = ObjectIdGenerators.IntSequenceGenerator.class)
public class ServiceDeployment {
    @Id
    private Long serviceId;
    private String deployName;
    @Enumerated(EnumType.STRING)
    private ServiceDeploymentType deploymentType;
    private String gitUrl;
    private String gitBranch;
    private String s2iImage;
    private String s2iVersion;
    private String dockerImage;
    private String protocol;

    @OneToOne
    @MapsId
    private Service service;

    public Long getServiceId() {
        return serviceId;
    }

    public void setServiceId(Long serviceId) {
        this.serviceId = serviceId;
    }

    public String getDeployName() {
        return deployName;
    }

    public void setDeployName(String deployName) {
        this.deployName = deployName;
    }

    public ServiceDeploymentType getDeploymentType() {
        return deploymentType;
    }

    public void setDeploymentType(ServiceDeploymentType deploymentType) {
        this.deploymentType = deploymentType;
    }

    public String getGitUrl() {
        return gitUrl;
    }

    public void setGitUrl(String gitUrl) {
        this.gitUrl = gitUrl;
    }

    public String getGitBranch() {
        return gitBranch;
    }

    public void setGitBranch(String gitBranch) {
        this.gitBranch = gitBranch;
    }

    public String getS2iImage() {
        return s2iImage;
    }

    public void setS2iImage(String s2iImage) {
        this.s2iImage = s2iImage;
    }

    public String getS2iVersion() {
        return s2iVersion;
    }

    public void setS2iVersion(String s2iVersion) {
        this.s2iVersion = s2iVersion;
    }

    public String getDockerImage() {
        return dockerImage;
    }

    public void setDockerImage(String dockerImage) {
        this.dockerImage = dockerImage;
    }

    public Service getService() {
        return service;
    }

    public void setService(Service service) {
        this.service = service;
    }

    public String getProtocol() {
        return protocol;
    }

    public void setProtocol(String protocol) {
        this.protocol = protocol;
    }
}
