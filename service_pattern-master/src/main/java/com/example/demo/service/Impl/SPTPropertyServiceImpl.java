package com.example.demo.service.Impl;

import com.example.demo.dao.SPTPropertyMapper;
import com.example.demo.dao.SPTPropertyMappingMapper;
import com.example.demo.pojo.SPTProperty;
import com.example.demo.service.SPTPropertyService;
import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * @author gym
 */
@Service
public class SPTPropertyServiceImpl implements SPTPropertyService {
    @Autowired
    private SPTPropertyMapper mapper;
    @Autowired
    private SPTPropertyMappingMapper mappingMapper;

    @Override
    public int insertSPTProperty(SPTProperty sptProperty) {
        return mapper.insertSelective(sptProperty);
    }

    @Override
    public SPTProperty searchSPTProperty(int id) {
        return mapper.selectByPrimaryKey(id);
    }

    @Override
    public int updateSPTProperty(SPTProperty sptProperty) {
        return mapper.updateByPrimaryKeySelective(sptProperty);
    }

    @Override
    public List<SPTProperty> getAllProperties() {
        return mapper.getAllProperties();
    }

    @Override
    public boolean delSPTCategory(int id) {
        List<SPTProperty> list = mappingMapper.selectByByPropertyId(id);
        if(list.size()>0){
            return false;
        }
        mapper.deleteByPrimaryKey(id);
        return true;
    }

    @Override
    public List<SPTProperty> getPropertiesbyQuery(SPTProperty sptProperty) {
        return mapper.getPropertiesByQuery(sptProperty);
    }
}
