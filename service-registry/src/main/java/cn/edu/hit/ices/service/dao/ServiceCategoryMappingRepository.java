package cn.edu.hit.ices.service.dao;

import cn.edu.hit.ices.service.entity.ServiceCategoryMapping;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ServiceCategoryMappingRepository extends JpaRepository<ServiceCategoryMapping, ServiceCategoryMapping.ServiceCategoryMappingId> {

}
