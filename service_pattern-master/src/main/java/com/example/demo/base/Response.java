package com.example.demo.base;

import lombok.Data;

import java.util.HashMap;
import java.util.Map;

/**
 * @author gym
 * @version 1.0
 * @date 2024/1/19 14:42
 */
@Data
public class Response {
    /**
     * 消息体的code编码
     */
    public ResultCode code;

    /**
     * 返回描述信息
     */
    private String msg;

    /**
     * 返回内容体
     */
    private Map<String, Object> data = new HashMap<>();

    public Response(ResultCode code, String msg, Map<String, Object> data) {
        this.code = code;
        this.msg = msg;
        this.data = data;
    }
}
