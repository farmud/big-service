package ices.bigservice.require.bean.process;

import ices.bigservice.require.domain.Require;

import java.util.ArrayList;

/**
 * 该类继承Require，并且记录需求的父需求
 * 已弃用
 */
@Deprecated
public class ParentRequire extends Require {
    public ParentRequire parent;

    public ParentRequire() {
    }

    public ParentRequire(Require require) {
        this.setGoal(require.getGoal());
        this.setId(require.getId());
    }

    public ParentRequire getParent() {
        return parent;
    }

    public void setParent(ParentRequire parent) {
        this.parent = parent;
    }

    public static ParentRequire generator(Require current, ParentRequire parent) {
        ParentRequire req = new ParentRequire(current);
        req.setParent(parent);
        for (Require re : current.getChildren()) {
            req.getChildren().add(generator(re, req));
        }

        return req;
    }
}
