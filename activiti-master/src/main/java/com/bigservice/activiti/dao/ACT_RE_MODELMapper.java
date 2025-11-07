package com.bigservice.activiti.dao;

import com.bigservice.activiti.pojo.ACT_RE_MODEL;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface ACT_RE_MODELMapper {
    int deleteByPrimaryKey(String id);

    int insert(ACT_RE_MODEL record);

    int insertSelective(ACT_RE_MODEL record);

    ACT_RE_MODEL selectByPrimaryKey(String id);

    int updateByPrimaryKeySelective(ACT_RE_MODEL record);

    int updateByPrimaryKey(ACT_RE_MODEL record);

    ACT_RE_MODEL find_model_id(@Param("id") String id);

    List<ACT_RE_MODEL> find_models_id(@Param("id") String id);
}