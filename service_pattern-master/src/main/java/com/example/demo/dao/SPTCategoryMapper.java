package com.example.demo.dao;

import com.example.demo.pojo.SPTCategory;

import java.util.List;

/**
 * @author gym
 */
public interface SPTCategoryMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SPTCategory record);

    int insertSelective(SPTCategory record);

    SPTCategory selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SPTCategory record);

    int updateByPrimaryKey(SPTCategory record);

    List<SPTCategory> getAllCategories();

    List<SPTCategory> getAllChildren(Integer parentId);
}
