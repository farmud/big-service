package cn.edu.hit.ices.service.entity;

import cn.edu.hit.ices.deploy.entity.ServiceDeployment;
import com.fasterxml.jackson.annotation.JsonIdentityInfo;
import com.fasterxml.jackson.annotation.ObjectIdGenerators;
import org.springframework.data.annotation.CreatedDate;

import javax.persistence.*;
import java.util.*;
import java.util.stream.Collectors;

@Entity
@Table(name = "service")
@JsonIdentityInfo(generator = ObjectIdGenerators.IntSequenceGenerator.class)
public class Service implements SoftDeletable<Long>{
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  @Column(name = "service_id")
  private Long serviceId;
  private String serviceName;

  @ManyToMany(fetch = FetchType.EAGER)
  @JoinTable(name = "service_feature_mapping",
          joinColumns = @JoinColumn(name = "service_id",referencedColumnName = "service_id"),
          inverseJoinColumns = @JoinColumn(name = "feature_id", referencedColumnName = "feature_id")
  )
  private Set<ServiceFeature> features =new HashSet<>();

  @OneToMany(fetch = FetchType.EAGER,mappedBy = "service", cascade = CascadeType.ALL, orphanRemoval = true)
  private Set<ServiceCategoryMapping> categoryMappings = new HashSet<>();

  @Enumerated(value = EnumType.STRING)
  private ServiceType serviceType;

  @ManyToOne(fetch = FetchType.EAGER)
  @JoinColumn(name = "provider_id")
  private ServiceProvider provider;

  private String textDescription;

  private String version;
  private String servicePath;

  private String region;
  //cron表达式；持续时间
  // corn从左到右（用空格隔开）：秒 分 小时 月份中的日期 月份 星期中的日期 年份
  // eg. 0 0 8 * * 1-5 ; 4 hours    表示周一到周五的8:00-12:00  多条用回车分割
  private String workTime;


  @Temporal(TemporalType.TIMESTAMP)
  @CreatedDate
  private Date createTimestamp;

  private boolean removed;

  @OneToOne(mappedBy = "service", cascade = CascadeType.ALL)
  private ServiceDeployment deployment;

  @OneToMany(
          mappedBy = "service",
          cascade = CascadeType.ALL,
          orphanRemoval = true,
          fetch = FetchType.EAGER
  )
  private List<ServiceRole> roles = new ArrayList<>();

  @OneToMany(
          mappedBy = "service",
          cascade = CascadeType.ALL,
          orphanRemoval = true,
          fetch = FetchType.EAGER
  )
  private Set<ServiceIndex> serviceIndices = new HashSet<>();

  @OneToMany(
          mappedBy = "service",
          cascade = CascadeType.ALL,
          orphanRemoval = true,
          fetch = FetchType.EAGER
  )
  private Set<ServiceApi> apis = new HashSet<>();
//  @Transient
  public Long getServiceId() {
    return serviceId;
  }

//  @Transient
  public void setServiceId(Long serviceId) {
    this.serviceId = serviceId;
  }

  public String getServiceName() {
    return serviceName;
  }

  public void setServiceName(String serviceName) {
    this.serviceName = serviceName;
  }

  @Transient
  public Set<ServiceCategory> getCategories() {
    return this.categoryMappings.stream()
            .map(ServiceCategoryMapping::getCategory)
            .collect(Collectors.toSet());
  }

  public List<ServiceRole> getRoles() {
    return roles;
  }

  public void setRoles(List<ServiceRole> roles) {
    this.roles = roles;
  }

  public ServiceProvider getProvider() {
    return provider;
  }

  public void setProvider(ServiceProvider provider) {
    this.provider = provider;
  }

  public String getTextDescription() {
    return textDescription;
  }

  public void setTextDescription(String textDescription) {
    this.textDescription = textDescription;
  }

  public ServiceType getServiceType() {
    return serviceType;
  }

  public void setServiceType(ServiceType serviceType) {
    this.serviceType = serviceType;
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

  public String getServicePath() {
    return servicePath;
  }

  public void setServicePath(String servicePath) {
    this.servicePath = servicePath;
  }

  //  @Override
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
    return serviceId;
  }

  @Override
  @Transient
  public void setId(Long o) {
      serviceId = o;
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

  public Set<ServiceCategoryMapping> getCategoryMappings() {
    return categoryMappings;
  }

  public void setCategoryMappings(Set<ServiceCategoryMapping> categoryMappings) {
    this.categoryMappings = categoryMappings;
  }

  public Set<ServiceFeature> getFeatures() {
    return features;
  }

  public void setFeatures(Set<ServiceFeature> features) {
    this.features = features;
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

  public Set<ServiceIndex> getServiceIndices() {
    return serviceIndices;
  }

  public void setServiceIndices(Set<ServiceIndex> serviceIndices) {
    this.serviceIndices = serviceIndices;
  }
}
