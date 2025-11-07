package com.example.demo.dao;

import com.example.demo.pojo.solution;

public interface solutionMapper {
    int deleteByPrimaryKey(String sid);

    int insert(solution record);

    int insertSelective(solution record);

    solution selectByPrimaryKey(String sid);

    int updateByPrimaryKeySelective(solution record);

    int updateByPrimaryKey(solution record);
}