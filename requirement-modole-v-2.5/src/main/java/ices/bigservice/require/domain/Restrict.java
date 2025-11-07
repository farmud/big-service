package ices.bigservice.require.domain;

import java.util.List;

/**
 * 约束
 */
public class Restrict {
    public int goalId;
    public String key;
    public String valueType;
    public float minValue;
    public float maxValue;
    public String unit;
    public String value;
    private String nodeId;

    public Restrict() {
    }

    public Restrict(Restrict old) {
        goalId = old.goalId;
        key = old.key;
        valueType = old.valueType;
        minValue = old.minValue;
        maxValue = old.maxValue;
        unit = old.unit;
        value = old.value;
    }
//    TODO 需要把判断是否相容封装到工具类中吗？

    public static boolean restrictsContained(List<Restrict> goalRestricts, List<Restrict> rpRestricts) {
        for (Restrict restrict : goalRestricts) {
//            TODO 时序约束的情况要在考虑一下，需求模式根节点上的时序约束应该不比考虑
            if (!restrict.resContainedByList(rpRestricts) && !restrict.getValueType().equals("after")) {
                return false;
            }
        }
        return true;
    }
    public boolean resContainedByList(List<Restrict> restricts) {
        for (Restrict restrict : restricts) {
            if (isContain(restrict)) {
                return true;
            }
        }
        return false;
    }

    public boolean isSameResType(Restrict restrict) {
        return this.valueType.equals(restrict.getValueType()) && this.key.equals(restrict.getKey());
    }

    private boolean isContain(Restrict restrict) {
        if (!isSameResType(restrict)) {
            return false;
        }
//      Done  修改为switch gym修改
//        if (this.valueType.equals("region")) {
//            return regionContain(restrict);
//        }
//        if (this.valueType.equals("enum")) {
//            return enumContain(restrict);
//        }
//        if (this.valueType.equals("service-provider")) {
//            return providerContain(restrict);
//        }
//        if (this.valueType.equals("after")) {
//            return timeContain(restrict);
//        }
        switch (this.valueType) {
            case "region":
                return regionContain(restrict);
            case "enum":
                return enumContain(restrict);
            case "service-provider":
                return providerContain(restrict);
            case "after":
                return timeContain(restrict);
            default:
                throw new IllegalArgumentException("Invalid valueType: " + this.valueType);
        }


    }

    private boolean regionContain(Restrict restrict) {
        return this.minValue <= restrict.getMinValue()
            && this.maxValue >= restrict.getMaxValue()
            && this.unit.equals(restrict.getUnit());
    }

    private boolean enumContain(Restrict restrict) {
        return this.value.equals(restrict.getValue());
    }

    private boolean providerContain(Restrict restrict) {
        return this.value.equals(restrict.getValue());
    } //todo gym|太绝对了有点

    private boolean timeContain(Restrict restrict) {
//        TODO 时序约束怎样判断相等？？！
        return true;
    }

    public String getNodeId() {
        return nodeId;
    }

    public void setNodeId(String nodeId) {
        this.nodeId = nodeId;
    }

    public String getKey() {
        return key;
    }

    public void setKey(String key) {
        this.key = key;
    }

    public int getGoalId() {
        return goalId;
    }

    public void setGoalId(int goalId) {
        this.goalId = goalId;
    }

    public String getValueType() {
        return valueType;
    }

    public void setValueType(String valueType) {
        this.valueType = valueType;
    }

    public String getValue() {
        return value;
    }

    public void setValue(String value) {
        this.value = value;
    }

    public float getMinValue() {
        return minValue;
    }

    public void setMinValue(float minValue) {
        this.minValue = minValue;
    }

    public float getMaxValue() {
        return maxValue;
    }

    public void setMaxValue(float maxValue) {
        this.maxValue = maxValue;
    }

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }

    @Override
    public int hashCode() {
        String tmp = key + valueType;
        if (valueType.equals("region")) {
            tmp+=minValue + "" + maxValue + unit;
        } else {
            tmp += value;
        }
        return tmp.hashCode();
    }

    @Override
    public boolean equals(Object obj) {
        if (obj instanceof Restrict) {
            Restrict res = (Restrict) obj;
            return key.equals(res.key) && valueType.equals(res.valueType) && minValue == res.minValue
                    && maxValue == res.maxValue && unit.equals(res.unit) && value.equals(res.value);

        }
        return false;
    }

    @Override
    public String toString() {
        if (this.valueType.equals("region")) {
            return this.key + " " + this.maxValue + "~" + this.maxValue + " " + this.unit;
        }
        return this.key + " " + this.valueType + this.value;
    }
}
