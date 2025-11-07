package com.example.demo.service;

import com.example.demo.pojo.SPTPropertyMapping;
import com.example.demo.pojo.SPTemplate;
import com.github.pagehelper.Page;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

/**
 * @author gym
 */
public interface SPTemplateService {
    int insertSPTemplate(SPTemplate sptemplate, Map<Integer, Boolean> categoryIds, List<SPTPropertyMapping> sptPropertyMappingList);

    void updateSPTemplate(SPTemplate sptemplate, Map<Integer, Boolean> categoryIds, List<SPTPropertyMapping> sptPropertyMappingList);
    SPTemplate searchSPTemplate(int id);
    List<SPTPropertyMapping> searchSPTemplateAndProperty(int id);

    int updateSPTemplate(SPTemplate sptemplate);

    List<SPTemplate> getAllTemplates();

    List<SPTemplate> queryWithConditions2(String name, String description);

    List<SPTemplate> queryWithConditions(String name, String description, String category);

    void deleteSPTemplateProperty(int id);

    boolean delSPTByPrimaryId(int id);
}
