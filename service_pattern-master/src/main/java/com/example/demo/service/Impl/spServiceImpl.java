package com.example.demo.service.Impl;

import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.example.demo.Controller.VO.FindSPbySPTVO;
import com.example.demo.Controller.VO.UpdataSPTVO;
import com.example.demo.dao.spMapper;
import com.example.demo.pojo.sp;
import com.example.demo.pojo.sp_old;
import com.example.demo.service.spService;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

@Service
public class spServiceImpl implements spService {
    @Autowired
    private spMapper spmapper;

    @Override
    public List findsp() {
        return spmapper.findsp();
    }

    @Override
    public List findspbyid(String rpid) {
        return spmapper.findspbyid(rpid);
    }

    @Override
    public List<sp> findspbyall(sp sp) {
        return spmapper.findspbyall(sp);
    }

    @Override
    public List<sp> findspbyspt(sp sp, String cons) {
        List<sp> spList = spmapper.findspbyspt(sp);
        JSONObject jsonCons = JSONObject.parseObject(cons);
        Iterator<sp> iterator = spList.iterator();
        while (iterator.hasNext()) {
            sp sp1 = iterator.next();
            //遍历jsonCons 看sp1中是否满足

            if (jsonCons.size() > 0) {
                for (String key : jsonCons.keySet()) {
                    if (sp1.getPropertyJson().contains(key)) {
                        JSONArray jsonPropertyList = JSONArray.parseArray(sp1.getPropertyJson());
                        if (jsonPropertyList.size() > 0) {
                            for (int i = 0; i < jsonPropertyList.size(); i++) {
                                JSONObject jsonProperty = jsonPropertyList.getJSONObject(i);
                                String propertyName = jsonProperty.getString("name");
                                String propertyValue = jsonProperty.getString("value");
                                Boolean couldSelect = jsonProperty.getBoolean("couldSelect");
                                if (!propertyName.equals(key)){
                                    continue;
                                }else{
                                    if(couldSelect){
                                        boolean contains = false;
                                        for (Object s : jsonCons.getJSONArray(key)) {
                                            if (propertyValue.contains((CharSequence) s)) {
                                                contains = true;
                                                break;
                                            }
                                        }
                                        if (!contains) {
                                            iterator.remove();
                                        }
                                    }else{
                                        if(!propertyValue.contains(jsonCons.getString(key))){
                                            iterator.remove();
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        iterator.remove();
                    }
                }
            }else{
                return spList;
            }


//            JSONArray  jsonPropertyList = JSONArray.parseArray(sp1.getPropertyJson());
//            if(jsonPropertyList.size() > 0) {
//                for(int i = 0; i < jsonPropertyList.size(); i++) {
//                    JSONObject jsonProperty = jsonPropertyList.getJSONObject(i);
//                    String propertyName = jsonProperty.getString("name");
//                    String propertyValue = jsonProperty.getString("value");
//                    if(jsonCons.containsKey(propertyName)) {
//                        if(!jsonCons.getString(propertyName).contains(propertyValue)) {
//                            iterator.remove();
//                        }
//                    }
//                }
//            }
//            else {
//                iterator.remove();
//            }
        }

        return spList;
    }

    @Override
    public List<sp> findprocessbyall(sp sp) {
        return spmapper.findprocessbyall(sp);
    }

    @Override
    public List findspid() {
        return spmapper.findspid();
    }

    @Override
    public List findspname() {
        return spmapper.findspname();
    }

    @Override
    public List findspfunc() {
        return spmapper.findspfunc();
    }

    @Override
    public List findspfield() {
        return spmapper.findspfield();
    }

    @Override
    public int addsp(sp sp) {
        return spmapper.insertSelective(sp);
    }

    @Override
    public int delsp(sp sp) {
        return spmapper.delsp(sp);
    }

    @Override
    public int updatesp(sp_old sp_old) {
        return spmapper.updatesp(sp_old);
    }

    @Override
    public int upsp(sp sp) {
        return spmapper.updateByPrimaryKeySelective(sp);
    }

    @Override
    public sp selectsp(String spid) {
        return spmapper.selectByPrimaryKey(spid);
    }
}
