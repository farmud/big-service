package ices.bigservice.require.mapper;

import ices.bigservice.require.domain.OptTarget;
import org.apache.ibatis.annotations.*;

import java.util.List;
import java.util.Set;

public interface OptTargetMapper {
    @Insert("insert into opt_target (goal_id, name, weight, node_id) " +
        "values ( #{goalId}, #{name}, #{weight}, #{nodeId})")
    void insert(OptTarget target);

    @Select("select * from opt_target where goal_id = #{goalId}")
    @Results({
        @Result(property = "goalId", column = "goal_id"),
        @Result(property = "nodeId", column = "node_id")
    })
    List<OptTarget> getTargetById(@Param("goalId") int goalId);

    @Delete("<script>" +
        "delete from opt_target where node_id=#{nodeId} and goal_id in" +
        "<foreach collection='goalIds' item='id' open='(' separator=',' close=')'>" +
        "#{id}" +
        "</foreach>" +
        "</script>")
    void deleteTargetsByIds(@Param("goalIds") Set<Integer> goalIds, @Param("nodeId") String nodeId);

    @Select("<script>" +
        "select * from opt_target where node_id=#{nodeId} and goal_id in" +
        "<foreach collection='goalIds' item='id' open='(' separator=',' close=')'>" +
        "#{id}" +
        "</foreach>" +
        "</script>")
    @Results({
        @Result(property = "goalId", column = "goal_id"),
        @Result(property = "nodeId", column = "node_id")
    })
    List<OptTarget> getTargetsByIds(@Param("goalIds") Set<Integer> goalIds, @Param("nodeId") String nodeId);
}
