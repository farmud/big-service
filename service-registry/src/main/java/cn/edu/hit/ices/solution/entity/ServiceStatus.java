package cn.edu.hit.ices.solution.entity;

import cn.edu.hit.ices.service.entity.Service;
import com.fasterxml.jackson.annotation.JsonIdentityInfo;
import com.fasterxml.jackson.annotation.ObjectIdGenerators;

import javax.persistence.*;
import java.io.Serializable;

@Entity
@Table
@JsonIdentityInfo(generator = ObjectIdGenerators.IntSequenceGenerator.class)
public class ServiceStatus implements Serializable {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    @Enumerated(value = EnumType.STRING)
    private ServiceStage serviceStage;
    private String activityName;
    private String outputVar;

    @Lob
//    @Basic(fetch = FetchType.LAZY)
    @Column(columnDefinition = "text")
    private String currentValue;

    private String roleAssignee;
    private String userAssignee; //最终安排到的用户
    @Column(columnDefinition = "text")
    private String bpmnAssigneeConfig;
    private String errorMessage;

    private String nodeId;

    public String getNodeId() {
        return nodeId;
    }

    public void setNodeId(String nodeId) {
        this.nodeId = nodeId;
    }

//    @ManyToOne(fetch = FetchType.EAGER)
////    @JoinColumn(name = "service_id")
    @Column(name = "service_id")
    private Long serviceInfo;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "session_id")
    private SolutionInstance session;

    public enum ServiceStage{
        CREATED,RUNNING,FINISH,FAIL
    }

    public ServiceStage getServiceStage() {
        return serviceStage;
    }

    public void setServiceStage(ServiceStage serviceStage) {
        this.serviceStage = serviceStage;
    }

    public String getCurrentValue() {
        return currentValue;
    }

    public void setCurrentValue(String currentValue) {
        this.currentValue = currentValue;
    }

    public Long getServiceInfo() {
        return serviceInfo;
    }

    public void setServiceInfo(Long serviceInfo) {
        this.serviceInfo = serviceInfo;
    }

    public String getUserAssignee() {
        return userAssignee;
    }

    public void setUserAssignee(String userAssignee) {
        this.userAssignee = userAssignee;
    }

    public String getOutputVar() {
        return outputVar;
    }

    public void setOutputVar(String outputVar) {
        this.outputVar = outputVar;
    }

    public void setActivityName(String activityName) {
        this.activityName = activityName;
    }

    public String getActivityName() {
        return activityName;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getRoleAssignee() {
        return roleAssignee;
    }

    public void setRoleAssignee(String roleAssignee) {
        this.roleAssignee = roleAssignee;
    }

    public SolutionInstance getSession() {
        return session;
    }

    public void setSession(SolutionInstance session) {
        this.session = session;
    }

    public String getErrorMessage() {
        return errorMessage;
    }

    public void setErrorMessage(String errorMessage) {
        this.errorMessage = errorMessage;
    }

    public String getBpmnAssigneeConfig() {
        return bpmnAssigneeConfig;
    }

    public void setBpmnAssigneeConfig(String bpmnAssigneeConfig) {
        this.bpmnAssigneeConfig = bpmnAssigneeConfig;
    }
}
