package ices.bigservice.require.domain;

/**
 * 优化目标
 */
public class OptTarget {
    private int goalId;
    private String name;
    private float weight;
    private String nodeId;

    public OptTarget() {
    }

    public OptTarget(OptTarget old) {
        goalId = old.goalId;
        name = old.name;
        weight = old.weight;
    }

    public String getNodeId() {
        return nodeId;
    }

    public void setNodeId(String nodeId) {
        this.nodeId = nodeId;
    }

    public int getGoalId() {
        return goalId;
    }

    public void setGoalId(int goalId) {
        this.goalId = goalId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public float getWeight() {
        return weight;
    }

    public void setWeight(float weight) {
        this.weight = weight;
    }
}
