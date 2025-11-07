package com.example.demo.service.Impl;

import com.example.demo.dao.mmmodelMapper;
import com.example.demo.pojo.mmmodelKey;
import com.example.demo.pojo.mmmodelWithBLOBs;
import com.example.demo.service.mmmodelService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class mmmodelServiceImpl implements mmmodelService {
    @Autowired
    private mmmodelMapper mmmodelmapper;

    @Override
    public int insertModel(mmmodelWithBLOBs model){
        return mmmodelmapper.insert(model);
    }

    @Override
    public mmmodelWithBLOBs selectModel(mmmodelKey key) {
        return mmmodelmapper.selectByPrimaryKey(key);
    }

    @Override
    public int updateModel(mmmodelWithBLOBs model) {
        return mmmodelmapper.updateByPrimaryKeyWithBLOBs(model);
    }

    @Override
    public int deleteModel(mmmodelKey key) {
        return mmmodelmapper.deleteByPrimaryKey(key);
    }
}
