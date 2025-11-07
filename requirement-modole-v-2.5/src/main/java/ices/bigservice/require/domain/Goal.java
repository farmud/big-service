package ices.bigservice.require.domain;

import java.util.ArrayList;
import java.util.List;

/**
 * 意图树节点分为Goal和Children两部分
 */
public class Goal {
    public int goalId;
    public String content;
    public int parentId;
    public int requireId;
    public List<Restrict> restricts;
    private List<OptTarget> optTargets;
    public Boolean hasMatched;
    private int rpId;
    private String nodeId;

    public Goal(Goal old) {
        this.goalId = old.goalId;
        content = old.content;
        parentId = old.parentId;
        requireId = old.requireId;
        restricts = new ArrayList<>();
        for (Restrict res : old.restricts) {
            restricts.add(new Restrict(res));
        }
        optTargets = new ArrayList<>();
        for (OptTarget target : old.optTargets) {
            optTargets.add(new OptTarget(target));
        }
        hasMatched = old.hasMatched;
        rpId = old.rpId;
    }


    public Goal() {
        hasMatched = false;
        restricts = new ArrayList<>();
        optTargets = new ArrayList<>();
    }

    public String getNodeId() {
        return nodeId;
    }

    public void setNodeId(String nodeId) {
        this.nodeId = nodeId;
    }

    public List<OptTarget> getOptTargets() {
        return optTargets;
    }

    public void setOptTargets(List<OptTarget> optTargets) {
        this.optTargets = optTargets;
    }

    public Boolean getHasMatched() {
        return hasMatched;
    }

    public void setHasMatched(Boolean hasMatched) {
        this.hasMatched = hasMatched;
    }

    public int getRpId() {
        return rpId;
    }

    public void setRpId(int rpId) {
        this.rpId = rpId;
    }

    public int getGoalId() {
        return goalId;
    }

    public void setGoalId(int goalId) {
        this.goalId = goalId;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public int getParentId() {
        return parentId;
    }

    public void setParentId(int parentId) {
        this.parentId = parentId;
    }

    public List<Restrict> getRestricts() {
        return restricts;
    }

    public void setRestricts(List<Restrict> restricts) {
        this.restricts = restricts;
    }

    public int getRequireId() {
        return requireId;
    }

    public void setRequireId(int requireId) {
        this.requireId = requireId;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(this.content);
        sb.append("  ");
        if (this.restricts != null) {
            for (Restrict restrict : this.restricts) {
                sb.append(restrict.toString());
                sb.append("  ");
            }
        }
        return sb.toString();
    }
}