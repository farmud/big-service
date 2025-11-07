package com.example.demo.dao;

import com.example.demo.pojo.sp;
import com.example.demo.pojo.sp_old;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface spMapper {
    int deleteByPrimaryKey(String spId);

    int insert(sp record);

    int insertSelective(sp record);

    sp selectByPrimaryKey(String spId);

    int updateByPrimaryKeySelective(sp record);

    int updateByPrimaryKey(sp record);

    List findsp();

    List findspbyid(@Param("spid") String spid);

    List<sp> findspbyall(@Param("sp") sp sp);

    List<sp> findspbyspt(sp sp);

    List<sp> findprocessbyall(@Param("sp") sp sp);

    List findspid();

    List findspname();

    List findspfunc();

    List findspfield();

    int addsp(@Param("sp") sp sp);

    int delsp(@Param("sp") sp sp);

    int updatesp(@Param("sp") sp_old sp_old);

}