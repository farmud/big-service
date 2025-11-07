package com.example.demo.dao;

import com.example.demo.pojo.SPTCategory;
import com.example.demo.pojo.SPTPropertyMapping;
import com.example.demo.pojo.SPTPropertyMappingOption;
import com.example.demo.pojo.SPTemplate;
import org.apache.ibatis.annotations.Param;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;

import java.util.List;

/**
 * @author gym
 */
public interface SPTemplateMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(SPTemplate record);

    int insertSelective(SPTemplate record);

    SPTemplate selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SPTemplate record);

    int updateByPrimaryKey(SPTemplate record);

    List<SPTemplate> getAllTemplates();

    int insertSPTCategoryMapping(Integer sptId, Integer categoryId, Boolean fullLink);

    int insertSPTPropertyMapping(SPTPropertyMapping sptPropertyMapping);

    int insertSPTPropertyMappinOption(SPTPropertyMappingOption sptPropertyMappinOption);

    List<SPTemplate> queryWithConditions(String name, String description);

}
