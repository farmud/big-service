package com.example.demo.dao;


import com.example.demo.pojo.SPTPropertyMappingOption;

import java.util.List;

/**
 * @author gym
 * @version 1.0
 * @date 2023/12/13 19:23
 */
public interface SPTPropertyMappingOptionMapper {
    List<SPTPropertyMappingOption> selectBySPTIdAndPropId(Integer sptId,Integer sptPropertyId);
    void deleteBySPTId(Integer id);
}
