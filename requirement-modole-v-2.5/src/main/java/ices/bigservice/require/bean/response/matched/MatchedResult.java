package ices.bigservice.require.bean.response.matched;

import ices.bigservice.require.domain.Require;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/**
 * 匹配结果
 */
public class MatchedResult {
    private List<MatchedGoal> success = new ArrayList<>();          // 匹配成功部分
    private List<Require> extra = new ArrayList<>();                // 未匹配到的部分
    private List<MatchedRestrict> restricts = new ArrayList<>();    // 匹配结果中约束的对应关系
    private Require targetTree = new Require();                     // 原始意图树
    private Map<String, String> contexts;                           // 上下文
    private String requireRootName;

    public MatchedResult() {
    }

    public String getRequireRootName() {
        return requireRootName;
    }

    public void setRequireRootName(String requireRootName) {
        this.requireRootName = requireRootName;
    }

    public Map<String, String> getContexts() {
        return contexts;
    }

    public void setContexts(Map<String, String> contexts) {
        this.contexts = contexts;
    }

    public Require getTargetTree() {
        return targetTree;
    }

    public void setTargetTree(Require targetTree) {
        this.targetTree = targetTree;
    }

    public void removeSame(int goalId) {
        extra.removeIf(require -> require.getGoal().getParentId() == goalId);
    }

    public List<MatchedGoal> getSuccess() {
        return success;
    }

    public void setSuccess(List<MatchedGoal> success) {
        this.success = success;
    }

    public List<Require> getExtra() {
        return extra;
    }

    public void setExtra(List<Require> extra) {
        this.extra = extra;
    }

    public List<MatchedRestrict> getRestricts() {
        return restricts;
    }

    public void setRestricts(List<MatchedRestrict> restricts) {
        this.restricts = restricts;
    }

    @Override
    public String toString() {
        return "MatchedResult{" +
            "success=" + success +
            ", extra=" + extra +
            ", restricts=" + restricts +
            ", targetTree=" + targetTree +
            ", contexts=" + contexts +
            '}';
    }
}
