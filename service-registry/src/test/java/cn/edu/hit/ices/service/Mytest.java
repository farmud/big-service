package cn.edu.hit.ices.service;


import net.sf.json.JSONObject;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.security.acl.LastOwnerException;
import java.util.HashMap;
import java.util.Map;

public class Mytest {

    public static void main(String[] args) throws IOException {
        Map<String, Object> context = new HashMap<>();
        Long v = 8363440723350784L;
        context.put("sessionId", v);
        JSONObject jsonObject = new JSONObject();
        System.out.println(context.toString());
        jsonObject.put("context", context);
        System.out.println(jsonObject);
        System.out.println(jsonObject.getString("context"));
        com.alibaba.fastjson.JSONObject context1 = com.alibaba.fastjson.JSONObject.parseObject(jsonObject.getString("context"));
        System.out.println(context1.toString());
        Map<String,Object> context11 = new HashMap<>();
        for(String key : context1.keySet()){
            context11.put(key, context1.get(key));
        }
        System.out.println();
    }
}
