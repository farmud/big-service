package cn.edu.hit.ices.service.entity;

import com.fasterxml.jackson.annotation.JsonIdentityInfo;

import com.fasterxml.jackson.annotation.ObjectIdGenerators;
import org.hibernate.annotations.Where;

import javax.persistence.*;
import java.util.HashSet;
import java.util.Set;

@Entity
@Table(name = "service_category")
@JsonIdentityInfo(generator = ObjectIdGenerators.IntSequenceGenerator.class)
public class ServiceCategory implements SoftDeletable<Long>{
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  @Column(name = "category_id")
  private Long catelogyId;

  @ManyToOne
  @JoinColumn(name="parent_id")
  private ServiceCategory parent;

  @OneToMany(cascade=CascadeType.ALL,fetch=FetchType.EAGER)
  @JoinColumn(name="parent_id")
  @Where(clause = "removed=false")
  private Set<ServiceCategory> children = new HashSet<>();

  private String catelogyName;
  private String description;
  private boolean removed;
//  @Override
  public boolean getRemoved() {
    return removed;
  }
  @Override
  public void setRemoved(boolean removed) {
    this.removed = removed;
  }

  public Long getCatelogyId() {
    return catelogyId;
  }

  public void setCatelogyId(Long catelogyId) {
    this.catelogyId = catelogyId;
  }


  public String getCatelogyName() {
    return catelogyName;
  }

  public void setCatelogyName(String catelogyName) {
    this.catelogyName = catelogyName;
  }


  public String getDescription() {
    return description;
  }

  public void setDescription(String description) {
    this.description = description;
  }

  @Override
  @Transient
  public Long getId() {
    return catelogyId;
  }

  @Override
  @Transient
  public void setId(Long aLong) {
    catelogyId = aLong;
  }

  public ServiceCategory getParent() {
    return parent;
  }

  public void setParent(ServiceCategory parent) {
    this.parent = parent;
  }

  public Set<ServiceCategory> getChildren() {
    return children;
  }

  public void setChildren(Set<ServiceCategory> children) {
    this.children = children;
  }
}
