package cn.edu.hit.bcode.service;


import org.springframework.web.multipart.MultipartFile;

import cn.edu.hit.bcode.domain.video.Video;
import cn.edu.hit.core.web.mvc.JqGridPage;

public interface IVideoService {

	JqGridPage<Video> queryPage(Video video);

    void upload(MultipartFile file);
    
    void view(String path);

	boolean delete(int id);


}
