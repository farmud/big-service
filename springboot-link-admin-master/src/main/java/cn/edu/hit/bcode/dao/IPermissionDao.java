package cn.edu.hit.bcode.dao;

import java.util.List;

import cn.edu.hit.bcode.domain.auth.Permission;

public interface IPermissionDao {
	Permission select(Integer id);

	List<Permission> selectAll();

	List<Permission> selectByRole(Integer[] roleIds);

	List<Permission> find(Permission right);

	List<Permission> findChild(Integer parentCode);

	int insert(Permission right);

	int update(Permission right);

	int delete(Permission right);

}
