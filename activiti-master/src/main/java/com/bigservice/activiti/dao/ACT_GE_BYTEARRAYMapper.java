package com.bigservice.activiti.dao;

import com.bigservice.activiti.pojo.ACT_GE_BYTEARRAY;
import org.apache.ibatis.annotations.Param;

public interface ACT_GE_BYTEARRAYMapper {
    int deleteByPrimaryKey(String id);

    int insert(ACT_GE_BYTEARRAY record);

    int insertSelective(ACT_GE_BYTEARRAY record);

    ACT_GE_BYTEARRAY selectByPrimaryKey(String id);

    int updateByPrimaryKeySelective(ACT_GE_BYTEARRAY record);

    int updateByPrimaryKeyWithBLOBs(ACT_GE_BYTEARRAY record);

    int updateByPrimaryKey(ACT_GE_BYTEARRAY record);

    ACT_GE_BYTEARRAY find_model_source(@Param("id") String id);
}