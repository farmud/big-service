package cn.edu.hit.ices.service.dao;

import cn.edu.hit.ices.service.entity.ServiceFeature;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface ServiceFeatureRepository extends JpaRepository<ServiceFeature,Long> {
    @Query(value = "select distinct s from ServiceFeature s \n" +
            "where s.name like %:name% \n" +
            "and s.textDescription like %:description% \n" +
            "")
    Page<ServiceFeature> queryWithConditions(@Param("name") String name,
                                             @Param("description")  String description,
//                                             @Param("category") String[] category,
//                                             @Param("category_size") long category_size,
                                             Pageable pageable);
}
