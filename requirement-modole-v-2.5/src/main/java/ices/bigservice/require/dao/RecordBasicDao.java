package ices.bigservice.require.dao;

import ices.bigservice.require.mapper.RecordMapper;
import org.springframework.stereotype.Repository;

import javax.annotation.Resource;

/**
 * @author gym
 * @version 1.0
 * @date 2024/5/5 0:25
 */
@Repository
public class RecordBasicDao {
    @Resource
    protected RecordMapper recordMapper;



}
