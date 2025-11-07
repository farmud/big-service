package com.example.demo.pojo;

public class capacity {
    private Integer sid;

    private Integer isChange;

    private String scheduleType;

    private String changeValueType;

    private String value;

    public Integer getSid() {
        return sid;
    }

    public void setSid(Integer sid) {
        this.sid = sid;
    }

    public Integer getIsChange() {
        return isChange;
    }

    public void setIsChange(Integer isChange) {
        this.isChange = isChange;
    }

    public String getScheduleType() {
        return scheduleType;
    }

    public void setScheduleType(String scheduleType) {
        this.scheduleType = scheduleType == null ? null : scheduleType.trim();
    }

    public String getChangeValueType() {
        return changeValueType;
    }

    public void setChangeValueType(String changeValueType) {
        this.changeValueType = changeValueType == null ? null : changeValueType.trim();
    }

    public String getValue() {
        return value;
    }

    public void setValue(String value) {
        this.value = value == null ? null : value.trim();
    }
}