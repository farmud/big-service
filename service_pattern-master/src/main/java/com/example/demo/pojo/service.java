package com.example.demo.pojo;

public class service {
    private String sname;

    private String field;

    private String cons;

    public String getSname() {
        return sname;
    }

    public void setSname(String sname) {
        this.sname = sname == null ? null : sname.trim();
    }

    public String getField() {
        return field;
    }

    public void setField(String field) {
        this.field = field == null ? null : field.trim();
    }

    public String getCons() {
        return cons;
    }

    public void setCons(String cons) {
        this.cons = cons == null ? null : cons.trim();
    }
}