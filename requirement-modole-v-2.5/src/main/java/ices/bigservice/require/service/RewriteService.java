package ices.bigservice.require.service;

import ices.bigservice.require.bean.request.RequirePattern;
import ices.bigservice.require.bean.response.matched.MatchedGoal;
import ices.bigservice.require.dao.RequirePatternDao;
import ices.bigservice.require.domain.Require;
import ices.bigservice.require.domain.Restrict;
import ices.bigservice.require.bean.process.MatchResultWithInfo;
import ices.bigservice.require.mapper.GoalMapper;
import ices.bigservice.require.mapper.RestrictMapper;
import ices.bigservice.require.utils.CloneUtil;
import ices.bigservice.require.utils.RewriteParam;
import ices.bigservice.require.utils.TreeUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.*;
import java.util.function.Predicate;
import java.util.stream.Collectors;

@Service
public class RewriteService {

    @Autowired
    private RequirePatternDao requirePatternDao;

    @Resource
    private RestrictMapper restrictMapper;

    @Resource
    private GoalMapper goalMapper;

    public static final int TOP_K = 5;

    //  NOTE 应该可以不比判断matchedGoals的大小
//  Predicate<MatchResultWithInfo> filterRule = item -> item.matchedGoals.size() > 0 && reqRewritableByRp(item);
    Predicate<MatchResultWithInfo> filterRule = this::reqRewritableByRp;


    public List<Require> rewrite(Require oldRequire) {
//        List<RequirePattern> rps = requirePatternDao.getRelatedRps(oldRequire);          // 与待匹配需求相关的需求模式
        Map<String, List<RequirePattern>> rpsMap = requirePatternDao.getRelatedRps(oldRequire);
        // 匹配需求模式，并找出有的需求模式组合
        Predicate<MatchResultWithInfo> rewritable = result -> true;
        List<MatchResultWithInfo> rewriteResults = rewrite(oldRequire, oldRequire, rpsMap, rewritable);
//        MatchResultWithInfo best = rewriteResults.stream().max(
//                RewriteService::rewriteResComparator
//        ).orElse(null);
        Predicate<MatchResultWithInfo> rewritable2 = rewritable(oldRequire.goalNum());
        List<MatchResultWithInfo> result = rewriteResults.stream()
            .filter(rewritable2)
            .sorted(RewriteService::rewriteResComparator)
//            .map(resultWithInfo -> {
//                return resultWithInfo.oriRequire;
//            })
            .collect(Collectors.toList());
        if (result.size() > TOP_K) {
            result = result.subList(0, TOP_K);
        }
        return result.stream().map(matchResultWithInfo -> matchResultWithInfo.oriRequire).collect(Collectors.toList());
    }

    /**
     * 重写
     *
     * @param root      意图树根节点
     * @param require   需求
     * @param rpsMap    所有需求模式映射
     * @param predicate 剪枝依据
     */
    List<MatchResultWithInfo> rewrite(Require root,
                                      Require require,
                                      Map<String, List<RequirePattern>> rpsMap,
                                      Predicate<MatchResultWithInfo> predicate) {
        // 匹配中默认目标树中某目标的子目标的就是全集
        List<MatchResultWithInfo> results = new ArrayList<>();
        boolean canSplit = require.goal.restricts.size() <= 0; // 当前节点没有约束 则需求可以被多个需求模式匹配
        List<RequirePattern> rps = rpsMap.getOrDefault(require.goal.content, new ArrayList<>());
        if (!require.goal.hasMatched) {
            // 匹配RP
            for (RequirePattern rp : rps) {
                for (Require rpUnit : rp.getData()) {
                    // rpUnit是需求模式森林中的一个需求模式分支
                    // 判断当前节点是否可以匹配
                    if (!require.goal.content.equals(rpUnit.goal.content)) {
                        continue;
                    }
                    int[] resDiffResult = compareResDiff(require.goal.restricts, rpUnit.goal.restricts, false);
                    if (resDiffResult[0] != 0) {
                        Require rootCopy = CloneUtil.deepClone(root);
//                        Require rootCopy = CloneUtil.cloner.deepClone(root);
                        // 当前节点匹配后还要继续判断当前需求模式分支是否可以与该需求匹配
                        List<MatchResultWithInfo> rpMatchResultInfo = rpMatchedFragment(rootCopy, rp.getData(), predicate);
                        if (rpMatchResultInfo.size() > 0) {
                            // TODO 这里应该是不正确，因为一个当rp为森林时会改变意图树中的其他部分，但是这些部分的改变体现在root的改变仅仅截取一部分是不正确的
                            Require requireCopy = TreeUtil.interception(rootCopy, require);
                            // rp不可分割不需要深入判断
                            List<Require> matchGoal = new ArrayList<>();
                            List<MatchedGoal> matchedRecord = Collections.singletonList(new MatchedGoal(rp, matchGoal));
                            MatchResultWithInfo matchResultInfo = new MatchResultWithInfo(requireCopy, matchedRecord);
//                            matchResultInfo.diffResNum = resDiffResult[1];
//                            matchResultInfo.lackResNum = resDiffResult[2];
                            rpMatchResultInfo.forEach(info -> {
                                matchGoal.add(info.oriRequire);
                                matchResultInfo.addGoalNum += info.addGoalNum;
                                matchResultInfo.replaceGoalNum += info.replaceGoalNum;
                                matchResultInfo.diffResNum += info.diffResNum;
                                matchResultInfo.lackResNum += info.lackResNum;

                            });
                            if (!predicate.test(matchResultInfo)) break;
                            if (!canSplit) {
                                results.add(matchResultInfo);
                                break;
                            }
                            results.addAll(childMatchCombination(root, requireCopy, matchResultInfo, rpsMap, predicate));
                            results.sort(RewriteService::rewriteResComparator);
                            if (results.size() > TOP_K * 2) {
                                results = results.subList(0, TOP_K * 2);
                            }
                        }
                    }
                }
            }
        }
        MatchResultWithInfo nodeMatchResult = new MatchResultWithInfo(require, new ArrayList<>());
        if (canSplit && predicate.test(nodeMatchResult)) {
            results.addAll(childMatchCombination(root, require, nodeMatchResult, rpsMap, predicate));
        }
        results.sort(RewriteService::rewriteResComparator);
        if (results.size() > TOP_K * 2) {
            results = results.subList(0, TOP_K * 2);
        }
        return results;
    }


    /**
     * 给定意图树，根据其子节点的匹配情况组合出全部匹配可能
     *
     * @param root            意图树根节点那
     * @param require         当前意图树
     * @param rewritable      剪枝依据
     * @param nodeMatchResult 当前节点的
     * @param rpsMap          需求模式
     * @return 匹配结果可能组合
     */
    private List<MatchResultWithInfo> childMatchCombination(Require root,
                                                            Require require,
                                                            MatchResultWithInfo nodeMatchResult,
                                                            Map<String, List<RequirePattern>> rpsMap,
                                                            Predicate<MatchResultWithInfo> rewritable) {
        List<MatchResultWithInfo> rpMatchResultOld = new ArrayList<>();
        int reqGoalNum = require.goalNum();
        rpMatchResultOld.add(nodeMatchResult);
        for (Require r : require.getChildren()) {
            int index = require.getChildren().indexOf(r);
            List<MatchResultWithInfo> rpMatchResultNew = new ArrayList<>();
            for (MatchResultWithInfo matchResult : rpMatchResultOld) {
                List<MatchResultWithInfo> childMatchResults = rewrite(root, r, rpsMap, rewritable);
                if (childMatchResults.size() > 0) {
                    for (MatchResultWithInfo childMatchResult : childMatchResults) {
                        MatchResultWithInfo matchResultCopy = CloneUtil.deepClone(matchResult);
                        matchResultCopy.oriRequire.getChildren().set(index, childMatchResult.oriRequire);
                        matchResultCopy.matchedGoals = new ArrayList<>(matchResultCopy.matchedGoals);
                        matchResultCopy.matchedGoals.addAll(childMatchResult.matchedGoals);
                        matchResultCopy.addGoalNum += childMatchResult.addGoalNum;
                        matchResultCopy.replaceGoalNum += childMatchResult.replaceGoalNum;
                        matchResultCopy.diffResNum += childMatchResult.diffResNum;
                        matchResultCopy.lackResNum += childMatchResult.lackResNum;
                        rpMatchResultNew.add(matchResultCopy);
                    }
                }

            }
            if (rpMatchResultNew.size() > 0) {
                rpMatchResultOld = rpMatchResultNew.stream()
                    .filter(rewritable).collect(Collectors.toList());
                rpMatchResultOld.sort(RewriteService::rewriteResComparator);
                if (rpMatchResultOld.size() > TOP_K * 2) {
                    rpMatchResultOld = rpMatchResultOld.subList(0, TOP_K * 2);
                }
            }
        }
        return rpMatchResultOld.stream()
            .filter(rewritable).collect(Collectors.toList());
//        return rpMatchResultOld;

    }

    /**
     * 获取需求模式（需求森林）是否可以用当前需求重写的返回重写匹配片段
     *
     * @param root 意图树根节点
     * @param rp   需求模式
     * @return 重写片段在oriRequire中，size为空没有结果
     */
    private List<MatchResultWithInfo> rpMatchedFragment(Require root,
                                                        List<Require> rp,
                                                        Predicate<MatchResultWithInfo> predicate) {
        List<MatchResultWithInfo> matchResult = new ArrayList<>();
        // 记录原始节点add节点的对应关系用来替换
        Map<Require, Require> map = new HashMap<>();
        Queue<Require> requireQueue = new LinkedList<>();
        requireQueue.offer(root);
        // 广度优先搜索需求树
        while (requireQueue.size() > 0) {
            Require current = requireQueue.poll();
            for (Require rpUnit : rp) {
                if (!current.goal.hasMatched
                    && current.goal.content.equals(rpUnit.goal.content)) {
                    // 如果这个该节点相似，测试子节点
//                    Require requireCopy =  CloneUtil.cloner.deepClone(current);
                    Require requireCopy = CloneUtil.deepClone(current);
                    MatchResultWithInfo matchedFragmentInfo = childMatchedFragment(requireCopy, rpUnit, predicate);
                    if (matchedFragmentInfo == null || !predicate.test(matchedFragmentInfo)) {
                        matchResult.clear();
                        return matchResult;
                    }
                    childMatchedFragment(current, rpUnit, predicate);
                    if (matchedFragmentInfo.addGoalNum > 0) {
                        map.put(current, matchedFragmentInfo.oriRequire);
                    }
                    matchResult.add(matchedFragmentInfo);
                } else {
                    for (Require r : current.getChildren()) {
                        requireQueue.offer(r);
                    }
                }
            }
        }
        for (Map.Entry<Require, Require> entry : map.entrySet()) {
            Require cur = entry.getKey();
            Require rewrite = entry.getValue();
            cur.setGoal(rewrite.goal);
            cur.setChildren(rewrite.getChildren());
        }

        return matchResult;
    }

    /**
     * 需求片段是否可以使用需求模式分支重写 如果可以返回重写结果和信息
     *
     * @param require   需求片段，因为在测试匹配的过程中会修改require的hasMatched属性，所以需求传入正在使用的require副本
     * @param rp        需求模式分支
     * @param predicate 剪枝依据
     * @return 如果为null表示不匹配
     */
    private MatchResultWithInfo childMatchedFragment(Require require, Require rp, Predicate<MatchResultWithInfo> predicate) {
//        判断是否是同一个目标，约束是否相容
        boolean flag = false;
        Require matchedReq = new Require(require.goal);
        MatchResultWithInfo reqMatchInfo = new MatchResultWithInfo(matchedReq);
        List<Require> rpChildNotMatchList = new ArrayList<>(); // 记录rp中没有被匹配的儿子分支
        Set<Require> reqChildHasMatched = new HashSet<>();  // 记录req中被匹配的节点
        // 比较req和rp在当前意图中的约束相似情况 第一项表示能否匹配 第二项是差异个数，第三项是缺失个数
        int[] resDiffResult = compareResDiff(require.goal.getRestricts(), rp.goal.getRestricts(), true);
        if (require.goal.content.equals(rp.goal.content) &&
            resDiffResult[0] != 0) {
            reqMatchInfo.diffResNum = resDiffResult[1];
            reqMatchInfo.lackResNum = resDiffResult[2];
            if (require.getChildren().size() == 0) {
                require.goal.setHasMatched(true);
//                return reqMatchInfo;
            }
            Set<String> reqConsMap = new HashSet<>();
            for (Restrict restrict : require.goal.restricts) {
                reqConsMap.add(restrict.key);
            }
            for (Restrict restrict : rp.goal.restricts) {
                if (!reqConsMap.contains(restrict.key)) {
                    require.goal.restricts.add(CloneUtil.deepClone(restrict));
                }
            }
            for (Require rpChild : rp.getChildren()) {
                flag = false;
                // 先从所有子节点中找出一个与他相同的req，没有则为null
                Require reChildByStream = require.getChildren().stream().filter(
                    item -> item.goal.content.equals(rpChild.goal.content)
                ).findFirst().orElse(null);
                // 找到了
                if (reChildByStream != null) {
                    MatchResultWithInfo childMatchInfo = childMatchedFragment(reChildByStream, rpChild, predicate);
                    // 有匹配结果
                    if (childMatchInfo != null && predicate.test(childMatchInfo)) {
                        matchedReq.getChildren().add(childMatchInfo.oriRequire);
                        require.goal.setHasMatched(true);
                        reqMatchInfo.diffResNum += childMatchInfo.diffResNum;
                        reqMatchInfo.lackResNum += childMatchInfo.lackResNum;
                        flag = true;
                        reqChildHasMatched.add(reChildByStream);
                    }
                }
                // 无法匹配加入到新增节点中
                if (!flag) {
                    rpChildNotMatchList.add(rpChild);
                    reqMatchInfo.addGoalNum += rpChild.goalNum();
                }
                if (!predicate.test(reqMatchInfo)) {
                    return null;
                }
            }
        }
        matchedReq.getChildren().addAll(rpChildNotMatchList);
        // 没被匹配的节点需求手动加入结果集中
        matchedReq.getChildren().addAll(require.getChildren().stream().filter(
            req -> !reqChildHasMatched.contains(req)
        ).collect(Collectors.toList()));
        return reqMatchInfo;
    }

    /**
     * 比较需求的约束列表和rp的约束列表的不同
     *
     * @param reqResList    req约束列表
     * @param rpResList     rp约束列表
     * @param resRewritable reqRes是否可以重写
     * @return 返回int数组，[0]表示是否可以匹配，0表示不匹配，1表示可以匹配；[1]表示diffRes数量；[2]表示lackRes数量
     */
    private int[] compareResDiff(List<Restrict> reqResList, List<Restrict> rpResList, boolean resRewritable) {
        int matched = 1; // 表示是否可以匹配，0表示不匹配，1表示可以匹配
        int diffResNum = 0;
        int lackResNum = 0;
        List<Restrict> lackResList = new ArrayList<>();
        outerLoop:
        for (Restrict reqRes : reqResList) {
            if (reqRes.resContainedByList(rpResList)) {
                continue;
            }
            for (Restrict rpRes : rpResList) {
                if (reqRes.isSameResType(rpRes) && resRewritable) {
                    reqRes.setValue(rpRes.getValue());
                    reqRes.setMaxValue(rpRes.getMaxValue());
                    reqRes.setMinValue(rpRes.getMinValue());
                    reqRes.setUnit(rpRes.getUnit());
                    diffResNum++;
                    continue outerLoop;
                }

            }
            lackResList.add(reqRes);
        }
        if (resRewritable) {
            for (Restrict res : lackResList) {
                reqResList.remove(res);
            }
        }
        lackResNum = lackResList.size();
        return new int[]{
            matched, diffResNum, lackResNum
        };
    }

    /**
     * req是否可以用当前的rp重写 改成了相对方法，已弃用
     *
     * @param matchRes 重写信息
     * @return true可以重写
     */
    private boolean reqRewritableByRp(MatchResultWithInfo matchRes) {
//        TODO 完善
        return matchRes.diffResNum <= RewriteParam.DIFF_RES_MAX_NUM &&
            matchRes.lackResNum <= RewriteParam.LACK_RES_MAX_NUM &&
            matchRes.addGoalNum <= RewriteParam.ADD_GOAL_MAX_NUM;
    }

    /**
     * 用于当前的重写方案是否可以继续使用下去
     *
     * @param iTreeGoalNum iTree的节点总数
     * @return 返回一个方法
     */
    private Predicate<MatchResultWithInfo> rewritable(int iTreeGoalNum) {
        return result -> {
            int matchedRpNum = result.matchedGoals.stream()
                .mapToInt(matchedGoal -> matchedGoal.getRps().getGoalNum())
                .sum();
            // 未匹配的数量要少于总数量的二分之一
//            todo 这里不正确，应该根据已经判断过的goal，而不是和整体比较
            return (result.oriRequire.goalNum() - result.addGoalNum - matchedRpNum) <= iTreeGoalNum / 2
                && result.matchedGoals.size() > 0;
            //                            filterRule
        };
    }

    /**
     * 重写结果比较器
     *
     * @param res1 结果1
     * @param res2 结果2
     * @return 1 res1优；-1 res2优；0 同样
     */
    private static int rewriteResComparator(MatchResultWithInfo res1, MatchResultWithInfo res2) {
        float s1 = res1.calcScore();
        float s2 = res2.calcScore();
        return -Float.compare(s1, s2);
    }

    public String intentionRewrite(List<Restrict> restricts) {
        if (restricts == null || restricts.size() == 0) {
            return "";
        }
        Set<String> resKeys = new HashSet<>();
        for (Restrict restrict : restricts) {
            resKeys.add(restrict.getKey());
        }
        Set<Integer> relatedGoalIds = restrictMapper.getRestrictIdByKeys(resKeys);
        List<String> li = goalMapper.getContentByIds(relatedGoalIds);
        if (li == null || li.size() == 0) {
            return "";
        }
        return li.get(0);
    }
}
