package cn.edu.hit.ices.service.dao;

import cn.edu.hit.ices.service.entity.ServiceApi;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ServiceApiRepository extends JpaRepository<ServiceApi, Long> {

}
