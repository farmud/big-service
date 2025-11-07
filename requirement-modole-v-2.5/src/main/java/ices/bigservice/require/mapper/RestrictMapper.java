package ices.bigservice.require.mapper;

import ices.bigservice.require.domain.Restrict;
import org.apache.ibatis.annotations.*;

import java.util.Date;
import java.util.List;
import java.util.Set;

public interface RestrictMapper {
    @Insert("insert into goal_constraint" +
        "(goal_id, `key`, value_type, min_num_value, max_num_value, unit, string_value, node_id) " +
        "values (#{goalId}, #{key}, #{valueType}, #{minValue}, #{maxValue}, #{unit}, #{value}, #{nodeId})")
    void insert(Restrict restrict);

    @Select("select * from goal_constraint where goal_id=#{goalId}")
    @Results({
        @Result(property = "goalId", column = "goal_id"),
        @Result(property = "valueType", column = "value_type"),
        @Result(property = "minValue", column = "min_num_value"),
        @Result(property = "maxValue", column = "max_num_value"),
        @Result(property = "value", column = "string_value"),
        @Result(property = "nodeId", column = "node_id")
    })
    List<Restrict> getRestrictById(@Param("goalId") int goalId);

    @Update("update goal_constraint set unit = #{targetId} where goal_id=#{restrict.goalId} and value_type='after' " +
        "and unit=#{restrict.unit} and string_value=#{restrict.value}")
    void updateTimeRes(Restrict restrict, @Param("targetId") int targetId);

    @Select("<script>" +
        "select * from goal_constraint where node_id=#{nodeId} and goal_id in" +
        "<foreach collection='goalIds' item='id' open='(' separator=',' close=')'>" +
        "#{id}" +
        "</foreach>" +
        "</script>")
    @Results({
        @Result(property = "goalId", column = "goal_id"),
        @Result(property = "valueType", column = "value_type"),
        @Result(property = "minValue", column = "min_num_value"),
        @Result(property = "maxValue", column = "max_num_value"),
        @Result(property = "value", column = "string_value"),
        @Result(property = "nodeId", column = "node_id")
    })
    Set<Restrict> getRestrictByIds(@Param("goalIds") Set<Integer> goalIds, @Param("nodeId") String nodeId);


    @Select("<script>" +
        "select goal_id from goal_constraint where `key` in" +
        "<foreach collection='keys' item='key' open='(' separator=',' close=')'>" +
        "#{key}" +
        "</foreach>" +
        "</script>")
    @Results({
        @Result(property = "goalId", column = "goal_id")
    })
    Set<Integer> getRestrictIdByKeys(@Param("keys") Set<String> keys);

    @Delete("<script>" +
        "delete from goal_constraint where node_id=#{nodeId} and goal_id in" +
        "<foreach collection='goalIds' item='id' open='(' separator=',' close=')'>" +
        "#{id}" +
        "</foreach>" +
        "</script>")
    void deleteRestrictsByIds(@Param("goalIds") Set<Integer> goalIds, @Param("nodeId") String nodeId);
}
