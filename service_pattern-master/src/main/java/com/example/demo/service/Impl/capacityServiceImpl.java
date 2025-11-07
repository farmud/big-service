package com.example.demo.service.Impl;

import com.example.demo.dao.capacityMapper;
import com.example.demo.pojo.capacity;
import com.example.demo.service.capacityService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class capacityServiceImpl implements capacityService {
    @Autowired
    capacityMapper mapper;

    @Override
    public int insertcapacity(capacity cap){
        return mapper.insertSelective(cap);
    }

    @Override
    public capacity searchcapacity(int sid){
        return mapper.selectByPrimaryKey(sid);
    }

    @Override
    public int updatecapacity(capacity cap){
        return mapper.updateByPrimaryKeySelective(cap);
    }
}
