package ices.bigservice.require.service;


import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import ices.bigservice.require.bean.request.RequirePattern;
import ices.bigservice.require.bean.response.matched.MatchedGoal;
import ices.bigservice.require.bean.response.matched.MatchedRestrict;
import ices.bigservice.require.bean.response.matched.MatchedResult;
import ices.bigservice.require.dao.ContextDao;
import ices.bigservice.require.dao.RequireDao;
import ices.bigservice.require.dao.RequirePatternDao;
import ices.bigservice.require.domain.Require;
import ices.bigservice.require.domain.Restrict;
import ices.bigservice.require.mapper.UserRequireMapper;
import ices.bigservice.require.bean.process.MatchResultWithInfo;
import ices.bigservice.require.utils.CloneUtil;
import ices.bigservice.require.utils.TreeParam;
import ices.bigservice.require.utils.TreeUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.function.Predicate;
import java.util.stream.Collectors;


@Service
public class MatchingService {

    @Autowired
    private UserRequireMapper userRequireMapper;

    @Autowired
    private ContextDao contextDao;

    @Autowired
    private RequirePatternDao requirePatternDao;

    @Autowired
    private RequireDao requireDao;

    @Value("${ios.id}")
    private String nodeId;

    private static final boolean IS_RP = true;

    // 匹配组合结果过滤规则，当matchedGoals为0时可以直接删除
    Predicate<MatchResultWithInfo> filterRule = item -> item.matchedGoals.size() > 0;

    /**
     * 意图匹配入口函数
     *
     * @param requireId 意图的id
     * @return 最优匹配结果
     */
    public MatchedResult goalMatching(int requireId) {
        Require require = requireDao.findRequireById(requireId);     // 待匹配需求
        Map<String, String> contexts = contextDao.getRequireContexts(requireId, nodeId);
        MatchedResult result = goalMatching(require, contexts);
        updateMatchResult(requireId, JSON.toJSONString(result));
        return result;
    }

    /**
     * 意图匹配入口函数
     *
     * @param require 意图树
     * @return 最优匹配结果
     */
    public MatchedResult goalMatching(Require require, Map<String, String> contexts) {
        MatchedResult bestResult = new MatchedResult();                 // 最优匹配结果
        Map<String, List<RequirePattern>> rpsMap = requirePatternDao.getRelatedRps(require); //获取相关需求模式，根据意图的goal.content，找和rp，根节点content相等。
        List<RequirePattern> rps = new ArrayList<>();        // 与待匹配需求相关的需求模式
        for (Map.Entry<String, List<RequirePattern>> r : rpsMap.entrySet()) {
            rps.addAll(r.getValue());
        }
        // 匹配需求模式，并找出有的需求模式组合
        List<MatchResultWithInfo> matchResult = matching(require, require, rps);
        // 找出所有结果中最优的，没有则初始化一个
        MatchResultWithInfo best = matchResult.stream().max((a, b) -> {
            // TODO gym实现更复杂的判断
            int aNum = a.oriRequire.goalNum();
            int bNum = b.oriRequire.goalNum();
            return aNum - bNum;
        }).orElse(new MatchResultWithInfo(require, new ArrayList<>()));
        // 生成最优结果
        bestResult.setTargetTree(require);
        bestResult.setSuccess(best.matchedGoals);
        // 把目标树根据最优匹配结果拆分，并提取约束
        handleExtraRes(best.oriRequire, bestResult, new ArrayList<>(), null);
        bestResult.setContexts(contexts);
        // 保存匹配结果
        Set<Integer> matchedRpIds = best.matchedGoals.stream().map(
            matchedGoal -> matchedGoal.getRps().getInfo().getRpId()
        ).collect(Collectors.toSet());
        requirePatternDao.frequencyIncrease(matchedRpIds); //使用的需求模式增加频率
        return bestResult;
    }

    /**
     * 需求匹配需求模式
     *
     * @param root    意图树根节点
     * @param require 需求
     * @param rps     所有需求模式
     */
    List<MatchResultWithInfo> matching(Require root, Require require, List<RequirePattern> rps) {
        // 匹配中默认目标树中某目标的子目标的就是全集
        List<MatchResultWithInfo> results = new ArrayList<>();
        //todo gym|当前节点没有约束 则需求可以被多个需求模式匹配，有什么关系？是个假设？
        boolean canSplit = require.getGoal().getRestricts().size() <= 0; // 当前节点没有约束 则需求可以被多个需求模式匹配
        if (!require.getGoal().getHasMatched()) {
            // 匹配RP
            for (RequirePattern rp : rps) {
                for (Require rpUnit : rp.getData()) {
                    // rpUnit是需求模式森林中的一个需求模式分支
                    // 判断当前节点是否可以匹配
                    if (require.getGoal().getContent().equals(rpUnit.getGoal().getContent())  //TODO gym|这里相等太严格了
                        && Restrict.restrictsContained(require.getGoal().getRestricts(), rpUnit.getGoal().getRestricts())) {
                        Require rootCopy = CloneUtil.deepClone(root);
                        // TODO 这里的截取不正确，模式为森林时其他分支也会有更改
                        // 当前节点匹配后还要继续判断当前需求模式分支是否可以与该需求匹配
                        Require requireCopy = TreeUtil.interception(rootCopy, require);
                        List<Require> result = rpMatchedFragment(rootCopy, rp.getData());
                        if (result.size() > 0) {
                            // rp不可分割不需要深入判断
                            List<MatchedGoal> matchedRecord = Collections.singletonList(new MatchedGoal(rp, result));
                            MatchResultWithInfo nodeMatchResult = new MatchResultWithInfo(requireCopy, matchedRecord);
                            if (!canSplit) {
                                results.add(nodeMatchResult);
                                break;
                            }
                            results.addAll(childMatchCombination(root, requireCopy, nodeMatchResult, rps)); //前面是该点能匹配到模式，这个方法是该点不匹配该模式，让孩子节点去匹配模式的所有结果
                        }
                    }
                }
            }
        }
        MatchResultWithInfo nodeMatchResult = new MatchResultWithInfo(require, new ArrayList<>());
        if (canSplit) {
            results.addAll(childMatchCombination(root, require, nodeMatchResult, rps));  //加上root不匹配模式，让子节点去匹配的结果
        }
        return results;
    }

    /**
     * 给定意图树，根据其子节点的匹配情况组合出全部匹配可能
     *
     * @param root            意图树根节点
     * @param require         当前意图树
     * @param nodeMatchResult 当前节点的
     * @param rps             需求模式
     * @return 匹配结果可能组合
     */
    private List<MatchResultWithInfo> childMatchCombination(Require root,
                                                            Require require,
                                                            MatchResultWithInfo nodeMatchResult,
                                                            List<RequirePattern> rps) {
        List<MatchResultWithInfo> rpMatchResultOld = new ArrayList<>();
        rpMatchResultOld.add(nodeMatchResult);
        for (Require r : require.getChildren()) {
            int index = require.getChildren().indexOf(r);
            List<MatchResultWithInfo> rpMatchResultNew = new ArrayList<>();
            for (MatchResultWithInfo matchResult : rpMatchResultOld) {
                List<MatchResultWithInfo> childMatchResults = matching(root, r, rps);
                if (childMatchResults.size() > 0) {
                    for (MatchResultWithInfo childMatchResult : childMatchResults) {
                        MatchResultWithInfo matchResultCopy = CloneUtil.deepClone(matchResult);
                        matchResultCopy.oriRequire.getChildren().set(index, childMatchResult.oriRequire);
                        matchResultCopy.matchedGoals.addAll(childMatchResult.matchedGoals);
                        rpMatchResultNew.add(matchResultCopy);
                    }
                }

            }
            if (rpMatchResultNew.size() > 0) {
                rpMatchResultOld = rpMatchResultNew.stream().filter(
                    filterRule
                ).collect(Collectors.toList());
            }
        }
        return rpMatchResultOld.stream().filter(
            filterRule
        ).collect(Collectors.toList());
//        return rpMatchResultOld;

    }


    /**
     * 获取需求模式（需求森林）是否可以匹配当前需求的返回匹配片段
     *
     * @param root 意图树根节点
     * @param rp   需求模式
     * @return 匹配结果匹配片段在oriRequire中，size为空没有结果
     */
    private List<Require> rpMatchedFragment(Require root, List<Require> rp) {
        List<Require> matchedReqs = new ArrayList<>();
        // 找到当前需求的根节点

        Queue<Require> requireQueue = new LinkedList<>();
        requireQueue.offer(root);
        // 广度优先搜索需求树
        while (requireQueue.size() > 0) {
            Require current = requireQueue.poll();
            for (Require rpUnit : rp) {
                if (!current.getGoal().getHasMatched()
                    && current.getGoal().getContent().equals(rpUnit.getGoal().getContent())) {
                    // 如果这个该节点相似，测试子节点
                    Require requireCopy = CloneUtil.deepClone(current);
                    Require childMatchReq = childMatchedFragment(requireCopy, rpUnit);//因为这个方法会修改require的hasMatched属性，所以先用副本测试。如果能匹配到再传入current。返回的匹配的需求部分
                    if (childMatchReq == null) {
                        matchedReqs.clear();
                        return matchedReqs;
                    }
                    childMatchedFragment(current, rpUnit);
                    matchedReqs.add(childMatchReq);
                } else {
                    for (Require r : current.getChildren()) {
                        requireQueue.offer(r);
                    }
                }
            }
        }

        return matchedReqs;
    }

    /**
     * 获取需求模式分支和需求片段匹配的部分
     *
     * @param require 需求片段，因为在测试匹配的过程中会修改require的hasMatched属性，所以需求传入正在使用的require副本
     * @param rp      需求模式分支
     * @return 如果为null表示不匹配
     */
    private Require childMatchedFragment(Require require, Require rp) {
//        判断是否是同一个目标，约束是否相容
        boolean flag = false;
        Require matchedReq = new Require(require.getGoal());
        if (require.getGoal().getContent().equals(rp.getGoal().getContent())
            && Restrict.restrictsContained(require.getGoal().getRestricts(), rp.getGoal().getRestricts())) {
            if (require.getChildren().size() == 0) {
                require.getGoal().setHasMatched(true);
                return matchedReq;
            }
            for (Require rpChild : rp.getChildren()) {
                flag = false;
                for (Require reChild : require.getChildren()) {
                    Require childResult = childMatchedFragment(reChild, rpChild);
                    if (childResult != null) {
                        matchedReq.getChildren().add(childResult);
                        require.getGoal().setHasMatched(true);
                        flag = true;
                        break;
                    }
                }
                if (!flag) {
                    return null;
                }
            }
        }
        return flag ? matchedReq : null;
    }

    /**
     * 匹配结果比较器
     */
    private int matchResultComparator(MatchResultWithInfo result1, MatchResultWithInfo result2) {
        int aNum = result1.oriRequire.goalNum();
        int bNum = result2.oriRequire.goalNum();
        return aNum - bNum;
    }

    /**
     * 计算最匹配的Rp 已弃用
     *
     * @param matched 不同的匹配结果
     * @return 最满足的需求模式匹配结果
     */
    @Deprecated
    private MatchResultWithInfo bestMatchSchema(List<MatchResultWithInfo> matched) {
        MatchResultWithInfo bestMatched = null;
        int goalNum = 0;
        for (MatchResultWithInfo goalWithRequire : matched) {
            List<MatchedGoal> matchedGoal = goalWithRequire.matchedGoals;
            int curGoalNum = 0;
            for (MatchedGoal goal : matchedGoal) {
                curGoalNum += goal.getRps().getGoalNum();
            }
            if (curGoalNum > goalNum) {
                bestMatched = goalWithRequire;
                goalNum = curGoalNum;
            }
        }
        return bestMatched;
    }


    // 已弃用
    @Deprecated
    public static int getLastGoalId(Require require) {
        if (require.getChildren().size() == 0) {
            return require.getGoal().getGoalId();
        } else {
            return getLastGoalId(require.getChildren().get(require.getChildren().size() - 1));
        }
    }

    /**
     * 用于从结果中提取约束和获取未匹配的额外部分
     * 需求树根据其节点上hasMatched属性分割成若干额外部分，先深遍历生成该节点会被那些父节点的约束约束
     *
     * @param require      需求
     * @param result       匹配结果
     * @param ancRestricts 约束该节点的父节点约束
     * @param extra        在该节点之上的额外部分片段
     */
    private void handleExtraRes(Require require, MatchedResult result, List<MatchedRestrict> ancRestricts, Require extra) {
        MatchedRestrict matchedRestrict = null;
        // 处理时间约束，使用约定的标准时间
        if (require.getGoal().getRestricts() != null && require.getGoal().getRestricts().size() > 0) {
            matchedRestrict = new MatchedRestrict(require.getGoal().getRestricts());
            List<Integer> timeRp = new ArrayList<>();
            for (Restrict restrict : matchedRestrict.getRestricts()) {
                if (restrict.getValueType().equals(TreeParam.AFTER_RES)) {
                    timeRp.add(Integer.parseInt(restrict.getUnit()));
                }
            }
            matchedRestrict.getRestrictedGoalIds().addAll(timeRp);
            result.getRestricts().add(matchedRestrict);
            ancRestricts.add(matchedRestrict);
        }
        // 增加这个res约束的目标
        for (MatchedRestrict restrict : ancRestricts) {
            restrict.getRestrictedGoalIds().add(require.getGoal().getGoalId());
        }
        // 表示当前节点是否被匹配过
        int childrenMatchedNum = (int) require.getChildren().stream().filter(item -> item.getGoal().getHasMatched()).count();
        // 如果某节点的所有子节点都被匹配了，该节点也被认为是匹配成功的，子节点数为0除外
        boolean flag = require.getGoal().getHasMatched() ||
            (childrenMatchedNum == require.getChildren().size() && childrenMatchedNum != 0);
        if (!flag) {
            firstLoop:
            // 因为之前匹配都是使用的副本，req还都是未匹配的状态，所以需要重新标记。找到当前节点匹配到的rp 并将其放入历史res的约束rp列表中
            for (MatchedGoal goal : result.getSuccess()) {
                for (Require rePart : goal.getGoals()) {
                    if (rePart.getGoal().getContent().equals(require.getGoal().getContent())) {
                        for (MatchedRestrict re : ancRestricts) {
                            re.getRestrictedRpIds().add(goal.getRps().getInfo().getRpId());
                        }
//                        signTree(require, rePart);
                        break firstLoop;
                    }
                }
            }
        }

        // 没匹配的部分作为额外部分，extra为null初始化为当前节点，否则当前节点作为child
        // 这里不能直接使用flag因为signTree会可能会修改
        if (!flag) {
            Require curExtraRes = new Require(require.getGoal());
            if (extra == null) {
                extra = curExtraRes;
                result.getExtra().add(curExtraRes);
            } else {
                extra.getChildren().add(curExtraRes);
            }
        }
        for (Require child : require.getChildren()) {
            if (child.getGoal().getHasMatched()) {
                handleExtraRes(child, result, ancRestricts, null);
            } else {
                handleExtraRes(child, result, ancRestricts, extra);
            }
        }
        if (matchedRestrict != null) {
            ancRestricts.remove(matchedRestrict);
        }
    }

    /**
     * 给目标树打标记 现在在匹配的过程中hasMatched已经修改过，所以弃用
     *
     * @param require 需求
     * @param rePart  rp
     */
    @Deprecated
    private void signTree(Require require, Require rePart) {
        if (require.getGoal().getContent().equals(rePart.getGoal().getContent())) {
            if (require.getChildren().size() == 0) {
                require.getGoal().setHasMatched(true);
            }
            for (Require rpChild : rePart.getChildren()) {
                for (Require reChild : require.getChildren()) {
                    if (childMatchedFragment(reChild, rpChild) != null) {
                        require.getGoal().setHasMatched(true);
                        break;
                    }
                }
            }
        }
    }


    // 获取已经匹配的意图的匹配结果
    public MatchedResult getMatchResult(int requireId) {
        String tmp = userRequireMapper.getMatchResult(requireId);
        MatchedResult res = JSON.parseObject(tmp, MatchedResult.class);
        res.setRequireRootName(res.getTargetTree().getGoal().getContent());
        return res;
    }

    // 更新匹配结果
    public void updateMatchResult(int requireId, String result) {
        userRequireMapper.updateMatchResult(requireId, result);
    }

}
