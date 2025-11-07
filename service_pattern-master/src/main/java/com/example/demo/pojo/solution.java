package com.example.demo.pojo;

public class solution {
    private String sid;

    private String srpsp;

    private String srpspname;

    private String cons;

    private String score;

    public String getSid() {
        return sid;
    }

    public void setSid(String sid) {
        this.sid = sid == null ? null : sid.trim();
    }

    public String getSrpsp() {
        return srpsp;
    }

    public void setSrpsp(String srpsp) {
        this.srpsp = srpsp == null ? null : srpsp.trim();
    }

    public String getSrpspname() {
        return srpspname;
    }

    public void setSrpspname(String srpspname) {
        this.srpspname = srpspname == null ? null : srpspname.trim();
    }

    public String getCons() {
        return cons;
    }

    public void setCons(String cons) {
        this.cons = cons == null ? null : cons.trim();
    }

    public String getScore() {
        return score;
    }

    public void setScore(String score) {
        this.score = score == null ? null : score.trim();
    }
}