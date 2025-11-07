package com.example.demo.dao;

import com.example.demo.pojo.service;

import java.util.List;

public interface serviceMapper {
    int insert(service record);

    int insertSelective(service record);

    List<service> selectservice(service record);
}