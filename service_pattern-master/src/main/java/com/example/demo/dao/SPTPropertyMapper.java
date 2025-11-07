package com.example.demo.dao;

import com.example.demo.pojo.SPTProperty;

import java.util.List;

/**
 * @author gym
 */
public interface SPTPropertyMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SPTProperty record);

    int insertSelective(SPTProperty record);

    SPTProperty selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SPTProperty record);

    int updateByPrimaryKey(SPTProperty record);

    List<SPTProperty> getAllProperties();

    List<SPTProperty> getPropertiesByName(String name);

    List<SPTProperty> getPropertiesByQuery(SPTProperty sptProperty);
}
