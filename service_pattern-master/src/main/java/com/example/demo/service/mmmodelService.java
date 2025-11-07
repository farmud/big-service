package com.example.demo.service;

import com.example.demo.pojo.mmmodelKey;
import com.example.demo.pojo.mmmodelWithBLOBs;

public interface mmmodelService {
    int insertModel(mmmodelWithBLOBs model);

    mmmodelWithBLOBs selectModel(mmmodelKey key);

    int updateModel(mmmodelWithBLOBs model);

    int deleteModel(mmmodelKey key);
}
