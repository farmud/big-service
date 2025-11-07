package ices.bigservice.require.bean.response.matched;

import ices.bigservice.require.domain.Restrict;

import java.util.ArrayList;
import java.util.List;

/**
 * 匹配过程中，模式的约束与意图树节点的约束的对应关系
 */
// TODO 该类的注释需要完善
public class MatchedRestrict {
    private int goalId;
    private List<Restrict> restricts;
    private List<Integer> restrictedGoalIds = new ArrayList<>();
    private List<Integer> restrictedRpIds = new ArrayList<>();

    public MatchedRestrict() {
    }

    public MatchedRestrict(List<Restrict> restricts) {
        this.goalId = restricts.get(0).getGoalId();
        this.restricts = restricts;
    }

    public List<Restrict> getRestricts() {
        return restricts;
    }

    public void setRestricts(List<Restrict> restricts) {
        this.restricts = restricts;
    }

    public int getGoalId() {
        return goalId;
    }

    public void setGoalId(int goalId) {
        this.goalId = goalId;
    }

    public List<Integer> getRestrictedGoalIds() {
        return restrictedGoalIds;
    }

    public void setRestrictedGoalIds(List<Integer> restrictedGoalIds) {
        this.restrictedGoalIds = restrictedGoalIds;
    }

    public List<Integer> getRestrictedRpIds() {
        return restrictedRpIds;
    }

    public void setRestrictedRpIds(List<Integer> restrictedRpIds) {
        this.restrictedRpIds = restrictedRpIds;
    }

    @Override
    public String toString() {
        return "MatchedRestrict{" +
            "goalId=" + goalId +
            ", restricts=" + restricts +
            ", restrictedGoalIds=" + restrictedGoalIds.size() +
            ", restrictedRpIds=" + restrictedRpIds.size() +
            '}';
    }
}