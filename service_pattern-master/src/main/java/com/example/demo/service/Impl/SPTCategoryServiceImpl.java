package com.example.demo.service.Impl;

import com.example.demo.dao.SPTCategoryMapper;
import com.example.demo.dao.SPTCategoryMappingMapper;
import com.example.demo.pojo.SPTCategory;
import com.example.demo.pojo.SPTCategoryMapping;
import com.example.demo.service.SPTCategoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * @author gym
 */
@Service
public class SPTCategoryServiceImpl implements SPTCategoryService {
    @Autowired
    private SPTCategoryMapper mapper;
    @Autowired
    private SPTCategoryMappingMapper mappingMapper;

    @Override
    public int insertSPTCategory(SPTCategory sptCategory) {
        if(sptCategory.getParentId()!=0) {
            SPTCategory parent = mapper.selectByPrimaryKey(sptCategory.getParentId());
            parent.setChildrenCount(parent.getChildrenCount() + 1);
            mapper.updateByPrimaryKeySelective(parent);
        }
        return mapper.insertSelective(sptCategory);
    }

    @Override
    public SPTCategory searchSPTCategory(int id) {
        return mapper.selectByPrimaryKey(id);
    }

    @Override
    public int updateSPTCategory(SPTCategory sptCategory) {
        return mapper.updateByPrimaryKeySelective(sptCategory);
    }

    @Override
    public List<SPTCategory> getAllCategories() {
        return mapper.getAllCategories();
    }

    @Override
    public boolean delSPTCategory(SPTCategory sptCategory) {
        List<SPTCategoryMapping> list= mappingMapper.selectByCategoryId(sptCategory.getId());
        if(list.size()>0){
            return false;
        }
        if(sptCategory.getParentId()!=0) {
            SPTCategory parent = mapper.selectByPrimaryKey(sptCategory.getParentId());
            parent.setChildrenCount(parent.getChildrenCount() - 1);
            mapper.updateByPrimaryKeySelective(parent);
        }
        mapper.deleteByPrimaryKey(sptCategory.getId());
        return true;
    }

    @Override
    public List<SPTCategory> getAllChildren(int parentId) {
        return mapper.getAllChildren(parentId);
    }
}
