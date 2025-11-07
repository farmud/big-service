package ices.bigservice.require.domain;

import java.util.Date;
import java.util.Objects;

/**
 * 需求相关信息
 */
public class RequireInfo {
    public String userId;
    public int requireId;
    private Date timestamp;
    private RequireState state;
    private String serviceSchemeUrl;
    private String nodeId;

    public RequireInfo() {
    }

    public RequireInfo(String userId) {
        this.userId = userId;
        this.timestamp = new Date();
        this.state = RequireState.COMMIT;
    }

    public String getNodeId() {
        return nodeId;
    }

    public void setNodeId(String nodeId) {
        this.nodeId = nodeId;
    }

    public String getServiceSchemeUrl() {
        return serviceSchemeUrl;
    }

    public void setServiceSchemeUrl(String serviceSchemeUrl) {
        this.serviceSchemeUrl = serviceSchemeUrl;
    }

    public Date getTimestamp() {
        return timestamp;
    }

    public void setTimestamp(Date timestamp) {
        this.timestamp = timestamp;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public int getRequireId() {
        return requireId;
    }

    public void setRequireId(int requireId) {
        this.requireId = requireId;
    }

    public int getState() {
        return state.ordinal();
    }

    public void setState(RequireState state) {
        this.state = state;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        RequireInfo that = (RequireInfo) o;
        return requireId == that.requireId &&
            Objects.equals(nodeId, that.nodeId);
    }

    @Override
    public int hashCode() {
        return Objects.hash(requireId, nodeId);
    }
}
