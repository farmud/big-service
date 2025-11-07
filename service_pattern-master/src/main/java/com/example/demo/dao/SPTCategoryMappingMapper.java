package com.example.demo.dao;

import com.example.demo.pojo.SPTCategoryMapping;

import java.util.List;

/**
 * @author gym
 * @version 1.0
 * @date 2023/12/13 21:01
 */
public interface SPTCategoryMappingMapper {
    void deleteBySPTId(Integer id);
    List<SPTCategoryMapping> selectByCategoryId(Integer id);
}
