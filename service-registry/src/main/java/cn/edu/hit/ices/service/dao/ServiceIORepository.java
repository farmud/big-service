package cn.edu.hit.ices.service.dao;

import cn.edu.hit.ices.service.entity.ServiceIO;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ServiceIORepository extends JpaRepository<ServiceIO, Long> {

}
