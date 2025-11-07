package com.hit.bsp.center.service;

import com.alibaba.fastjson.JSONObject;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Isolation;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@Component
public class SPService {
    @Resource
    private JdbcTemplate jdbcTemplate;

    public Map querySp(String spid) {
        String sql = "select * from sp where sp_id = " + spid + ";";
        Map<String, Object> ret = jdbcTemplate.queryForMap(sql);
//        System.out.println(ret);
        return ret;
    }

    public List<Map<String, Object>> querySSEQ(String spid){
        String sql = "select * from sseq where spid = " + spid + ";";
        List<Map<String, Object>> ret = jdbcTemplate.queryForList(sql);
        return ret;
    }

    public List<Map<String, Object>> queryRpsprecord(String rpid, String context){
        // 处理context中的 \，生成JSON对象
        context = context.replaceAll("\\\\", "");
        JSONObject contextObject = JSONObject.parseObject(context);

        List<Map<String, Object>> ans = new ArrayList<>();

        // 以需求模式id查询数据库记录
        String sql = "select * from rpsprecord where rp_id = " + rpid + ";";
        List<Map<String, Object>> queryRet = jdbcTemplate.queryForList(sql);

        // 过滤context条件不匹配的记录
        for(Map<String, Object> curMap : queryRet){
            JSONObject curObject = JSONObject.parseObject(curMap.get("context").toString());
            boolean flag = true;
            for(String key : contextObject.keySet()){
                if(curObject.containsKey(key)){
                    // 获取当前记录的值，以及context值
                    String curValue = curObject.get(key).toString();
                    String contextValue = contextObject.get(key).toString();
                    // 判断数字范围字段
                    if(curValue.indexOf('~') != -1){
                        String[] boundary = curValue.split("~");
                        float max = Float.valueOf(boundary[1]);
                        float min = Float.valueOf(boundary[0]);
                        float cur = Float.valueOf(contextValue);
                        if(cur < min || cur > max){
                            flag = false;
                            break;
                        }
                    }
                    // 判断枚举类型字段
                    else if(curValue.indexOf(',') != -1){
                        String[] enums = curValue.split(",");
                        // 先置为false，如果匹配成功置为true
                        flag = false;
                        for(String e : enums){
                            if(e.equals(contextValue)){
                                flag = true;
                                break;
                            }
                        }
                    }
                    // 其他字段直接判断值是否相等
                    else{
                        if(!curValue.equals(contextValue)){
                            flag = false;
                            break;
                        }
                    }
                }
            }
            if(flag)
                ans.add(curMap);
        }
        return ans;
    }

    @Transactional(isolation = Isolation.REPEATABLE_READ)
    public boolean insertSSEQ(JSONObject jsonObject){
        String sql = "insert into sseq (sid, spid, seq) values (?, ?, ?);";
        return jdbcTemplate.update(sql, jsonObject.getString("sid"), jsonObject.getString("spid"), jsonObject.getInteger("seq")) > 0;
    }

}
