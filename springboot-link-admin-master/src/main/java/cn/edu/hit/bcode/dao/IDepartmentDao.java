package cn.edu.hit.bcode.dao;

import java.util.List;

import cn.edu.hit.bcode.domain.auth.Department;

public interface IDepartmentDao {

	Department selectOne(Integer id);

	List<Department> findChild(Integer parentId);

	List<Department> selectAll();

	int insert(Department dept);

	int update(Department dept);
	
	int delete(Department dept);

}
