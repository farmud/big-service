package cn.edu.hit.bcode.service;

import cn.edu.hit.bcode.domain.auth.LoginVO;
import cn.edu.hit.bcode.domain.auth.ModifyPwdVO;
import cn.edu.hit.bcode.domain.auth.UserInfo;
import cn.edu.hit.bcode.domain.auth.UserInfoVO;
import cn.edu.hit.core.web.mvc.JqGridPage;

public interface IUserService {

	JqGridPage<UserInfo> queryPage(UserInfo user);

	String login(LoginVO vo);

	UserInfo info();

	UserInfo getMenuesByRoleId(Integer id);

	UserInfo find(String uid);

	UserInfo find(UserInfo user);

	void modifyPwd(ModifyPwdVO vo);

	boolean add(UserInfoVO vo);

	boolean update(UserInfoVO vo);

	boolean delete(String uid);

	boolean updateState(UserInfoVO vo);

}
