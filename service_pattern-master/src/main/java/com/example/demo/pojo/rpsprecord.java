package com.example.demo.pojo;

public class rpsprecord extends rpsprecordKey {
    private Integer times;

    private Float p;

    private String renew;

    //数据库离不包含这两个字段，但是需要在前端显示，所以在这里添加
    private String spName;
    private String rpName;

    public Integer getTimes() {
        return times;
    }

    public void setTimes(Integer times) {
        this.times = times;
    }

    public Float getP() {
        return p;
    }

    public void setP(Float p) {
        this.p = p;
    }

    public String getRenew() {
        return renew;
    }

    public void setRenew(String renew) {
        this.renew = renew == null ? null : renew.trim();
    }

    public String getSpname() {
        return spName;
    }

    public void setSpname(String spname) {
        this.spName = spname == null ? null : spname.trim();
    }

    public String getRpname() {
        return rpName;
    }

    public void setRpname(String rpname) {
        this.rpName = rpname == null ? null : rpname.trim();
    }
}