package com.example.demo.service.Impl;

import com.example.demo.dao.serviceMapper;
import com.example.demo.pojo.service;
import com.example.demo.service.serviceService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class serviceServiceImpl implements serviceService {
    @Autowired
    private serviceMapper serviceMapper;

    @Override
    public List<service> selectservice(service service){
        return serviceMapper.selectservice(service);
    }

    @Override
    public int insertservice(service service){
        return serviceMapper.insertSelective(service);
    }
}
