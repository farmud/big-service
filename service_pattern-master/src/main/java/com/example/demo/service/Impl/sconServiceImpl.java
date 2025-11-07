package com.example.demo.service.Impl;

import com.example.demo.dao.sconMapper;
import com.example.demo.pojo.scon;
import com.example.demo.pojo.sconKey;
import com.example.demo.service.sconService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class sconServiceImpl implements sconService {
    @Autowired
    private sconMapper sconmapper;

    @Override
    public scon selectscon(sconKey key){
        return sconmapper.selectByPrimaryKey(key);
    }

    @Override
    public int insertscon(scon scon){
        return sconmapper.insertSelective(scon);
    }
}
