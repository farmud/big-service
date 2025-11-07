package cn.edu.hit.ices.solution.entity;

public class InvokeResult {
    boolean success;
    String rawText;
    Object result;

    public boolean isSuccess() {
        return success;
    }

    public void setSuccess(boolean success) {
        this.success = success;
    }

    public String getRawText() {
        return rawText;
    }

    public void setRawText(String rawText) {
        this.rawText = rawText;
    }

    public Object getResult() {
        return result;
    }

    public void setResult(Object result) {
        this.result = result;
    }

    @Override
    public String toString() {
        return "InvokeResult{" +
                "success=" + success +
                ", rawText='" + rawText + '\'' +
                ", result=" + result +
                '}';
    }
}
