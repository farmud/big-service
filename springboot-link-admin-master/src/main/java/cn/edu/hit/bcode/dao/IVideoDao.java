package cn.edu.hit.bcode.dao;


import cn.edu.hit.bcode.domain.video.Video;
import cn.edu.hit.core.web.mvc.JqGridPage;

public interface IVideoDao {
	JqGridPage<Video> selectPage(Video video);
	
	Video select(Video video);

	int insert(Video video);

	int delete(Video video);

	

}
