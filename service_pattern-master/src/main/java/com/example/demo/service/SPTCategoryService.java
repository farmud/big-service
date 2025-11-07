package com.example.demo.service;

import com.example.demo.pojo.SPTCategory;

import java.util.List;

/**
 * @author gym
 */
public interface SPTCategoryService {
    int insertSPTCategory(SPTCategory sptCategory);

    SPTCategory searchSPTCategory(int id);

    int updateSPTCategory(SPTCategory sptCategory);

    List<SPTCategory> getAllCategories();

    boolean delSPTCategory(SPTCategory sptCategory);

    List<SPTCategory> getAllChildren(int parentId);
}
