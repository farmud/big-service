package com.example.demo.dao;

import com.example.demo.pojo.capacity;

public interface capacityMapper {
    int deleteByPrimaryKey(Integer sid);

    int insert(capacity record);

    int insertSelective(capacity record);

    capacity selectByPrimaryKey(Integer sid);

    int updateByPrimaryKeySelective(capacity record);

    int updateByPrimaryKey(capacity record);
}