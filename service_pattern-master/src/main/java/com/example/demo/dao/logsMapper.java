package com.example.demo.dao;

import com.example.demo.pojo.logs;

import java.util.List;

public interface logsMapper {
    int deleteByPrimaryKey(String id);

    int insert(logs record);

    int insertSelective(logs record);

    logs selectByPrimaryKey(String id);

    int updateByPrimaryKeySelective(logs record);

    int updateByPrimaryKey(logs record);

    List getAllLogs();
}