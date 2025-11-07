package ices.bigservice.require.bean.request;

import ices.bigservice.require.domain.Require;
import ices.bigservice.require.domain.RequirePatternInfo;

import java.util.ArrayList;
import java.util.List;

/**
 * 需求模式bean
 */
public class RequirePattern {
    private RequirePatternInfo info;    // 模式信息
    private List<Require> data;         // 模式中的意图树数据

    public RequirePattern() {
        this.info = new RequirePatternInfo();
        this.data = new ArrayList<>();
    }


    public RequirePattern(RequirePatternInfo info, List<Require> data) {
        this.info = info;
        this.data = data;
    }

    public RequirePatternInfo getInfo() {
        return info;
    }

    public void setInfo(RequirePatternInfo info) {
        this.info = info;
    }

    public List<Require> getData() {
        return data;
    }

    public void setData(List<Require> data) {
        this.data = data;
    }

    // 获取模式中包含多少个意图节点
    public int getGoalNum() {
        int num = 0;
        for (Require require : data) {
            num++;
            num += getGoalNum(require.getChildren());
        }
        return num;
    }

    private int getGoalNum(List<Require> requires) {
        int num = 0;
        for (Require require : requires) {
            num++;
            num += getGoalNum(require.getChildren());
        }

        return num;
    }


    @Override
    public String toString() {
        StringBuilder builder = new StringBuilder();
        for (Require require : data) {
            builder.append(require.toString());
        }
        return "RequirePattern{" +
            "info=" + info +
            ", data=" + builder.toString() +
            '}';
    }

    @Override
    public int hashCode() {
        return info.getRpId();
    }

    @Override
    public boolean equals(Object obj) {
        if (obj == null) {
            return false;
        }
        if (this == obj) {
            return true;
        }
        if (obj instanceof RequirePattern) {
            return obj.hashCode() == hashCode();
        }
        return false;
    }
}
