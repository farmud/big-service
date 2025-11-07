package cn.edu.hit.ices.solution.dao;

import cn.edu.hit.ices.solution.entity.ExternServiceStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ExternServiceStatusRepository extends JpaRepository<ExternServiceStatus, Long> {
}
