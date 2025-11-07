package com.example.demo.service.Impl;

import com.example.demo.dao.solutionMapper;
import com.example.demo.pojo.solution;
import com.example.demo.service.solutionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class solutionServiceImpl implements solutionService {
    @Autowired
    solutionMapper solutionmapper;

    @Override
    public solution findsolution(String sid){
        return solutionmapper.selectByPrimaryKey(sid);
    }

    @Override
    public int insertsolution(solution solution){
        return solutionmapper.insertSelective(solution);
    }
}
