package com.example.demo.service.Impl;

import com.example.demo.dao.rpsprecordMapper;
import com.example.demo.pojo.rpsprecord;
import com.example.demo.pojo.rpsprecordKey;
import com.example.demo.service.rpsprecordService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class rpsprecordServiceImpl implements rpsprecordService {
    @Autowired
    private rpsprecordMapper rpsprecordmapper;

    @Override
    public int insertrecord(rpsprecord rpsprecord){
        return rpsprecordmapper.insertSelective(rpsprecord);
    }

    @Override
    public List<rpsprecord> findtimesandp(rpsprecordKey key){
        return rpsprecordmapper.selectrecord(key);
    }

    @Override
    public List<rpsprecord> findrpsp(String rpName, String spName) {
        return rpsprecordmapper.selectRecordByName(rpName,spName);
    }

    @Override
    public int delrecord(rpsprecordKey key){
        return rpsprecordmapper.deleteByPrimaryKey(key);
    }
}
