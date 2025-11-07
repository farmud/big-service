package cn.edu.hit.ices.service.entity;

import javax.persistence.Column;
import javax.persistence.Embeddable;
import java.io.Serializable;
import java.util.Objects;

@Embeddable
public class ServiceRoleId implements Serializable {
    @Column(name = "service_id")
    Long serviceId;
    @Column(length = 30)
    String name;

    public Long getServiceId() {
        return serviceId;
    }

    public void setServiceId(Long serviceId) {
        this.serviceId = serviceId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof ServiceRoleId)) return false;
        ServiceRoleId that = (ServiceRoleId) o;
        return Objects.equals(serviceId, that.serviceId) &&
                Objects.equals(name, that.name);
    }

    @Override
    public int hashCode() {
        return Objects.hash(serviceId, name);
    }
}
