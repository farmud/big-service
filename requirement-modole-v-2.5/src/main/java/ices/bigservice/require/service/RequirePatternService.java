package ices.bigservice.require.service;

import ices.bigservice.require.bean.request.RequirePattern;
import ices.bigservice.require.dao.RequirePatternDao;
import ices.bigservice.require.domain.Require;
import ices.bigservice.require.domain.RequirePatternInfo;
import ices.bigservice.require.mapper.RequirePatternMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

@Service
@Transactional
public class RequirePatternService {
    public static final Logger logger = LoggerFactory.getLogger(RequirePatternService.class);
    @Autowired
    private RequirePatternMapper requirePatternMapper;

    @Autowired
    private RequirePatternDao requirePatternDao;

    @Value("${ios.id}")
    private String nodeId;
    /**
     * 根据模式的hash判断该模式是否之前曾经已经保存过
     *
     * @param md5 待插入模式的hash
     * @return 如果有则返回模式的id，否则-1
     */
    public int searchSameRP(String md5) {
        Integer rpId = requirePatternMapper.searchRequireByMd5(md5);
        return rpId == null ? -1 : rpId;
    }

    // 更新某rp的信息
    public String updateRPInfo(RequirePatternInfo info) {
        RequirePatternDao.relatedRpsCache.clear();
        requirePatternMapper.updateMineRpInfo(info);
        return "success";
    }

    // 新增rp
    public Integer insertRP(RequirePattern requirePattern) {
        RequirePatternDao.relatedRpsCache.clear();
//        requirePattern.getInfo().setFrequency(0);
        Date now = new Date();
        requirePattern.getInfo().setTimestamp(now);
        if (requirePattern.getInfo().getFresh() == null) {
            requirePattern.getInfo().setFresh(now);
        }
        long hash = 0;
        for (Require re : requirePattern.getData()) {
            hash += re.hash();
        }
        requirePattern.getInfo().setMd5("" + hash);
        requirePatternMapper.insertRPInfo(requirePattern.getInfo());
        int rpId = requirePattern.getInfo().getRpId();
        List<Integer> goalIds = requirePatternDao.insertRp(requirePattern.getData(), rpId, nodeId);
        for (Integer goalId : goalIds) {
            requirePatternMapper.insertRpGoal(rpId, goalId);
        }
        return rpId;
    }

    public List<RequirePattern> getAllRps() {
        return requirePatternDao.getAllRps();
    }

    // 更新rp
    public String updateRp(RequirePattern requirePattern, int rpId) {
        RequirePatternDao.relatedRpsCache.clear();
        long hash = 0;
        for (Require re : requirePattern.getData()) {
            hash += re.hash();
        }
        requirePattern.getInfo().setMd5("" + hash);
        requirePatternMapper.updateRpInfo(requirePattern.getInfo(), rpId);
        requirePatternMapper.deleteRpGoalMap(rpId);
        requirePatternDao.deleteRp(rpId, nodeId);
        List<Integer> goalIds = requirePatternDao.insertRp(requirePattern.getData(), rpId, nodeId);
        for (Integer goalId : goalIds) {
            requirePatternMapper.insertRpGoal(rpId, goalId);
        }
        return "success";
    }
}
