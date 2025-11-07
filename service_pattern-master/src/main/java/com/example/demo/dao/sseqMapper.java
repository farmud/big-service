package com.example.demo.dao;

import com.example.demo.pojo.sseq;

import java.util.List;

public interface sseqMapper {
    int insert(sseq record);

    int insertSelective(sseq record);

    List<sseq> selectsseq(sseq record);
}