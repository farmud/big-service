package ices.bigservice.require.bean.response.matched;

import ices.bigservice.require.bean.request.RequirePattern;
import ices.bigservice.require.domain.Require;

import java.util.ArrayList;
import java.util.List;

/**
 * 匹配过程中，一个模式与意图树的一部分匹配的对应关系
 */
public class MatchedGoal {
    private RequirePattern rps;
    private List<Require> goals;

    public MatchedGoal() {
    }

    public MatchedGoal(MatchedGoal old) {
        rps = old.rps;
        goals = new ArrayList<>();
        for (Require goalOld : old.goals) {
            goals.add(new Require(goalOld));
        }
    }

    public MatchedGoal(RequirePattern rps, List<Require> goals) {
        this.rps = rps;
        this.goals = goals;
    }

    public RequirePattern getRps() {
        return rps;
    }

    public void setRps(RequirePattern rps) {
        this.rps = rps;
    }

    public List<Require> getGoals() {
        return goals;
    }

    public void setGoals(List<Require> goals) {
        this.goals = goals;
    }
}