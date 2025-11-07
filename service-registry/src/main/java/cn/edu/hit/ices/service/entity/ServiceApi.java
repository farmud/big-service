package cn.edu.hit.ices.service.entity;

import com.fasterxml.jackson.annotation.JsonIdentityInfo;
import com.fasterxml.jackson.annotation.ObjectIdGenerators;

import javax.persistence.*;
import java.util.List;
import java.util.Set;

@Entity
@Table(name = "service_api")
@JsonIdentityInfo(generator = ObjectIdGenerators.IntSequenceGenerator.class)
public class ServiceApi implements SoftDeletable<Long>{
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  @Column(name = "api_id")
  private Long apiId;
  @ManyToOne
  @JoinColumn(name="service_id")
  private Service service;

  @Enumerated(value = EnumType.STRING)
  private ServiceApiType apiType;
  private String description;

  @OneToOne
  @JoinColumn(name = "has_output")
  private ServiceOutput hasOutput;

  @OneToMany(cascade = CascadeType.ALL,mappedBy = "serviceApi",fetch = FetchType.EAGER)
  @OrderBy("rank ASC")
  private List<ServiceInput> hasInput;

  @ManyToMany(fetch = FetchType.EAGER)
  @JoinTable(name = "service_api_role_mapping",
          joinColumns = @JoinColumn(name = "api_id",referencedColumnName = "api_id"),
          inverseJoinColumns = {
                  @JoinColumn(name = "service_id", referencedColumnName = "service_id"),
                  @JoinColumn(name = "name", referencedColumnName = "name")
          }
  )
  private Set<ServiceRole> roles;
  @Lob
  private String templateContext;
  private String requestContext;//用于UI类服务 POST初次请求服务的消息体
  private boolean removed;

  public Service getService() {
    return service;
  }

  public void setService(Service service) {
    this.service = service;
  }

  public Long getApiId() {
    return apiId;
  }

  public void setApiId(Long apiId) {
    this.apiId = apiId;
  }

  public ServiceApiType getApiType() {
    return apiType;
  }

  public void setApiType(ServiceApiType apiType) {
    this.apiType = apiType;
  }

  public String getDescription() {
    return description;
  }

  public void setDescription(String description) {
    this.description = description;
  }

  public ServiceOutput getHasOutput() {
    return hasOutput;
  }

  public void setHasOutput(ServiceOutput hasOutput) {
    this.hasOutput = hasOutput;
  }

  public List<ServiceInput> getHasInput() {
    return hasInput;
  }

  public void setHasInput(List<ServiceInput> hasInput) {
    this.hasInput = hasInput;
  }

  public String getTemplateContext() {
    return templateContext;
  }

  public void setTemplateContext(String templateContext) {
    this.templateContext = templateContext;
  }

  public Set<ServiceRole> getRoles() {
    return roles;
  }

  public void setRoles(Set<ServiceRole> roles) {
    this.roles = roles;
  }

  public boolean getRemoved() {
    return removed;
  }

  @Override
  public void setRemoved(boolean removed) {
    this.removed = removed;
  }

  @Override
  @Transient
  public Long getId() {
    return apiId;
  }

  @Override
  @Transient
  public void setId(Long aLong) {
    setApiId(aLong);
  }

  public String getRequestContext() {
    return requestContext;
  }

  public void setRequestContext(String requestContext) {
    this.requestContext = requestContext;
  }
}
