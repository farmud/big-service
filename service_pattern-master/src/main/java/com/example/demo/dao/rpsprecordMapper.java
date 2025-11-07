package com.example.demo.dao;

import com.example.demo.pojo.rpsprecord;
import com.example.demo.pojo.rpsprecordKey;

import java.util.List;

public interface rpsprecordMapper {
    int deleteByPrimaryKey(rpsprecordKey key);

    int insert(rpsprecord record);

    int insertSelective(rpsprecord record);

    rpsprecord selectByPrimaryKey(rpsprecordKey key);

    int updateByPrimaryKeySelective(rpsprecord record);

    int updateByPrimaryKey(rpsprecord record);

    List<rpsprecord> selectrecord(rpsprecordKey key);

    List<rpsprecord> selectRecordByName(String rpName, String spName);
}