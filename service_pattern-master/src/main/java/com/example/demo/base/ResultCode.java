package com.example.demo.base;

/**
 * @author gym
 * @version 1.0
 * @date 2024/1/19 14:34
 * 响应码枚举
 */
public enum ResultCode {
    /**
     * 成功
     */
    SUCCESS("200"),

    /**
     * 失败
     */
    FAIL("400"),
    /**
     * 未认证（签名错误）
     */
    UNAUTHORIZED("401"),
    /**
     * 接口不存在
     */
    NOT_FOUND("404"),
    /**
     * 服务器内部错误
     */
    INTERNAL_SERVER_ERROR("500");

    private final String code;

    ResultCode(String code) {
        this.code = code;
    }

    public String code() {
        return code;
    }
}
