package cn.edu.hit.bcode.dao;

import java.util.List;

import cn.edu.hit.bcode.domain.auth.UserInfo;
import cn.edu.hit.bcode.domain.auth.UserRole;
import cn.edu.hit.core.web.mvc.JqGridPage;

public interface IUserDao {

	JqGridPage<UserInfo> selectPage(UserInfo user);

	UserInfo find(UserInfo user);

	List<UserInfo> findList(UserInfo user);

	UserInfo select(String id);

	int insert(UserInfo user);

	int[] insert(List<UserRole> list);

	int update(UserInfo user);

	int updateState(String uid,int state);

	int delete(UserInfo user);

	int delete(UserRole userRelationRole);

}
