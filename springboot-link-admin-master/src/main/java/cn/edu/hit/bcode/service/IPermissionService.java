package cn.edu.hit.bcode.service;

import java.util.List;

import cn.edu.hit.common.exception.AuthException;
import cn.edu.hit.bcode.domain.auth.Permission;

public interface IPermissionService {

	List<Permission> queryAll();

	List<Permission> queryByRole(Integer[] roleIds);

	Permission query(Integer code) throws AuthException;

	boolean add(Permission right) throws AuthException;

	boolean update(Permission right) throws AuthException;

	boolean delete(Integer code) throws AuthException;

}
