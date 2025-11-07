package cn.edu.hit.bcode.service;

import java.util.List;

import cn.edu.hit.common.exception.AuthException;
import cn.edu.hit.bcode.domain.auth.Role;
import cn.edu.hit.core.web.mvc.JqGridPage;

public interface IRoleService {

	JqGridPage<Role> queryPage(Role role);

	List<Role> queryAll() throws AuthException;

	List<Role> queryByUser(String userId) throws AuthException;

	Role query(Integer code) throws AuthException;

	boolean add(Role role) throws AuthException;

	boolean update(Role role) throws AuthException;

	boolean delete(Integer code) throws AuthException;

	boolean saveRelationDataScope(Role role);

	List<Integer> queryDataScope(Integer roleId);

}
