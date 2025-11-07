package com.example.demo.dao;

import com.example.demo.pojo.mmmodel;
import com.example.demo.pojo.mmmodelKey;
import com.example.demo.pojo.mmmodelWithBLOBs;

public interface mmmodelMapper {
    int deleteByPrimaryKey(mmmodelKey key);

    int insert(mmmodelWithBLOBs record);

    int insertSelective(mmmodelWithBLOBs record);

    mmmodelWithBLOBs selectByPrimaryKey(mmmodelKey key);

    int updateByPrimaryKeySelective(mmmodelWithBLOBs record);

    int updateByPrimaryKeyWithBLOBs(mmmodelWithBLOBs record);

    int updateByPrimaryKey(mmmodel record);
}