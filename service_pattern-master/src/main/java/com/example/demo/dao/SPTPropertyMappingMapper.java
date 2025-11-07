package com.example.demo.dao;

import com.example.demo.pojo.SPTProperty;
import com.example.demo.pojo.SPTPropertyMapping;

import java.util.List;

/**
 * @author gym
 * @version 1.0
 * @date 2023/12/13 17:15
 */
public interface SPTPropertyMappingMapper {
    List<SPTPropertyMapping> selectBySPTId(Integer id);
    void deleteBySPTId(Integer id);

    List<SPTProperty> selectByByPropertyId(int id);
}
