package cn.edu.hit.ices.service.dao;

import cn.edu.hit.ices.service.entity.ServiceRole;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ServiceRoleRepository extends JpaRepository<ServiceRole, Long> {

}
