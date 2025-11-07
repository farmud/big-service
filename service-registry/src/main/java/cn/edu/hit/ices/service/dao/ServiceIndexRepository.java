package cn.edu.hit.ices.service.dao;

import cn.edu.hit.ices.service.entity.ServiceIndex;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface ServiceIndexRepository extends JpaRepository<ServiceIndex, ServiceIndex.ServiceIndexId> {
    @Query(value = "select distinct s from ServiceIndex s join s.service f where f.serviceId=:serviceId ")
    Page<ServiceIndex> queryByService(@Param("serviceId") long serviceId, Pageable pageable);

    @Query(value = "select distinct s from ServiceIndex s join s.qualityIndex f where f.indexId=:indexId ")
    Page<ServiceIndex> queryByIndex(@Param("indexId") long indexId, Pageable pageable);
}
