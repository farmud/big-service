package ices.bigservice.require.domain;

/**
 * 上下文
 */
// TODO 直接解析数据库结果变成Map
public class RequireContext {
    private int requireId;
    private String key;
    private String value;

    public int getRequireId() {
        return requireId;
    }

    public void setRequireId(int requireId) {
        this.requireId = requireId;
    }

    public String getKey() {
        return key;
    }

    public void setKey(String key) {
        this.key = key;
    }

    public String getValue() {
        return value;
    }

    public void setValue(String value) {
        this.value = value;
    }
}
