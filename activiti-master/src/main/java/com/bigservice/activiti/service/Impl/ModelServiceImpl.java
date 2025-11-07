package com.bigservice.activiti.service.Impl;

import com.bigservice.activiti.dao.ACT_GE_BYTEARRAYMapper;
import com.bigservice.activiti.dao.ACT_RE_MODELMapper;
import com.bigservice.activiti.pojo.ACT_GE_BYTEARRAY;
import com.bigservice.activiti.pojo.ACT_RE_MODEL;
import com.bigservice.activiti.service.ModelService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.nio.charset.StandardCharsets;
import java.util.List;

@Service
public class ModelServiceImpl implements ModelService {
    @Autowired
    private ACT_RE_MODELMapper modelMapper;
    @Autowired
    private ACT_GE_BYTEARRAYMapper sourceMapper;

    @Override
    public ACT_RE_MODEL find_model_id(String id){
        return modelMapper.find_model_id(id);
    }

    @Override
    public ACT_GE_BYTEARRAY find_model_source(String id){
        return sourceMapper.find_model_source(id);
    }

    @Override
    public int add_bytearray(String id){
        ACT_GE_BYTEARRAY source = new ACT_GE_BYTEARRAY();
        source.setId(id + "1");
        source.setRev(1);
        source.setName("source");
        String str = "{\"id\":\"canvas\",\"resourceId\":\"canvas\",\"stencilset\":{\"namespace\":\"http://b3mn.org/stencilset/bpmn2.0#\"}}";
        source.setBytes(str.getBytes(StandardCharsets.UTF_8));
        sourceMapper.insertSelective(source);

        ACT_GE_BYTEARRAY extra_source = new ACT_GE_BYTEARRAY();
        extra_source.setId(id + "2");
        extra_source.setRev(1);
        extra_source.setName("source-extra");
        return sourceMapper.insertSelective(extra_source);
    }

    @Override
    public int add_model(String id, String name){
        ACT_RE_MODEL model = new ACT_RE_MODEL();
        model.setId(id);
        model.setRev(1);
        model.setName(name);
        model.setVersion(1);
        model.setMetaInfo("{\"name\":\"" + name + "\",\"revision\":1,\"description\":\"\"}");
        model.setEditorSourceValueId(id + "1");
        model.setEditorSourceExtraValueId(id + "2");
        return modelMapper.insertSelective(model);
    }

    @Override
    public int del_model(String id){
        return modelMapper.deleteByPrimaryKey(id);
    }

    @Override
    public int del_bytearray(String id){
        return sourceMapper.deleteByPrimaryKey(id);
    }
    @Override
    public int update_model(ACT_RE_MODEL model){
        return modelMapper.updateByPrimaryKeySelective(model);
    }

    @Override
    public int add_bytearray(String id, String str){
        ACT_GE_BYTEARRAY source = new ACT_GE_BYTEARRAY();
        source.setId(id + "1");
        source.setRev(1);
        source.setName("source");
        source.setBytes(str.getBytes(StandardCharsets.UTF_8));
        sourceMapper.insertSelective(source);

        ACT_GE_BYTEARRAY extra_source = new ACT_GE_BYTEARRAY();
        extra_source.setId(id + "2");
        extra_source.setRev(1);
        extra_source.setName("source-extra");
        return sourceMapper.insertSelective(extra_source);
    }

    @Override
    public List<ACT_RE_MODEL> find_models_id(String id){
        return modelMapper.find_models_id(id);
    }
}
