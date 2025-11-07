package cn.edu.hit.bcode.domain.auth;

import cn.edu.hit.core.jdbc.annotation.Columns;
import cn.edu.hit.core.jdbc.annotation.Tables;

@Tables(table = "t_web_user_role")
public class UserRole {
	@Columns(column = "user_id")
	private String userId;
	@Columns(column = "role_id")
	private Integer roleId;

	public String getUserId() {
		return userId;
	}

	public void setUserId(String userId) {
		this.userId = userId;
	}

	public Integer getRoleId() {
		return roleId;
	}

	public void setRoleId(Integer roleId) {
		this.roleId = roleId;
	}

}
