package ices.bigservice.require.mapper;

import ices.bigservice.require.config.handle.RequireStateHandle;
import ices.bigservice.require.domain.Goal;
import ices.bigservice.require.domain.RequireInfo;
import org.apache.ibatis.annotations.*;

import java.util.Date;
import java.util.List;
import java.util.Set;

public interface GoalMapper {
    @Insert("insert into goal(content, parent_id, require_id, rp_id, node_id) " +
        "values (#{content}, #{parentId}, #{requireId}, #{rpId}, #{nodeId})")
    @Options(useGeneratedKeys = true, keyProperty = "goalId", keyColumn = "goal_id")
    int insert(Goal goal);

    @Insert("insert into goal(content, parent_id, require_id, rp_id, node_id, goal_id) " +
        "values (#{content}, #{parentId}, #{requireId}, #{rpId}, #{nodeId}, #{goalId})")
    void backup(Goal goal);

    @Select("select * from goal where require_id=#{requireId} and rp_id=#{rpId} and node_id=#{nodeId}")
    @Results({
        @Result(property = "goalId", column = "goal_id"),
        @Result(property = "parentId", column = "parent_id"),
        @Result(property = "requireId", column = "require_id"),
        @Result(property = "rpId", column = "rp_id"),
        @Result(property = "nodeId", column = "node_id")
    })
    List<Goal> getGoalsByRequireIdRpId(@Param("requireId") int requireId,
                                       @Param("rpId") int rpId,
                                       @Param("nodeId") String nodeId);

    @Select("select * from goal where require_id=#{requireId} ")
    @Results({
            @Result(property = "goalId", column = "goal_id"),
            @Result(property = "parentId", column = "parent_id"),
            @Result(property = "requireId", column = "require_id"),
            @Result(property = "rpId", column = "rp_id"),
            @Result(property = "nodeId", column = "node_id")
    })
    List<Goal> getGoalsByRequireId(@Param("requireId") int requireId);


    @Select("select * from goal where goal_id=#{goalId}")
    @Results({
        @Result(property = "goalId", column = "goal_id"),
        @Result(property = "parentId", column = "parent_id"),
        @Result(property = "requireId", column = "require_id"),
        @Result(property = "rpId", column = "rp_id"),
        @Result(property = "nodeId", column = "node_id")
    })
    Goal getGoalByGoalId(@Param("goalId") int goalId);

    @Select("select require_id from goal natural join user_require " +
        "where user_id like #{userId} and content like #{detail} and state=#{state}")
    Set<Integer> findUserRequireIdsByDetail2(@Param("userId") String userId, @Param("detail") String detail, @Param("state") int state);
    @Select("select require_id from goal natural join user_require " +
            "where user_id like #{userId} and content like #{detail}")
    Set<Integer> findUserRequireIdsByDetail(@Param("userId") String userId, @Param("detail") String detail);
    @Select("select require_id from goal natural join user_require " +
        "where content like #{detail} and state=#{state}")
    Set<Integer> findRequireIds(@Param("detail") String detail, @Param("state") int state);


    @Select("select require_id, node_id from goal natural join user_require where" +
        " content = #{detail} and #{start} < timestamp and timestamp < #{end}")
    @Results({
        @Result(property = "requireId", column = "require_id"),
        @Result(property = "nodeId", column = "node_id")
    })
    List<RequireInfo> findRequireIdsByDetail(@Param("detail") String detail,
                                            @Param("start") Date start,
                                            @Param("end") Date end);

    @Select("select rp_id from goal where content like #{detail} and require_id=-1")
    List<Integer> getRpIdByDetail(@Param("detail") String detail);

    @Select("select rp_id from goal where content = #{content} and require_id=-1 and parent_id = -1")
    List<Integer> getRpIdByRootContent(@Param("content") String content);

    @Update("update user_require set state=2, service_scheme_url=#{url} " +
        "where require_id = #{requireId} and node_id = #{nodeId}")
    void updateState(@Param("requireId") int requireId, @Param("url") String url, @Param("nodeId") String nodeId);

    @Update("update user_require set state=0 where require_id = #{requireId} and node_id = #{nodeId}")
    void saveConfirmState(@Param("requireId") int requireId, @Param("nodeId") String nodeId);

    @Update("update user_require set state=4 where require_id = #{requireId} and node_id = #{nodeId}")
    void tmpSaveState(@Param("requireId") int requireId, @Param("nodeId") String nodeId);

    @Delete("DELETE FROM goal where require_id = #{requireId} and node_id=#{nodeId}")
    void deleteRequireById(@Param("requireId") int requireId, @Param("nodeId") String nodeId);

    @Delete("DELETE FROM goal where rp_id = #{rpId}")
    void deleteRpById(@Param("rpId") int rpId);

    @Select("select goal_id from goal where require_id = #{id} and node_id=#{nodeId}")
    Set<Integer> getGoalIdsByRequireId(@Param("id") int requireId, @Param("nodeId") String nodeId);

    @Select("select goal_id from goal where rp_id = #{id}")
    Set<Integer> getGoalIdsByRpId(@Param("id") int rpId);


    //TODO 这里应不应该做成like的形式
    @Select("<script> " +
        "select goal_id from goal where content in " +
        "<foreach collection='goals' item='goal' open='(' separator=',' close=')'>" +
        "#{goal}" +
        "</foreach>" +
        "</script>")
    Set<Integer> getGoalIdByContents(@Param("goals") Set<String> goals);

    @Select("<script> " +
        "select content,count(content) from goal where goal_id in " +
        "<foreach collection='goalIds' item='goalId' open='(' separator=',' close=')'>" +
        "#{goalId}" +
        "</foreach>" +
        "group by content order by count(content) desc" +
        "</script>")
    List<String> getContentByIds(@Param("goalIds") Set<Integer> goalIds);

}
