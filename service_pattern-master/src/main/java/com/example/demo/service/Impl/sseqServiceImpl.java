package com.example.demo.service.Impl;

import com.example.demo.dao.sseqMapper;
import com.example.demo.pojo.sseq;
import com.example.demo.service.sseqService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class sseqServiceImpl implements sseqService {
    @Autowired
    private sseqMapper sseqmapper;

    @Override
    public int insertsseq(sseq sseq){
        return sseqmapper.insertSelective(sseq);
    }

    @Override
    public List<sseq> searchsseq(sseq sseq){
        return sseqmapper.selectsseq(sseq);
    }
}
