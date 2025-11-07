package com.example.demo.dao;

import com.example.demo.pojo.scon;
import com.example.demo.pojo.sconKey;

public interface sconMapper {
    int deleteByPrimaryKey(sconKey key);

    int insert(scon record);

    int insertSelective(scon record);

    scon selectByPrimaryKey(sconKey key);

    int updateByPrimaryKeySelective(scon record);

    int updateByPrimaryKey(scon record);
}