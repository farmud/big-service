package cn.edu.hit.ices.service.dao;

import cn.edu.hit.ices.service.entity.QualityIndex;
import cn.edu.hit.ices.service.entity.ServiceIndex;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface QualityIndexRepository extends JpaRepository<QualityIndex, Long> {

}
