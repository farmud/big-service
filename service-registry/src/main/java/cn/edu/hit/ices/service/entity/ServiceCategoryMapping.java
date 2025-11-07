package cn.edu.hit.ices.service.entity;

import javax.persistence.*;
import java.io.Serializable;
import java.util.Objects;

@Entity
@Table(name = "service_category_mapping")
public class ServiceCategoryMapping implements Serializable {
    @EmbeddedId
    private ServiceCategoryMappingId id;
    private Boolean fullLink;

    @ManyToOne
    @MapsId("serviceId")
    @JoinColumn(name="service_id")
    private Service service;

    @ManyToOne
    @MapsId("categoryId")
    @JoinColumn(name = "category_id")
    private ServiceCategory category;

    public ServiceCategoryMappingId getId() {
        return id;
    }

    public void setId(ServiceCategoryMappingId id) {
        this.id = id;
    }

    public Boolean getFullLink() {
        return fullLink;
    }

    public void setFullLink(Boolean fullLink) {
        this.fullLink = fullLink;
    }

    public Service getService() {
        return service;
    }

    public void setService(Service service) {
        this.service = service;
    }

    public ServiceCategory getCategory() {
        return category;
    }

    public void setCategory(ServiceCategory category) {
        this.category = category;
    }

    @Embeddable
    public static class ServiceCategoryMappingId implements Serializable{
        @Column(name = "service_id")
        private Long serviceId;
        @Column(name = "category_id")
        private Long categoryId;

        public Long getServiceId() {
            return serviceId;
        }

        public void setServiceId(Long serviceId) {
            this.serviceId = serviceId;
        }

        public Long getCategoryId() {
            return categoryId;
        }

        public void setCategoryId(Long categoryId) {
            this.categoryId = categoryId;
        }
    }
}
