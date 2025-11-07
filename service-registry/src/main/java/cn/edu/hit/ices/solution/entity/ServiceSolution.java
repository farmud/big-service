package cn.edu.hit.ices.solution.entity;

import cn.edu.hit.ices.service.entity.UserInfo;
import com.fasterxml.jackson.annotation.JsonIdentityInfo;
import com.fasterxml.jackson.annotation.ObjectIdGenerators;

import javax.persistence.*;
import java.io.Serializable;
import java.util.Date;

@Entity
@Table
@JsonIdentityInfo(generator = ObjectIdGenerators.IntSequenceGenerator.class)
public class ServiceSolution implements Serializable {
    public enum State{
        INITIALIZATION,EDITING,CREATED,RUNNING,FINISH
    }
    @Id
    private Long id;
    private Integer requireId;
    private String description;
    private String operationUrl;
    @Enumerated(value = EnumType.STRING)
    private State state;
    @Temporal(value = TemporalType.TIMESTAMP)
    private Date initialTimestamp;//初始化时间----需求创建时间
    @Temporal(value = TemporalType.TIMESTAMP)
    private Date createTimestamp;//创建时间——服务方案生成时间（BPMN）
    @Temporal(value = TemporalType.TIMESTAMP)
    private Date startTimestamp;//服务方案开始执行时间
    @Temporal(value = TemporalType.TIMESTAMP)
    private Date finishTimestamp;//执行完毕的时间

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "creator_id")
    private UserInfo creator;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Integer getRequireId() {
        return requireId;
    }

    public void setRequireId(Integer requireId) {
        this.requireId = requireId;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public State getState() {
        return state;
    }

    public void setState(State state) {
        this.state = state;
    }

    public Date getInitialTimestamp() {
        return initialTimestamp;
    }

    public void setInitialTimestamp(Date initialTimestamp) {
        this.initialTimestamp = initialTimestamp;
    }

    public Date getCreateTimestamp() {
        return createTimestamp;
    }

    public void setCreateTimestamp(Date createTimestamp) {
        this.createTimestamp = createTimestamp;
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

    public UserInfo getCreator() {
        return creator;
    }

    public void setCreator(UserInfo creator) {
        this.creator = creator;
    }

    public String getOperationUrl() {
        return operationUrl;
    }

    public void setOperationUrl(String operationUrl) {
        this.operationUrl = operationUrl;
    }
}
