package ices.bigservice.require.bean.process;

import ices.bigservice.require.bean.response.matched.MatchedGoal;
import ices.bigservice.require.domain.Require;
import ices.bigservice.require.utils.RewriteParam;

import java.util.ArrayList;
import java.util.List;

/**
 * 记录匹配过程中间结果
 */
public class MatchResultWithInfo {
    public Require oriRequire = new Require();                  // 意图树
    public List<MatchedGoal> matchedGoals = new ArrayList<>();  // 匹配对应关系
    public float diffScore = -1f;                               // 匹配结果与原始意图树差异分数
    public int replaceGoalNum = 0;                              // 被替换意图数量
    public int addGoalNum = 0;                                  // 新增意图数量
    public int diffResNum = 0;                                  // 不同约束数量
    public int lackResNum = 0;                                  // 确实约束数量

    public MatchResultWithInfo() {
    }

    public MatchResultWithInfo(MatchResultWithInfo old) {
        oriRequire = new Require(old.oriRequire);
        matchedGoals = new ArrayList<>();
        for (MatchedGoal matchedGoal : old.matchedGoals) {
            matchedGoals.add(new MatchedGoal(matchedGoal));
        }
        diffResNum = old.diffResNum;
        replaceGoalNum = old.replaceGoalNum;
        addGoalNum = old.addGoalNum;
        diffScore = old.diffScore;
        lackResNum = old.lackResNum;
    }

    public MatchResultWithInfo(Require oriRequire) {
        this.oriRequire = oriRequire;
    }

    public MatchResultWithInfo(Require oriRequire, List<MatchedGoal> matchedGoals) {
        this.oriRequire = oriRequire;
        this.matchedGoals = matchedGoals;
    }

    /**
     * 计算当前匹配/重写结果得分
     *
     * @return 分数
     */
    public float calcScore() {
        float reqScore = replaceGoalNum * RewriteParam.REPLACE_GOAL_POWER
            + addGoalNum * RewriteParam.ADD_GOAL_POWER
            + diffResNum * RewriteParam.DIFF_RES_POWER
            + lackResNum * RewriteParam.LACK_RES_POWER;
        float rpScore = (float) matchedGoals.stream().mapToDouble(
            item -> item.getRps().getInfo().calcScore()
        ).average().orElse(0);
//        reqScore = RewriteParam.sigmod((int) reqScore);
//        rpScore = RewriteParam.sigmod((int) rpScore);
        return reqScore * RewriteParam.REQUIRE_DIFF_POWER + rpScore * RewriteParam.RP_POPULAR_POWER;
    }
}
