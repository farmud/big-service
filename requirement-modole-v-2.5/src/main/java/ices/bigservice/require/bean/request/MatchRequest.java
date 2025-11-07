package ices.bigservice.require.bean.request;

import ices.bigservice.require.bean.response.matched.MatchedResult;

public class MatchRequest {
    private int requireId;
    private MatchedResult result;

    public MatchRequest() {
    }

    public int getRequireId() {
        return requireId;
    }

    public void setRequireId(int requireId) {
        this.requireId = requireId;
    }

    public MatchedResult getResult() {
        return result;
    }

    public void setResult(MatchedResult result) {
        this.result = result;
    }
}
