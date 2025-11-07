package ices.bigservice.require.bean.request;

import ices.bigservice.require.domain.Require;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;

import java.util.List;
import java.util.Map;

/**
 * 添加意图所用bean
 */
//@ApiModel(description = "增加意图树实体")
public class RequireRequest {
//    @ApiModelProperty(value = "用户名",dataType = "String")
    private String user;                    // 用户名
//    @ApiModelProperty(value = "意图树",dataType = "Require")
    private List<Require> data;             // 意图树数据
//    @ApiModelProperty(value = "上下文",dataType = "Map<String, String>")
    private Map<String, String> contexts;   // 上下文

    public RequireRequest() {
    }

    public String getUser() {
        return user;
    }

    public void setUser(String user) {
        this.user = user;
    }

    public List<Require> getData() {
        return data;
    }

    public Map<String, String> getContexts() {
        return contexts;
    }

    public void setContexts(Map<String, String> contexts) {
        this.contexts = contexts;
    }

    public void setData(List<Require> data) {
        this.data = data;
    }
}
