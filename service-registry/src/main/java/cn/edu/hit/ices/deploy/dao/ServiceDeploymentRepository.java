package cn.edu.hit.ices.deploy.dao;

import cn.edu.hit.ices.deploy.entity.ServiceDeployment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ServiceDeploymentRepository extends JpaRepository<ServiceDeployment, Long> {

}
