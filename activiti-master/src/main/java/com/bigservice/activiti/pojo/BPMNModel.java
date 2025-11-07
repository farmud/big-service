package com.bigservice.activiti.pojo;

public class BPMNModel {
    private String id;

    private String name;

    private String bpmn;

    public String getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public void setId(String id) {
        this.id = id;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setBpmn(String bpmn) {
        this.bpmn = bpmn;
    }

    public String getBpmn() {
        return bpmn;
    }
}
