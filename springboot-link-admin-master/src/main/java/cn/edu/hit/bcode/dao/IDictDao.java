package cn.edu.hit.bcode.dao;

import java.util.List;

import cn.edu.hit.bcode.domain.auth.Dict;
import cn.edu.hit.core.web.mvc.JqGridPage;

public interface IDictDao {
	JqGridPage<Dict> selectPage(Dict dict);

	List<Dict> select(Dict dict);

	Dict select(Integer id);

	int insert(Dict dict);

	int update(Dict dict);

	int delete(Dict dict);

}
