package ices.bigservice.require.service;

import ices.bigservice.require.domain.RecordBasic;
import ices.bigservice.require.domain.RecordHealth;
import ices.bigservice.require.domain.RequirePatternRecordHealth;
import ices.bigservice.require.mapper.RecordMapper;
import ices.bigservice.require.mapper.RequirePatternRecordHealthMapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;

/**
 * @author gym
 * @version 1.0
 * @date 2024/5/5 0:28
 */
@Service
@Transactional
public class RecordService {
    @Resource
    private RecordMapper recordMapper;
    @Resource
    private RequirePatternRecordHealthMapper requirePatternRecordHealthMapper;

    public int insert(RecordBasic recordBasic) {
        return recordMapper.insertRecordBasic(recordBasic);
    }

    public int insert(RecordHealth recordHealth) {
        return recordMapper.insertRecordHealth(recordHealth);
    }


    public RecordBasic getRecordBasic(String userId) {
        return recordMapper.selectRecordBasic(userId);

    }

    public RecordHealth getRecordHealth(String userId) {
        return recordMapper.selectRecordHealth(userId);

    }

    public int insert(RequirePatternRecordHealth rphp){
        return requirePatternRecordHealthMapper.insertRequirePatternRecordHealth(rphp);
    }

    public RequirePatternRecordHealth getRequirePatternRecordHealth(int rpId){
        return requirePatternRecordHealthMapper.selectRequirePatternRecordHealth(rpId);

    }
}
