package com.example.demo.Controller;

import com.example.demo.Controller.VO.FindRPSPVO;
import com.example.demo.pojo.rpsprecord;
import com.example.demo.pojo.rpsprecordKey;
import com.example.demo.service.rpsprecordService;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import org.json.JSONException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.json.JSONObject;

import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@JsonIgnoreProperties({"hibernateLazyInitializer", "handler"})
public class rpsprecordController {
    @Autowired
    private rpsprecordService recordservice;

    @RequestMapping(value = "/insertrecord",method = RequestMethod.POST)
    public int insertrecord(@RequestBody rpsprecord rpsprecord){
        if (rpsprecord.getContext() == null) {
            rpsprecord.setContext("{}");
        }
        if (rpsprecord.getP() == null) {
            rpsprecord.setP((float) 1.0);
        }
        if (rpsprecord.getTimes() == null) {
            rpsprecord.setTimes(1);
        }
        return recordservice.insertrecord(rpsprecord);
    }

    @RequestMapping(value = "/delrecord",method = RequestMethod.POST)
    public int delrecord(@RequestBody rpsprecordKey key){
        return recordservice.delrecord(key);
    }

    @RequestMapping(value = "/findtimesandp",method = RequestMethod.POST)
    public List<rpsprecord> findtimesandp(@RequestBody rpsprecordKey rkey) throws JSONException {
        List<rpsprecord> list = recordservice.findtimesandp(rkey);
        List<JSONObject> jo = new ArrayList<>();
        HashSet<rpsprecord> hash = new HashSet<rpsprecord>(); //不符合的偶对表
        for (rpsprecord i:list){
            jo.add(new JSONObject(i.getContext()));
        }
        if (rkey.getContext() == null) {
            rkey.setContext("{}");
        }
        JSONObject context = new JSONObject(rkey.getContext());
        Iterator it = context.keys();

        String regEx = "[^\\d.-]";
        Pattern p = Pattern.compile(regEx);

        while (it.hasNext()){
            String key = (String) it.next();
            String value = context.getString(key);
            if (!value.contains("~")){
                HashSet<String> value_set = new HashSet<>(Arrays.asList(value.split(",")));
                Matcher m = p.matcher(value);
                if (m.replaceAll("").length() == 0) { //枚举 没有数字
                    for (int i = 0; i < list.size(); i++){
                        if (jo.get(i).has(key)) {
                            String _value = jo.get(i).getString(key);
                            HashSet<String> _value_set = new HashSet<>(Arrays.asList(_value.split(",")));
                            _value_set.retainAll(value_set);
                            if (_value_set.isEmpty()) {
                                hash.add(list.get(i));
                            }
                        }
                    }
                } else {
                    HashSet<Float> m_list = new HashSet<>();
                    for (String st: value_set){ //提取数字
                        m_list.add(Float.parseFloat(p.matcher(st).replaceAll("")));
                    }
                    for (int i = 0; i < list.size(); i++){
                        if (jo.get(i).has(key)) {
                            String _value = jo.get(i).getString(key);
                            if (!_value.contains("~")) {
                                HashSet<String> _value_set = new HashSet<>(Arrays.asList(_value.split(",")));
                                HashSet<Float> _m_list = new HashSet<>();
                                for (String st: _value_set){
                                    _m_list.add(Float.parseFloat(p.matcher(st).replaceAll("")));
                                }
                                _m_list.retainAll(m_list);
                                if (_m_list.isEmpty()) {
                                    hash.add(list.get(i));
                                }
                            } else {
                                List<String> _value_list = Arrays.asList(_value.split("~"));
                                Matcher m1 = p.matcher(_value_list.get(0));
                                Matcher m2 = p.matcher(_value_list.get(1));
                                float a = Float.parseFloat(m1.replaceAll(""));
                                float b = Float.parseFloat(m2.replaceAll(""));
                                boolean bool = false;
                                for (Float c: m_list){
                                    if ((a <= c) && (b >= c)) {
                                        bool = true;
                                        break;
                                    }
                                }
                                if (!bool) {
                                    hash.add(list.get(i));
                                }
                            }
                        }
                    }
                }
            } else {
                List<String> value_list = Arrays.asList(value.split("~"));
                Matcher m1 = p.matcher(value_list.get(0));
                Matcher m2 = p.matcher(value_list.get(1));
                float c1 = Float.parseFloat(m1.replaceAll("").trim());
                float c2 = Float.parseFloat(m2.replaceAll("").trim());
                for (int i = 0; i < list.size(); i++){
                    if (jo.get(i).has(key)) {
                        String _value = jo.get(i).getString(key);
                        if (!_value.contains("~")) {
                            HashSet<String> _value_set = new HashSet<>(Arrays.asList(_value.split(",")));
                            boolean bool = false;
                            for (String st: _value_set){
                                float m = Float.parseFloat(p.matcher(st).replaceAll(""));
                                if ((m >= c1) && (m <= c2)){
                                    bool = true;
                                    break;
                                }
                            }
                            if (!bool) {
                                hash.add(list.get(i));
                            }
                        } else {
                            List<String> _value_list = Arrays.asList(_value.split("~"));
                            Matcher m3 = p.matcher(_value_list.get(0));
                            Matcher m4 = p.matcher(_value_list.get(1));
                            float a = Float.parseFloat(m3.replaceAll(""));
                            float b = Float.parseFloat(m4.replaceAll(""));
                            if ((a > c2) || (b < c1)){
                                hash.add(list.get(i));
                            }
                        }
                    }
                }
            }
        }

        for (com.example.demo.pojo.rpsprecord i : hash) {
            list.remove(i);
        }
        return list;
    }

    @RequestMapping(value = "/findrpsp",method = RequestMethod.POST)
    public List<rpsprecord> findrpsp(@RequestBody FindRPSPVO findRPSPVO) throws JSONException {
        List<rpsprecord> list = recordservice.findrpsp(findRPSPVO.getRpName(), findRPSPVO.getSpName());
        List<JSONObject> jo = new ArrayList<>();
        HashSet<rpsprecord> hash = new HashSet<rpsprecord>(); //不符合的偶对表
        for (rpsprecord i:list){
            jo.add(new JSONObject(i.getContext()));
        }
        if (findRPSPVO.getContext() == null) {
            findRPSPVO.setContext("{}");
        }
        JSONObject context = new JSONObject(findRPSPVO.getContext());
        Iterator it = context.keys();

        String regEx = "[^\\d.-]";
        Pattern p = Pattern.compile(regEx);

        while (it.hasNext()){
            String key = (String) it.next();
            String value = context.getString(key);
            if (!value.contains("~")){
                HashSet<String> value_set = new HashSet<>(Arrays.asList(value.split(",")));
                Matcher m = p.matcher(value);
                if (m.replaceAll("").length() == 0) { //枚举 没有数字
                    for (int i = 0; i < list.size(); i++){
                        if (jo.get(i).has(key)) {
                            String _value = jo.get(i).getString(key);
                            HashSet<String> _value_set = new HashSet<>(Arrays.asList(_value.split(",")));
                            _value_set.retainAll(value_set);
                            if (_value_set.isEmpty()) {
                                hash.add(list.get(i));
                            }
                        }
                    }
                } else {
                    HashSet<Float> m_list = new HashSet<>();
                    for (String st: value_set){ //提取数字
                        m_list.add(Float.parseFloat(p.matcher(st).replaceAll("")));
                    }
                    for (int i = 0; i < list.size(); i++){
                        if (jo.get(i).has(key)) {
                            String _value = jo.get(i).getString(key);
                            if (!_value.contains("~")) {
                                HashSet<String> _value_set = new HashSet<>(Arrays.asList(_value.split(",")));
                                HashSet<Float> _m_list = new HashSet<>();
                                for (String st: _value_set){
                                    _m_list.add(Float.parseFloat(p.matcher(st).replaceAll("")));
                                }
                                _m_list.retainAll(m_list);
                                if (_m_list.isEmpty()) {
                                    hash.add(list.get(i));
                                }
                            } else {
                                List<String> _value_list = Arrays.asList(_value.split("~"));
                                Matcher m1 = p.matcher(_value_list.get(0));
                                Matcher m2 = p.matcher(_value_list.get(1));
                                float a = Float.parseFloat(m1.replaceAll(""));
                                float b = Float.parseFloat(m2.replaceAll(""));
                                boolean bool = false;
                                for (Float c: m_list){
                                    if ((a <= c) && (b >= c)) {
                                        bool = true;
                                        break;
                                    }
                                }
                                if (!bool) {
                                    hash.add(list.get(i));
                                }
                            }
                        }
                    }
                }
            } else {
                List<String> value_list = Arrays.asList(value.split("~"));
                Matcher m1 = p.matcher(value_list.get(0));
                Matcher m2 = p.matcher(value_list.get(1));
                float c1 = Float.parseFloat(m1.replaceAll("").trim());
                float c2 = Float.parseFloat(m2.replaceAll("").trim());
                for (int i = 0; i < list.size(); i++){
                    if (jo.get(i).has(key)) {
                        String _value = jo.get(i).getString(key);
                        if (!_value.contains("~")) {
                            HashSet<String> _value_set = new HashSet<>(Arrays.asList(_value.split(",")));
                            boolean bool = false;
                            for (String st: _value_set){
                                float m = Float.parseFloat(p.matcher(st).replaceAll(""));
                                if ((m >= c1) && (m <= c2)){
                                    bool = true;
                                    break;
                                }
                            }
                            if (!bool) {
                                hash.add(list.get(i));
                            }
                        } else {
                            List<String> _value_list = Arrays.asList(_value.split("~"));
                            Matcher m3 = p.matcher(_value_list.get(0));
                            Matcher m4 = p.matcher(_value_list.get(1));
                            float a = Float.parseFloat(m3.replaceAll(""));
                            float b = Float.parseFloat(m4.replaceAll(""));
                            if ((a > c2) || (b < c1)){
                                hash.add(list.get(i));
                            }
                        }
                    }
                }
            }
        }

        for (com.example.demo.pojo.rpsprecord i : hash) {
            list.remove(i);
        }
        return list;
    }
}
