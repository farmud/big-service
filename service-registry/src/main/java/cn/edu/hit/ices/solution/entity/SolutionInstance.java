package cn.edu.hit.ices.solution.entity;

import cn.edu.hit.ices.solution.dao.ServiceSolutionRepository;
import com.fasterxml.jackson.annotation.JsonIdentityInfo;
import com.fasterxml.jackson.annotation.ObjectIdGenerators;
import org.springframework.beans.factory.annotation.Autowired;

import javax.persistence.*;
import java.io.Serializable;
import java.util.*;
import java.util.concurrent.ConcurrentHashMap;

@Entity
@Table
@JsonIdentityInfo(generator = ObjectIdGenerators.IntSequenceGenerator.class)
public class SolutionInstance implements Serializable {
    @Id
    private Long sessionId;
    private Long lifeSpan;
//    private String type;
//    private String creator;

    private String deployId;
    private String processDefinitionId;
    private String processId;// flowable 的 部署ID

    @Temporal(value = TemporalType.TIMESTAMP)
    private Date startTimestamp;//服务方案开始执行时间
    @Temporal(value = TemporalType.TIMESTAMP)
    private Date finishTimestamp;//执行完毕的时间

    @Enumerated(value = EnumType.STRING)
    private ServiceSolution.State state;

    @ManyToOne
    @JoinColumn(name = "solution_id")
    private ServiceSolution solution;
    @OneToMany(
                    mappedBy = "session",
                    cascade = CascadeType.ALL,
                    orphanRemoval = true,
                    fetch = FetchType.EAGER
            )
    private List<ServiceStatus> statuses = new ArrayList<>();
//    private Set<SolutionVariable> tempVars = new HashSet<>();

    @Lob
    @Column(columnDefinition="TEXT")
    @ElementCollection(fetch = FetchType.EAGER)
    private Map<String,String> tempVars = new ConcurrentHashMap<>();

    @ElementCollection(fetch = FetchType.EAGER)
    private Map<String,String> tempVarTypes = new ConcurrentHashMap<>();


    @Transient
    public void setCreateTimestamp(Long createTimestamp) {
        this.solution.setCreateTimestamp(new Date(createTimestamp));
    }

    public Long getLifeSpan() {
        return lifeSpan;
    }

    public void setLifeSpan(Long lifeSpan) {
        this.lifeSpan = lifeSpan;
    }

//    public String getType() {
//        return type;
//    }
//
//    public void setType(String type) {
//        this.type = type;
//    }

    public Long getSessionId() {
        return sessionId;
    }

    public void setSessionId(Long sessionId) {
        this.sessionId = sessionId;
    }

    public String getProcessId() {
        return processId;
    }

    public void setProcessId(String processId) {
        this.processId = processId;
    }

    public List<ServiceStatus> getStatuses() {
        return statuses;
    }

    public void setStatuses(List<ServiceStatus> statuses) {
        this.statuses = statuses;
    }

    public String getDeployId() {
        return deployId;
    }

    public void setDeployId(String deployId) {
        this.deployId = deployId;
    }

    public Map<String, String> getTempVars() {
        return tempVars;
    }

    public void setTempVars(Map<String, String> tempVars) {
        this.tempVars = tempVars;
    }

    public Map<String, String> getTempVarTypes() {
        return tempVarTypes;
    }

    public void setTempVarTypes(Map<String, String> tempVarTypes) {
        this.tempVarTypes = tempVarTypes;
    }

    //    public String getCreator() {
//        return creator;
//    }
//
//    public void setCreator(String creator) {
//        this.creator = creator;
//    }

    public String getProcessDefinitionId() {
        return processDefinitionId;
    }

    public void setProcessDefinitionId(String processDefinitionId) {
        this.processDefinitionId = processDefinitionId;
    }

    public ServiceSolution getSolution() {
        return solution;
    }

    public void setSolution(ServiceSolution solution) {
        this.solution = solution;
    }

    public Date getStartTimestamp() {
        return startTimestamp;
    }

    public void setStartTimestamp(Date startTimestamp) {
        this.startTimestamp = startTimestamp;
    }

    public Date getFinishTimestamp() {
        return finishTimestamp;
    }

    public void setFinishTimestamp(Date finishTimestamp) {
        this.finishTimestamp = finishTimestamp;
    }

    public ServiceSolution.State getState() {
        return state;
    }

    public void setState(ServiceSolution.State state) {
        this.state = state;
    }

    @Override
    public String toString() {
        return "SolutionInstance{" +
//                "createTimestamp=" + createTimestamp +
                ", lifeSpan=" + lifeSpan +
//                ", type='" + type + '\'' +
                ", sessionId='" + sessionId + '\'' +
                ", processId='" + processId + '\'' +
                ", statuses=" + statuses +
                ", tempVars=" + tempVars +
                '}';
    }
}
