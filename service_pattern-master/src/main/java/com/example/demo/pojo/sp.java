package com.example.demo.pojo;

public class sp {
    private String spId;

    private String spName;

    private String spFunc;

    @Deprecated
    private String spField;

    private String spProcess;

    private Integer sptId;

    private String propertyJson;

    public String getSpId() {
        return spId;
    }

    public void setSpId(String spId) {
        this.spId = spId == null ? null : spId.trim();
    }

    public String getSpName() {
        return spName;
    }

    public void setSpName(String spName) {
        this.spName = spName == null ? null : spName.trim();
    }

    public String getSpFunc() {
        return spFunc;
    }

    public void setSpFunc(String spFunc) {
        this.spFunc = spFunc == null ? null : spFunc.trim();
    }

    public String getSpField() {
        return spField;
    }

    public void setSpField(String spField) {
        this.spField = spField == null ? null : spField.trim();
    }

    public String getSpProcess() {
        return spProcess;
    }

    public void setSpProcess(String spProcess) {
        this.spProcess = spProcess == null ? null : spProcess.trim();
    }

    public Integer getSptId() {
        return sptId;
    }

    public void setSptId(Integer sptId) {
        this.sptId = sptId;
    }

    public String getPropertyJson() {
        return propertyJson;
    }

    public void setPropertyJson(String propertyJson) {
        this.propertyJson = propertyJson == null ? null : propertyJson.trim();
    }
}