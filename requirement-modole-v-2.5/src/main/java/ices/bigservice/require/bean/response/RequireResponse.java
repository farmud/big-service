package ices.bigservice.require.bean.response;

import ices.bigservice.require.domain.Require;
import ices.bigservice.require.domain.RequireInfo;

import java.util.Map;

/**
 * 带有信息的意图树
 */
public class RequireResponse extends Require {
    public RequireInfo requireInfo;
    public Map<String, String> contexts;

    public RequireResponse() {
    }

    public RequireResponse(Require require) {
        this.setGoal(require.getGoal());
        this.setChildren(require.getChildren());
    }

    public RequireInfo getRequireInfo() {
        return requireInfo;
    }

    public void setRequireInfo(RequireInfo requireInfo) {
        this.requireInfo = requireInfo;
    }

    public Map<String, String> getContexts() {
        return contexts;
    }

    public void setContexts(Map<String, String> contexts) {
        this.contexts = contexts;
    }
}
