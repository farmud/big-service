package ices.bigservice.require.utils;

import com.alibaba.fastjson.JSON;

import java.util.List;

// 已弃用
@Deprecated
public interface JsonUtil {
    static <T> List<T> deepCopyArr(Object obj, Class<T> clazz) {
        String jsonStr = JSON.toJSONString(obj);
        return JSON.parseArray(jsonStr, clazz);
    }

    static <T> T deepCopyObj(Object obj, Class<T> clazz) {
        String jsonStr = JSON.toJSONString(obj);
        return JSON.parseObject(jsonStr, clazz);
    }
}
