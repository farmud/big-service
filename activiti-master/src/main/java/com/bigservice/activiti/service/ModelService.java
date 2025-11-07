package com.bigservice.activiti.service;

import com.bigservice.activiti.pojo.ACT_GE_BYTEARRAY;
import com.bigservice.activiti.pojo.ACT_RE_MODEL;

import java.util.List;

public interface ModelService {
    ACT_RE_MODEL find_model_id(String id);

    ACT_GE_BYTEARRAY find_model_source(String id);

    int add_bytearray(String id);

    int add_model(String id, String name);

    int del_model(String id);

    int del_bytearray(String id);

    int update_model(ACT_RE_MODEL model);

    int add_bytearray(String id, String str);

    List<ACT_RE_MODEL> find_models_id(String id);
}
