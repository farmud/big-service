package cn.edu.hit.ices.solution.entity;

import com.fasterxml.jackson.annotation.JsonIdentityInfo;
import com.fasterxml.jackson.annotation.ObjectIdGenerators;

import javax.persistence.*;
import java.io.Serializable;
import java.util.HashMap;
import java.util.Map;

@Entity
@Table
@JsonIdentityInfo(generator = ObjectIdGenerators.IntSequenceGenerator.class)
public class ExternServiceStatus implements Serializable {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private Long oriId;
    @Enumerated(value = EnumType.STRING)
    private ServiceStatus.ServiceStage serviceStage;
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

    @Column(name = "service_id")
    private Long serviceInfo;

    @Column(columnDefinition = "text")
    private String solutionName;

    private String solutionNodeId;

    @Column(columnDefinition = "text")
    private String context;

    public Long getOriId() {
        return oriId;
    }

    public void setOriId(Long oriId) {
        this.oriId = oriId;
    }

    public String getContext() {
        return context;
    }

    public void setContext(String context) {
        this.context = context;
    }

    public enum ServiceStage{
        CREATED,RUNNING,FINISH,FAIL
    }

    public ServiceStatus.ServiceStage getServiceStage() {
        return serviceStage;
    }

    public void setServiceStage(ServiceStatus.ServiceStage serviceStage) {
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

    public String getSolutionName() {
        return solutionName;
    }

    public void setSolutionName(String solutionName) {
        this.solutionName = solutionName;
    }

    public String getSolutionNodeId() {
        return solutionNodeId;
    }

    public void setSolutionNodeId(String solutionNodeId) {
        this.solutionNodeId = solutionNodeId;
    }

    public void copyFromServiceStatus(ServiceStatus serviceStatus){
        this.oriId = serviceStatus.getId();
        this.serviceStage = serviceStatus.getServiceStage();
        this.activityName = serviceStatus.getActivityName();
        this.outputVar = serviceStatus.getOutputVar();
        this.currentValue = serviceStatus.getCurrentValue();
        this.roleAssignee = serviceStatus.getRoleAssignee();
        this.userAssignee = serviceStatus.getUserAssignee();
        this.bpmnAssigneeConfig = serviceStatus.getBpmnAssigneeConfig();
        this.errorMessage = serviceStatus.getErrorMessage();
        this.nodeId = serviceStatus.getNodeId();
        this.serviceInfo = serviceStatus.getServiceInfo();

        SolutionInstance solutionInstance = serviceStatus.getSession();
        this.solutionName = solutionInstance.getSolution().getDescription();
    }

    public void copyFromMap(Map<String, Object> map){
        this.oriId = ((Integer) map.get("oriId")).longValue();
        String serviceStageString = (String) map.get("serviceStage");
        this.serviceStage = ServiceStatus.ServiceStage.valueOf(serviceStageString);
        this.activityName = (String) map.get("activityName");
        this.outputVar = (String) map.get("outputVar");
        this.currentValue = (String) map.get("currentValue");
        this.roleAssignee = (String) map.get("roleAssignee");
        this.userAssignee = (String) map.get("userAssignee");
        this.bpmnAssigneeConfig = (String) map.get("bpmnAssigneeConfig");
        this.errorMessage = (String) map.get("errorMessage");
        this.nodeId = (String) map.get("nodeId");
        this.serviceInfo = ((Integer) map.get("serviceInfo")).longValue();
        this.solutionName = (String) map.get("solutionName");
        this.solutionNodeId = (String) map.get("solutionNodeId");
    }
}
