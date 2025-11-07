package ices.bigservice.require.dao;

import ices.bigservice.require.bean.request.RequirePattern;
import ices.bigservice.require.domain.Goal;
import ices.bigservice.require.domain.Require;
import ices.bigservice.require.domain.RequirePatternInfo;
import ices.bigservice.require.mapper.GoalMapper;
import ices.bigservice.require.mapper.RequirePatternMapper;
import ices.bigservice.require.mapper.RestrictMapper;
import ices.bigservice.require.utils.TreeParam;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.*;

/**
 * 需求模式操作
 */
@Repository
public class RequirePatternDao extends GoalBaseDao {

    @Autowired
    private GoalMapper goalMapper;

    @Autowired
    private RestrictMapper restrictMapper;

    @Autowired
    private RequirePatternMapper requirePatternMapper;

    //    TODO 相关rp cache 在大服务平台中需要删除
    public static final Map<String, List<RequirePattern>> relatedRpsCache = new HashMap<>();

    /**
     * 获取与需求有关的需求模式
     *todo gym|有点死板，必须content相等才相关
     * @param require 需求
     * @return 需求模式集合
     */

    public Map<String, List<RequirePattern>> getRelatedRps(Require require) {
        Queue<Require> queue = new LinkedList<>();
        queue.offer(require);
        Map<String, List<RequirePattern>> res = new HashMap<>();
        while (queue.size() > 0) {
            Require req = queue.poll();
            String content = req.getGoal().getContent();
            if (!relatedRpsCache.containsKey(content)) {
                List<RequirePattern> r = searchRpByRoot(req.getGoal().getContent());
                relatedRpsCache.put(content, r == null ? new ArrayList<>() : r);
            }
            res.put(req.getGoal().getContent(), relatedRpsCache.get(content));
            for (Require child : req.getChildren()) {
                queue.offer(child);
            }
        }
        return res;
    }
//    public List<RequirePattern> getRelatedRps(Require require) {
//        Queue<Require> queue = new LinkedList<>();
//        queue.offer(require);
//        Set<RequirePattern> res = new HashSet<>();
//        Cloner cloner = new Cloner();
//        while (queue.size() > 0) {
//            Require req = queue.poll();
//            String content = req.getGoal().getContent();
//            if (!relatedRpsCache.containsKey(content)) {
//                List<RequirePattern> relatedRp = new ArrayList<>();
//                for (RequirePattern selectRp : searchRpByContext(req.getGoal().getContent())) {
//                    RequirePattern cloneRp = cloner.deepClone(selectRp);
//                    if (!rpMap.containsKey(cloneRp.getInfo().getRpId())) {
//                        rpMap.put(cloneRp.getInfo().getRpId(), cloneRp);
//                    }
//                    relatedRp.add(rpMap.get(cloneRp.getInfo().getRpId()));
//                }
//                relatedRpsCache.put(content, relatedRp);
//            }
//            res.addAll(relatedRpsCache.get(content));
//            for (Require child : req.getChildren()) {
//                queue.offer(child);
//            }
//        }
//        return new ArrayList<>(res);
//    }

    /**
     * 搜索根节点为content的RP
     *
     * @param content 意图内容
     * @return 相关需求模式
     */
    private List<RequirePattern> searchRpByRoot(String content) {
        List<RequirePatternInfo> infos = new ArrayList<>();
        List<Integer> rpIds = goalMapper.getRpIdByRootContent(content);
        for (int rpId : rpIds) {
            infos.add(requirePatternMapper.getInfoByRpId(rpId));
        }
        return getRpByInfos(infos);
    }

    /**
     * 搜索content中包含detail的模式
     *
     * @param detail 待搜索信息
     * @return 相关需求模式
     */
    public List<RequirePattern> searchRpByContext(String detail) {
        List<RequirePatternInfo> infos = new ArrayList<>();
        List<Integer> rpIds = goalMapper.getRpIdByDetail("%" + detail + "%");
        for (int rpId : rpIds) {
            infos.add(requirePatternMapper.getInfoByRpId(rpId));
        }
        return getRpByInfos(infos);
    }

    // 获取所有需求模式
    public List<RequirePattern> getAllRps() {
        List<RequirePatternInfo> infos = requirePatternMapper.getAllInfo();
        return getRpByInfos(infos);
    }

    // 根据需求模式信息查找rp
    public List<RequirePattern> getRpByInfos(List<RequirePatternInfo> infos) {
        List<RequirePattern> rps = new ArrayList<>();
        for (RequirePatternInfo info : infos) {
            RequirePattern rp = new RequirePattern();
            rp.setInfo(info);
            rp.setData(getGoalByRequireIdRpId(TreeParam.RP_REQUIRE_ID, info.getRpId(), nodeId));
            rps.add(rp);
        }
        return rps;
    }

    // 新增rp
    public List<Integer> insertRp(List<Require> rpDate, int rpId, String nodeId) {
        return insertGoal(new HashMap<>(), rpDate, TreeParam.ROOT_NODE_PARENT_ID, TreeParam.RP_REQUIRE_ID, rpId, nodeId);
    }

    // 删除rp
    public void deleteRp(int rpId, String nodeId) {
        Set<Integer> goalIds = goalMapper.getGoalIdsByRpId(rpId);
        restrictMapper.deleteRestrictsByIds(goalIds, nodeId);
        goalMapper.deleteRpById(rpId);
    }

    /**
     * 增加使用到的rp的使用频率
     *
     * @param rpIds 使用到的rp集合
     */
    public void frequencyIncrease(Set<Integer> rpIds) {
        if (rpIds != null && rpIds.size() != 0) {
            requirePatternMapper.frequencyIncrease(rpIds);
        }
    }
}
