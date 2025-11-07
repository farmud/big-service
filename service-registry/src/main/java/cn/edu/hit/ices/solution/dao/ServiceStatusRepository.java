package cn.edu.hit.ices.solution.dao;

import cn.edu.hit.ices.solution.entity.ServiceStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;


@Repository
public interface ServiceStatusRepository extends JpaRepository<ServiceStatus, Long> {

}
