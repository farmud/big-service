package cn.edu.hit.bcode.service;

import cn.edu.hit.bcode.domain.logs.BLog;
import cn.edu.hit.bcode.domain.logs.BLogVO;
import cn.edu.hit.core.web.mvc.JqGridPage;



public interface ILogService {

	JqGridPage<BLog> queryPage(BLogVO vo);
}
