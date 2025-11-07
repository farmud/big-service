package cn.edu.hit.ices.service.entity;

import com.fasterxml.jackson.annotation.JsonIdentityInfo;
import com.fasterxml.jackson.annotation.ObjectIdGenerators;

import javax.persistence.*;

@Entity
@Table(name = "service_provider")
@JsonIdentityInfo(generator = ObjectIdGenerators.IntSequenceGenerator.class)
public class ServiceProvider implements SoftDeletable<Long>{
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private Long providerId;
  private String name;
  private String location;
  @Column
  private boolean removed;
//  @Override
  public boolean getRemoved() {
    return removed;
  }
  @Override
  public void setRemoved(boolean removed) {
    this.removed = removed;
  }

  public Long getProviderId() {
    return providerId;
  }

  public void setProviderId(Long providerId) {
    this.providerId = providerId;
  }


  public String getName() {
    return name;
  }

  public void setName(String name) {
    this.name = name;
  }


  public String getLocation() {
    return location;
  }

  public void setLocation(String location) {
    this.location = location;
  }

  @Override
  @Transient
  public Long getId() {
    return providerId;
  }

  @Override
  @Transient
  public void setId(Long aLong) {
    providerId = aLong;
  }
}
