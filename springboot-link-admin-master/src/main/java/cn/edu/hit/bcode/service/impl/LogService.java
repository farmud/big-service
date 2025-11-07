package cn.edu.hit.bcode.service.impl;

import cn.edu.hit.common.exception.AuthException;
import cn.edu.hit.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import cn.edu.hit.bcode.dao.ILogDao;
import cn.edu.hit.bcode.domain.logs.BLog;
import cn.edu.hit.bcode.domain.logs.BLogVO;
import cn.edu.hit.bcode.service.ILogService;
import cn.edu.hit.common.utils.StringUtils;
import cn.edu.hit.core.web.mvc.JqGridPage;

@Service
public class LogService implements ILogService {
	@Autowired
	private ILogDao logDao;

	@Override
	public JqGridPage<BLog> queryPage(BLogVO vo) {
		if (vo == null) {
			throw new AuthException("参数不能为空");
		}
		if (StringUtils.isBlank(vo.getStarttime())
				|| StringUtils.isBlank(vo.getEndtime())) {
			throw new AuthException("请选择时间范围");
		}
		if (DateUtils.differentDays(
				DateUtils.formatDateTime(vo.getStarttime()),
				DateUtils.formatDateTime(vo.getEndtime())) > 1
				|| DateUtils.differentDays(
						DateUtils.formatDateTime(vo.getStarttime()),
						DateUtils.formatDateTime(vo.getEndtime())) < 0) {
			throw new AuthException("时间范围不能大于一天");
		}
		return logDao.selectPage(vo);
	}

}
