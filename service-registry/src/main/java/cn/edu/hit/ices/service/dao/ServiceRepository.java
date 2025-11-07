package cn.edu.hit.ices.service.dao;

import cn.edu.hit.ices.service.entity.Service;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;


@Repository
public interface ServiceRepository extends JpaRepository<Service, Long> {
    /**
     *
     * @param name
     * @param description
     * @param provider
     * @param category
     * @param category_size
     * @param pageable
     * @return
     * 这两个queryWithConditions方法原来是join 数据库做的是inner join，没有领域的服务会不显示
     */
    @Query(value = "select distinct s from Service s left join s.categoryMappings c \n" +
            "where s.removed=false and s.serviceName like %:name% \n" +
            "and s.textDescription like %:description% \n" +
            "and s.provider.name like %:provider% \n" +
            "and c.category.catelogyName in (:category) \n" +
            "group by s \n" +
            "having count(c)=:category_size ")
    Page<Service> queryWithConditions(@Param("name") String name,
                                      @Param("description")  String description,
                                      @Param("provider")  String provider,
                                      @Param("category") String[] category,
                                      @Param("category_size") long category_size,
                                      Pageable pageable);

    @Query(value = "select distinct s from Service s left join s.categoryMappings c \n" +
            "where s.removed=false and s.serviceName like %:name% \n" +
            "and s.textDescription like %:description% \n" +
            "and s.provider.name like %:provider% \n" +
            "group by s")
    Page<Service> queryWithConditions2(@Param("name") String name,
                                      @Param("description")  String description,
                                      @Param("provider")  String provider,
                                      Pageable pageable);
}
