package com.example.demo.service.Impl;

import com.example.demo.dao.*;
import com.example.demo.pojo.*;
import com.example.demo.service.SPTemplateService;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.*;

/**
 * @author gym
 */
@Service
public class SPTemplateServiceImpl implements SPTemplateService {
    @Resource
    private SPTemplateMapper mapper;
    @Resource
    private com.example.demo.dao.spMapper spMapper;
    @Resource
    private SPTCategoryMappingMapper sptCategoryMappingMapper;
    @Resource
    private SPTPropertyMappingMapper sptPropertyMappingMapper;
    @Resource
    private SPTPropertyMappingOptionMapper sptPropertyMappingOptionMapper;

    @Override
    public int insertSPTemplate(SPTemplate sptemplate, Map<Integer, Boolean> categoryIds, List<SPTPropertyMapping> sptPropertyMappingList) {
        mapper.insertSelective(sptemplate);
        Integer sptId = sptemplate.getId();
        if (categoryIds != null && categoryIds.size() > 0) {
            for (Integer categoryId : categoryIds.keySet()) {
                boolean fullLink = categoryIds.get(categoryId);
                mapper.insertSPTCategoryMapping(sptId, categoryId, fullLink);
            }
        }
        if (sptPropertyMappingList != null && sptPropertyMappingList.size() > 0) {
            for (SPTPropertyMapping sptPropertyMapping : sptPropertyMappingList) {
                sptPropertyMapping.setSptId(sptId);
                mapper.insertSPTPropertyMapping(sptPropertyMapping);

                List<SPTPropertyMappingOption> options = sptPropertyMapping.getOptions();
                if (options != null && options.size() > 0) {
                    for (SPTPropertyMappingOption o : options) {
                        o.setSptId(sptId);
                        o.setSptPropertyId(sptPropertyMapping.getSptPropertyId());
                        mapper.insertSPTPropertyMappinOption(o);
                    }
                }
            }
        }

        return sptId;
    }

    @Override
    public void updateSPTemplate(SPTemplate sptemplate, Map<Integer, Boolean> categoryIds, List<SPTPropertyMapping> sptPropertyMappingList) {
        mapper.updateByPrimaryKeySelective(sptemplate);
        Integer sptId = sptemplate.getId();
        sptCategoryMappingMapper.deleteBySPTId(sptId);
        if (categoryIds != null && categoryIds.size() > 0) {
            for (Integer categoryId : categoryIds.keySet()) {
                boolean fullLink = categoryIds.get(categoryId);
                mapper.insertSPTCategoryMapping(sptId, categoryId, fullLink);
            }
        }
        sptPropertyMappingOptionMapper.deleteBySPTId(sptId);
        sptPropertyMappingMapper.deleteBySPTId(sptId);
        if (sptPropertyMappingList != null && sptPropertyMappingList.size() > 0) {
            for (SPTPropertyMapping sptPropertyMapping : sptPropertyMappingList) {
                sptPropertyMapping.setSptId(sptId);
                mapper.insertSPTPropertyMapping(sptPropertyMapping);

                List<SPTPropertyMappingOption> options = sptPropertyMapping.getOptions();
                if (options != null && options.size() > 0) {
                    for (SPTPropertyMappingOption o : options) {
                        o.setSptId(sptId);
                        o.setSptPropertyId(sptPropertyMapping.getSptPropertyId());
                        mapper.insertSPTPropertyMappinOption(o);
                    }
                }
            }
        }
    }

    @Override
    public SPTemplate searchSPTemplate(int id) {
        return mapper.selectByPrimaryKey(id);
    }

    @Override
    public List<SPTPropertyMapping> searchSPTemplateAndProperty(int id) {
        List<SPTPropertyMapping> result = sptPropertyMappingMapper.selectBySPTId(id);
        for (SPTPropertyMapping mapping : result) {
            List<SPTPropertyMappingOption> options = new ArrayList<>();
            options = sptPropertyMappingOptionMapper.selectBySPTIdAndPropId(mapping.getSptId(), mapping.getSptPropertyId());
            mapping.setOptions(options);
        }
        return result;
    }

    @Override
    public int updateSPTemplate(SPTemplate sptemplate) {
        return mapper.updateByPrimaryKey(sptemplate);
    }

    @Override
    public List<SPTemplate> getAllTemplates() {
        return mapper.getAllTemplates();
    }

    @Override
    public List<SPTemplate> queryWithConditions2(String name, String description) {
        List<SPTemplate> templates = mapper.queryWithConditions(name, description);
        return templates;
    }

    @Override
    public List<SPTemplate> queryWithConditions(String name, String description, String category) {
        List<SPTemplate> templates = mapper.queryWithConditions(name, description);
        List<SPTemplate> result = new ArrayList<SPTemplate>();
        String[] categories = category.split(",");
        for(SPTemplate template : templates) {
            List<String> cnames = new ArrayList<String>();
            for(SPTCategory c : template.getCategories()) {
                cnames.add(c.getName());
            }
            if(!Collections.disjoint(Arrays.asList(categories),cnames)){
                result.add(template);
            }
        }
        return result;
    }

    @Override
    public void deleteSPTemplateProperty(int id) {
        sptPropertyMappingMapper.deleteBySPTId(id);
        sptPropertyMappingOptionMapper.deleteBySPTId(id);
    }

    @Override
    public boolean delSPTByPrimaryId(int sptId) {
        sp sp = new sp();
        sp.setSptId(sptId);
        List<sp> list = spMapper.findspbyspt(sp);
        if (list.size() > 0) {
            return false;
        }
        sptCategoryMappingMapper.deleteBySPTId(sptId);
        sptPropertyMappingOptionMapper.deleteBySPTId(sptId);
        sptPropertyMappingMapper.deleteBySPTId(sptId);
        mapper.deleteByPrimaryKey(sptId);
        return true;
    }

}
