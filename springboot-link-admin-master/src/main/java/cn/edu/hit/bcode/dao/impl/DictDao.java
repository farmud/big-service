package cn.edu.hit.bcode.dao.impl;

import java.util.List;

import cn.edu.hit.common.utils.StringUtils;
import org.springframework.stereotype.Repository;

import cn.edu.hit.bcode.dao.IDictDao;
import cn.edu.hit.bcode.domain.auth.Dict;
import cn.edu.hit.core.jdbc.BaseDaoImpl;
import cn.edu.hit.core.web.mvc.JqGridPage;

@Repository
public class DictDao extends BaseDaoImpl implements IDictDao {
	@Override
	public JqGridPage<Dict> selectPage(Dict dict) {
		List<Dict> list = super.select(
				getSqlPageHandle().handlerPagingSQL(pageSql(dict, 0),
						dict.getPage(), dict.getLimit()), null, Dict.class);
		int count = super.jdbcTemplate.queryForObject(pageSql(dict, 1), null,
				Integer.class);
		JqGridPage<Dict> page = new JqGridPage<Dict>(list, count,
				dict.getLimit(), dict.getPage());
		return page;
	}

	private String pageSql(Dict dict, int type) {
		StringBuilder sql = new StringBuilder();
		if (type == 0) {
			sql.append("select * from t_web_dict");
		} else {
			sql.append("select count(*) from t_web_dict");
		}
		sql.append(" where 1=1");

		if (StringUtils.isNotBlank(dict.getData_type())) {
			sql.append(" or data_type like '%").append(
					dict.getData_type().trim() + "%' ");
			sql.append(" or data_key like '%").append(
					dict.getData_type().trim() + "%' ");
			sql.append(" or data_value like '%").append(
					dict.getData_type().trim() + "%' ");
		}
		if (type == 0) {
			if (StringUtils.isNotBlank(dict.getSidx())) {
				if ((dict.getSord().trim().equalsIgnoreCase("asc"))) {
					sql.append(" order by " + dict.getSidx().split(" ")[0]
							+ " asc");
				} else {
					sql.append(" order by " + dict.getSidx().split(" ")[0]
							+ " desc");
				}
			} else {
				sql.append(" order by id desc");
			}
		}
		return sql.toString();
	}

	@Override
	public List<Dict> select(Dict dict) {
		return super.select(dict);
	}

	@Override
	public int insert(Dict dict) {
		return super.insert(dict);
	}

	@Override
	public int update(Dict dict) {
		return super.update(dict);
	}

	@Override
	public int delete(Dict dict) {
		return super.delete(dict);
	}

	@Override
	public Dict select(Integer id) {
		return super.selectById(id, Dict.class);
	}

}
