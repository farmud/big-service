package cn.edu.hit.ices.solution.dao;

import cn.edu.hit.ices.solution.entity.ServiceSolution;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;


@Repository
public interface ServiceSolutionRepository extends JpaRepository<ServiceSolution, Long> {

}
