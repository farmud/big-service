package ices.bigservice.require.mapper;

import ices.bigservice.require.domain.RequirePatternInfo;
import org.apache.ibatis.annotations.*;

import java.util.List;
import java.util.Set;

public interface RequirePatternMapper {

    @Insert("insert into require_pattern_detail (goal_id, rp_id) values (#{goalId}, #{rpId})")
    int insertRpGoal(@Param("rpId") int rpId, @Param("goalId") int goalId);


    @Insert("insert into require_pattern(name, frequency, description, domain, timestamp, support, fresh, md5) " +
            "values (#{name}, #{frequency}, #{description}, #{domain}, #{timestamp}, #{support}, #{fresh}, #{md5})")
    @Options(useGeneratedKeys = true, keyProperty = "rpId", keyColumn = "rp_id")
    int insertRPInfo(RequirePatternInfo info);

    @Update("update require_pattern set name=#{info.name}, description=#{info.description}, domain=#{info.domain}," +
            "support=#{info.support}, md5=#{info.md5} where rp_id=#{rpId}")
    void updateRpInfo(RequirePatternInfo info, @Param("rpId") int rpId);

    @Delete("delete from require_pattern_detail where rp_id = #{rpId}")
    void deleteRpGoalMap(@Param("rpId") int rpId);

    @Select("select * from require_pattern")
    @Results({
            @Result(property = "rpId", column = "rp_id"),
    })
    List<RequirePatternInfo> getAllInfo();

    @Select("select * from require_pattern where rp_id=#{rpId}")
    @Results({
            @Result(property = "rpId", column = "rp_id"),
    })
    RequirePatternInfo getInfoByRpId(@Param("rpId") int rpId);

    @Select("select goal_id from require_pattern_detail where rp_id = #{rpId}")
    @Deprecated
    // TODO 确认弃用应该删除
    List<Integer> getGoalIdByRpId(@Param("rpId") int rpId);

    @Select("select * from require_pattern where name like #{name}")
    @Results({
            @Result(property = "rpId", column = "rp_id"),
    })
    @Deprecated
    // TODO 去人弃用后应该删除
    List<RequirePatternInfo> searchRpByRPName(@Param("name") String name);

    @Select("select rp_id from require_pattern where md5 = #{md5}")
    Integer searchRequireByMd5(@Param("md5") String md5);

    @Update("update require_pattern set support=#{support}, fresh=#{fresh} where rp_id=#{rpId}")
    void updateMineRpInfo(RequirePatternInfo info);

    @Update("<script>" +
            "update require_pattern set frequency=frequency+1 where rp_id in" +
            "<foreach collection='rpIds' item='id' open='(' separator=',' close=')'>"+
            "#{id}"+
            "</foreach>"+
            "</script>")
    void frequencyIncrease(@Param("rpIds") Set<Integer> rpIds);
}

