package cn.edu.hit.common;

import java.util.concurrent.TimeUnit;

import cn.edu.hit.common.utils.HttpUtils;
import cn.edu.hit.common.utils.StringUtils;
import com.alibaba.fastjson.JSONObject;
import cn.edu.hit.bcode.domain.auth.UserInfo;
import cn.edu.hit.core.redis.RedisUtils;
import cn.edu.hit.core.web.session.CookieContext;

/**
 * 
 * @ClassName: GlobalUser
 * @Description: TODO(这里用一句话描述这个类的作用)
 * @author 252956
 * @date 2019年10月21日 下午4:52:13
 *
 */
public class GlobalUser {

	public final static Integer user_enable = 1;// 正常
	public final static Integer user_unable = 0;// 禁用

	private static final String USER_INFO = "user_info_";

	/**
	 * set user informateion to redis
	 * 
	 * @param userInfoContext
	 */
	public static void setUserInfo(UserInfo userInfo) {
		if (userInfo == null) {
			return;
		}
		RedisUtils.getRedis().set(USER_INFO + "" + userInfo.getToken(),
				JSONObject.toJSONString(userInfo), 90, TimeUnit.DAYS);
	}

	/**
	 * get user information to redis
	 * 
	 * @param token
	 * @return
	 */
	public static UserInfo getUserInfo() {
		String token = getToken();
		if (StringUtils.isBlank(token)) {
			return null;
		}
		UserInfo userInfo = null;
		String str = RedisUtils.getRedis().get(USER_INFO + "" + token);
		if (StringUtils.isBlank(str)) {
			return null;
		}
		userInfo = JSONObject.parseObject(str, UserInfo.class);

		return userInfo;
	}

	public static void destroyUser() {
		RedisUtils.getRedis().delete(USER_INFO + "" + getToken());
	}

	public static String getToken() {
		String token = HttpUtils.getRequest().getHeader(AppContext.TOKEN);
		if (StringUtils.isBlank(token)) {
			token = CookieContext.get(AppContext.TOKEN);
		}
		return token;
	}

}
