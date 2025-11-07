package ices.bigservice.require.dao;

import ices.bigservice.require.domain.Goal;
import ices.bigservice.require.domain.OptTarget;
import ices.bigservice.require.domain.Require;
import ices.bigservice.require.domain.Restrict;
import ices.bigservice.require.mapper.GoalMapper;
import ices.bigservice.require.mapper.OptTargetMapper;
import ices.bigservice.require.mapper.RestrictMapper;
import ices.bigservice.require.utils.TreeParam;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Repository;

import java.util.*;

/**
 * 有关意图树操作的基类
 */
@Repository
public class GoalBaseDao {

    @Autowired
    protected GoalMapper goalMapper;
    @Autowired
    protected RestrictMapper restrictMapper;
    @Autowired
    protected OptTargetMapper targetMapper;

    @Value("${ios.id}")
    protected String nodeId;



    /**
     * 根据requireId rpId，从数据库中找到所有数据，之后组合出意图树
     *
     * @param requireId requireId
     * @param rpId      rpId
     * @return 符合要求的意图树列表
     */
    protected List<Require> getGoalByRequireIdRpId(int requireId, int rpId, String nodeId) {
        List<Require> result = new ArrayList<>();
        List<Goal> allGoals = goalMapper.getGoalsByRequireIdRpId(requireId, rpId, nodeId);
        Set<Integer> goalIds = new HashSet<>();
        // 意图树与父节点的映射
        Map<Integer, List<Goal>> requireParentMap = new HashMap<>();
        for (Goal goal : allGoals) {
            int parentId = goal.getParentId();
            if (!requireParentMap.containsKey(parentId)) {
                requireParentMap.put(parentId, new ArrayList<>());
            }
            requireParentMap.get(parentId).add(goal);
            goalIds.add(goal.getGoalId());
        }
        // 约束与所属意图点的映射
        Map<Integer, List<Restrict>> restrictsGoalMap = new HashMap<>();
        for (Restrict restrict : restrictMapper.getRestrictByIds(goalIds, nodeId)) {
            int goalId = restrict.getGoalId();
            if (!restrictsGoalMap.containsKey(goalId)) {
                restrictsGoalMap.put(goalId, new ArrayList<>());
            }
            restrictsGoalMap.get(goalId).add(restrict);
        }
        // 优化目标与所属意图点的映射
        Map<Integer, List<OptTarget>> optGoalMap = new HashMap<>();
        for (OptTarget target : targetMapper.getTargetsByIds(goalIds, nodeId)) {
            int goalId = target.getGoalId();
            if (!optGoalMap.containsKey(goalId)) {
                optGoalMap.put(goalId, new ArrayList<>());
            }
            optGoalMap.get(goalId).add(target);
        }
        // 组合意图树
        for (Goal goal : requireParentMap.get(-1)) {
            int goalId = goal.getGoalId();
            goal.setRestricts(restrictsGoalMap.getOrDefault(goalId, new ArrayList<>()));
            goal.setOptTargets(optGoalMap.getOrDefault(goalId, new ArrayList<>()));
            Require require = new Require(goal);
            require.setId(goalId);
            require.setChildren(treeGenerator(goalId, requireParentMap, restrictsGoalMap, optGoalMap));
            result.add(require);
        }

        return result;
    }

    /**
     * 根据各种map生成意图树列表
     *
     * @param parentId         parentId
     * @param goalParentMap    goal与parentId的映射
     * @param restrictsGoalMap 约束与goalId的映射
     * @param optGoalMap       优化目标与goalId 的映射
     * @return 意图树集合
     */
    private List<Require> treeGenerator(int parentId,
                                        Map<Integer, List<Goal>> goalParentMap,
                                        Map<Integer, List<Restrict>> restrictsGoalMap,
                                        Map<Integer, List<OptTarget>> optGoalMap) {
        List<Require> res = new ArrayList<>();
        for (Goal goal : goalParentMap.getOrDefault(parentId, new ArrayList<>())) {
            int goalId = goal.getGoalId();
            goal.setRestricts(restrictsGoalMap.getOrDefault(goalId, new ArrayList<>()));
            goal.setOptTargets(optGoalMap.getOrDefault(goalId, new ArrayList<>()));
            Require require = new Require(goal);
            require.setId(goalId);
            if (goalParentMap.containsKey(goalId)) {
                require.setChildren(treeGenerator(goalId, goalParentMap, restrictsGoalMap, optGoalMap));
            }
            res.add(require);
        }
        return res;
    }

    /**
     * 插入目标
     *
     * @param map       临时记录在前端的id与插入数据库生成的新id的映射
     * @param forest    目标树
     * @param parentId  父节点id
     * @param requireId 需求id
     * @return 用于记录一个rp下的多个goalid
     */
    protected List<Integer> insertGoal(Map<Integer, Integer> map,
                                       List<Require> forest,
                                       int parentId,
                                       int requireId,
                                       int insertRpId,
                                       String nodeId) {
        List<Integer> rpId = new ArrayList<>();
//        用于记录所有时间约束，需要在后期进行修改
        List<Restrict> timeRes = new ArrayList<>();
        for (Require goalTree : forest) {
            Goal goal = goalTree.getGoal();
            goal.setParentId(parentId);
            goal.setRequireId(requireId);
            goal.setRpId(insertRpId);
            goal.setNodeId(nodeId);
            goalMapper.insert(goal);
            int goalId = goal.getGoalId();
            map.put(goalTree.getId(), goalId);
            List<Restrict> restricts = goal.getRestricts();
            for (Restrict restrict : restricts) {
                restrict.setGoalId(goalId);
                restrict.setNodeId(nodeId);
                restrictMapper.insert(restrict);
//                记录时间约束
                if (restrict.getValueType().equals(TreeParam.AFTER_RES)) {
                    timeRes.add(restrict);
                }
            }
            if (requireId != TreeParam.RP_REQUIRE_ID && goal.getOptTargets() != null) {
                for (OptTarget target : goal.getOptTargets()) {
                    target.setGoalId(goalId);
                    target.setNodeId(nodeId);
                    targetMapper.insert(target);
                }
            }
//            旧的写法
//            for (int i = 0; i < restricts.size(); i++) {
//                restricts.get(i).setGoalId(goalId);
//                restrictMapper.insert(restricts.get(i));
//            }
            List<Require> children = goalTree.getChildren();
            if (children != null) {
                insertGoal(map, children, goalId, requireId, insertRpId, nodeId);
            }
            rpId.add(goalId);
        }
//        修改时间约束
        for (Restrict restrict : timeRes) {
            restrictMapper.updateTimeRes(restrict, map.get(Integer.parseInt(restrict.getUnit())));
        }
        return rpId;
    }
}
