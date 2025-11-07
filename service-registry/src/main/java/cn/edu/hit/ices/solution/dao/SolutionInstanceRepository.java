package cn.edu.hit.ices.solution.dao;

import cn.edu.hit.ices.service.entity.Service;
import cn.edu.hit.ices.solution.entity.ServiceSolution;
import cn.edu.hit.ices.solution.entity.SolutionInstance;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;


@Repository
public interface SolutionInstanceRepository extends JpaRepository<SolutionInstance, Long> {
    @Query(value = "select distinct s from SolutionInstance s join s.solution c where c.state='RUNNING' ")
    List<SolutionInstance> queryAllRunningSolution();
    List<SolutionInstance> queryAllBySolution(ServiceSolution serviceSolution);

//    @Query(value = "select s from SolutionInstance s where s.processId=:processId ")
//    SolutionInstance getByProcessId(@Param("processId") String processId);
}
