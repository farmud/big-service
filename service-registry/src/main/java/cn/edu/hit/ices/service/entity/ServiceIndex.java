package cn.edu.hit.ices.service.entity;

import com.fasterxml.jackson.annotation.JsonIdentityInfo;
import com.fasterxml.jackson.annotation.ObjectIdGenerators;

import javax.persistence.*;
import java.io.Serializable;

@Entity
@Table(name = "service_index")
@JsonIdentityInfo(generator = ObjectIdGenerators.IntSequenceGenerator.class)
public class ServiceIndex {
    @EmbeddedId
    private ServiceIndexId id;

    @ManyToOne
    @MapsId("serviceId")
    @JoinColumn(name="service_id")
    private Service service;

    @ManyToOne
    @MapsId("indexId")
    @JoinColumn(name="index_id")
    private QualityIndex qualityIndex;

    private Double value;

    @Embeddable
    public static class ServiceIndexId implements Serializable {
        private Long serviceId;
        private Long indexId;

        public Long getServiceId() {
            return serviceId;
        }

        public void setServiceId(Long serviceId) {
            this.serviceId = serviceId;
        }

        public Long getIndexId() {
            return indexId;
        }

        public void setIndexId(Long indexId) {
            this.indexId = indexId;
        }
    }

    public ServiceIndexId getId() {
        return id;
    }

    public void setId(ServiceIndexId id) {
        this.id = id;
    }

    public Service getService() {
        return service;
    }

    public void setService(Service service) {
        this.service = service;
    }

    public QualityIndex getQualityIndex() {
        return qualityIndex;
    }

    public void setQualityIndex(QualityIndex qualityIndex) {
        this.qualityIndex = qualityIndex;
    }

    public Double getValue() {
        return value;
    }

    public void setValue(Double value) {
        this.value = value;
    }
}
