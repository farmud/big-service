package cn.edu.hit.ices.service.controller;

import cn.edu.hit.ices.service.dao.UserTokenRepository;
import cn.edu.hit.ices.service.entity.ServiceProvider;
import cn.edu.hit.ices.service.entity.UserGroup;
import cn.edu.hit.ices.service.entity.UserInfo;
import cn.edu.hit.ices.service.dao.UserGroupRepository;
import cn.edu.hit.ices.service.dao.UserInfoRepository;
import cn.edu.hit.ices.service.entity.UserToken;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.*;
import org.springframework.web.bind.annotation.*;

import javax.transaction.Transactional;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import static cn.edu.hit.ices.utils.DBUtils.*;

@RestController
public class UserController {
    @Autowired
    private UserInfoRepository userInfoRepository;
    @Autowired
    private UserGroupRepository groupRepository;

    @CrossOrigin
    @RequestMapping(value="/user/{id}",method= RequestMethod.GET)
    public UserInfo getUserById(@PathVariable("id")String id){
        return getById(id,userInfoRepository);
    }

    @CrossOrigin
    @RequestMapping(value="/user/list",method= RequestMethod.GET)
    public List<UserInfo> listUsers(){
        return userInfoRepository.findAll();
    }

    @CrossOrigin @RequestMapping(value="/group/{id}",method= RequestMethod.GET)
    public UserGroup getUserGroupById(@PathVariable("id")String id){
        return getById(id,groupRepository);
    }

    @CrossOrigin @RequestMapping(value="/group/list",method= RequestMethod.GET)
    public List<UserGroup> listUserGroup(){
        return groupRepository.findAll();
    }

    @CrossOrigin @RequestMapping(value="/group/query",method= RequestMethod.GET)
    public Page<UserGroup> queryUserGroup(@RequestParam(value = "name",defaultValue = "") String name,
                                          @RequestParam(value = "page",defaultValue = "0") int page,
                                          @RequestParam(value = "limit",defaultValue = "10")int limit){
        if (page<0){
            page=0;
        }
        if (limit<=0){
            limit=10;
        }
        UserGroup group = new UserGroup();
        group.setGroupName(name);
        Example<UserGroup> example = Example.of(group,
                ExampleMatcher.matching().withStringMatcher(
                        ExampleMatcher.StringMatcher.CONTAINING));

        return groupRepository.findAll(example, PageRequest.of(page,limit));
    }

    @CrossOrigin @RequestMapping(value="/group/create",method= RequestMethod.POST)
    public UserGroup addUserGroup(@RequestBody UserGroup context){
        return groupRepository.save(context);
    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value="/group/update/{id}",method= RequestMethod.POST)
    public UserGroup updateUserGroup(@PathVariable("id")String id,@RequestBody UserGroup context){
        context.setGroupName(id);
        return groupRepository.save(context);
    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value="/group/{id}",method= RequestMethod.DELETE)
    public boolean deleteUserGroup(@PathVariable("id")String id){
        groupRepository.deleteById(id);
        return true;
    }

    @Autowired
    UserTokenRepository userTokenRepository;

    @Transactional
    @CrossOrigin
    @RequestMapping(value="/userToken/set/{uid}/{providerId}/{token}",method= RequestMethod.GET)
    public UserToken.UserTokenVO setUserToken(@PathVariable("uid") String uid, @PathVariable("providerId")Long providerId, @PathVariable("token")String token){
        UserToken.UserTokenId userTokenId = new UserToken.UserTokenId(uid,providerId);
        Optional<UserToken> optional = userTokenRepository.findById(userTokenId);
        UserToken userToken;
        if (optional.isPresent()){ //更新
            userToken = optional.get();
        }else { //创建
            userToken = new UserToken();
            userToken.setId(userTokenId);
            ServiceProvider provider = new ServiceProvider();
            provider.setProviderId(providerId);
            UserInfo userInfo = new UserInfo();
            userInfo.setUid(uid);
            userToken.setProvider(provider);
            userToken.setUserInfo(userInfo);
        }
        userToken.setToken(token);
        userTokenRepository.save(userToken);
        return userToken.asUserTokenVO();
    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value="/userToken/query/{uid}",method= RequestMethod.GET)
    public List<UserToken.UserTokenVO> queryUsrToken(@PathVariable("uid") String uid){
        UserInfo userInfo = new UserInfo();
        userInfo.setUid(uid);
        return userTokenRepository.queryByUserInfo(userInfo)
                .stream()
                .map(UserToken::asUserTokenVO)
                .collect(Collectors.toList());
    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value="/userToken/{uid}/{providerId}",method= RequestMethod.DELETE)
    public boolean deleteUserToken(@PathVariable("uid") String uid, @PathVariable("providerId")Long providerId){
        UserToken.UserTokenId userTokenId = new UserToken.UserTokenId(uid,providerId);
        userTokenRepository.deleteById(userTokenId);
        return true;
    }

    //TODO 在服务调用部分（不是当前文件），上下文信息中根据服务来源，自动附加token
}
