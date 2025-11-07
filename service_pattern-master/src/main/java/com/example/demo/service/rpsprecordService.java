package com.example.demo.service;

import com.example.demo.pojo.rpsprecord;
import com.example.demo.pojo.rpsprecordKey;

import java.util.List;

public interface rpsprecordService {
    int insertrecord(rpsprecord rpsprecord);
    int delrecord(rpsprecordKey key);
    List<rpsprecord> findtimesandp(rpsprecordKey key);
    List<rpsprecord> findrpsp(String rpName,String spName);
}
