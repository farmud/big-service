package cn.edu.hit.ices.solution.dao;

import java.io.Serializable;

public class NodeInfo implements Serializable {

    private static final long serialVersionUID = -5809782578272943999L;

    public String id = null;
    public String ip = null;
    public String location = null;
    public String description = null;

    public String getId() {
        return id;
    }

    public String getIp() {
        return ip;
    }

    public String getLocation() {
        return location;
    }

    public String getDescription() {
        return description;
    }

    public void setId(String id) {
        this.id = id;
    }

    public void setIp(String ip) {
        this.ip = ip;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    @Override
    public String toString() {
        return "NodeInfo{" +
                "id='" + id + '\'' +
                ", ip='" + ip + '\'' +
                ", location='" + location + '\'' +
                ", description='" + description + '\'' +
                '}';
    }
}
