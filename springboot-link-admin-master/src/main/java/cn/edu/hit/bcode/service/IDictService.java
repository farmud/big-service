package cn.edu.hit.bcode.service;

import java.util.List;

import cn.edu.hit.bcode.domain.auth.Dict;
import cn.edu.hit.core.web.mvc.JqGridPage;

public interface IDictService {

	JqGridPage<Dict> queryPage(Dict dict);

	List<Dict> queryByType(String type);

	boolean add(Dict dict);

	boolean update(Dict dict);

	boolean delete(Integer id);

}
