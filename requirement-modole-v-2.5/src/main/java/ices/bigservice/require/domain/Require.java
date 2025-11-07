package ices.bigservice.require.domain;

import java.util.ArrayList;
import java.util.List;

/**
 * 意图树节点
 */
public class Require {
    private int id;
    public Goal goal;
    private List<Require> children;

    public Require() {
        this.id = 0;
        this.goal = new Goal();
        this.children = new ArrayList<>();
    }

    public Require(Goal goal) {
        this.id = 0;
        this.goal = goal;
        this.children = new ArrayList<>();
    }

    public Require(int id, Goal goal) {
        this.id = id;
        this.goal = goal;
        this.children = new ArrayList<>();
    }
    public Require(Require old) {
        id = old.id;
        goal = new Goal(old.getGoal());
        children = new ArrayList<>();
        for (Require child : old.getChildren()) {
            children.add(new Require(child));
        }
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Goal getGoal() {
        return goal;
    }

    public void setGoal(Goal goal) {
        this.goal = goal;
    }

    public List<Require> getChildren() {
        return children;
    }

    public void setChildren(List<Require> children) {
        this.children = children;
    }

    public int goalNum() {
        int num = 1;
        num += goalNum(children);
        return num;
    }

    private int goalNum(List<Require> requires) {
        int num = 0;
        for (Require require : requires) {
            num += require.goalNum();
        }

        return num;
    }

    public long hash() {
        return hash(0);
    }

    public long hash(int depth) {
        long hash = (goal.getContent() + depth).hashCode();
        for (Restrict res : goal.getRestricts()) {
            hash += res.hashCode();
        }
        for (Require child : children) {
            hash += child.hash(depth+1);
        }
        return hash;
    }

    @Override
    public String toString() {
        return this.toString("", this);
    }

    public void addChildren(Require require) {
        if (this.children == null) {
            this.children = new ArrayList<>();
        }
        this.children.add(require);
    }

    public String toString(String depth, Require requirements) {
        StringBuilder sb = new StringBuilder();
        if (requirements.children != null && requirements.children.size() > 0) {
            for (int i = 0; i < requirements.children.size(); i++) {
                sb.append(depth).append(requirements.goal.toString()).append("\n");
                sb.append(this.toString(depth + "\t", requirements.children.get(i)));
            }
            return sb.toString();
        } else {
            return depth + requirements.goal.toString();
        }

    }
}
