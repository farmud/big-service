package com.example.demo.service;

import com.example.demo.pojo.SPTProperty;
import com.github.pagehelper.Page;

import java.util.List;

/**
 * @author gym
 */
public interface SPTPropertyService {
    int insertSPTProperty(SPTProperty sptProperty);

    SPTProperty searchSPTProperty(int id);

    int updateSPTProperty(SPTProperty sptProperty);

    List<SPTProperty> getAllProperties();

    List<SPTProperty> getPropertiesbyQuery(SPTProperty sptProperty);

    boolean delSPTCategory(int id);
}
