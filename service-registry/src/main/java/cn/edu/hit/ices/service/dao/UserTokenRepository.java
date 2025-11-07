package cn.edu.hit.ices.service.dao;

import cn.edu.hit.ices.service.entity.UserInfo;
import cn.edu.hit.ices.service.entity.UserToken;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface UserTokenRepository extends JpaRepository<UserToken, UserToken.UserTokenId> {
    List<UserToken> queryByUserInfo(UserInfo userInfo);
}
