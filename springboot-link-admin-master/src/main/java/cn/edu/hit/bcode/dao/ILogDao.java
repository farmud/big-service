package cn.edu.hit.bcode.dao;

import cn.edu.hit.bcode.domain.logs.BLogVO;
import cn.edu.hit.bcode.domain.logs.BLog;
import cn.edu.hit.core.web.mvc.JqGridPage;

public interface ILogDao {

	JqGridPage<BLog> selectPage(BLogVO log);

	int insert(BLog log);

}
