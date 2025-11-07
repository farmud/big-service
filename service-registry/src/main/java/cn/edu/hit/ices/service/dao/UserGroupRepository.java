package cn.edu.hit.ices.service.dao;

import cn.edu.hit.ices.service.entity.Service;
import cn.edu.hit.ices.service.entity.UserGroup;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface UserGroupRepository extends JpaRepository<UserGroup, String> {
    @Query(value = "select ug from UserGroup ug join ug.users u \n" +
            "where u.uid=:uid")
    List<UserGroup> queryByUserId(@Param("uid") String uid);
}
