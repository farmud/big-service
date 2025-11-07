package ices.bigservice.require.mapper;

import ices.bigservice.require.config.handle.RequireStateHandle;
import ices.bigservice.require.domain.RequireInfo;
import org.apache.ibatis.annotations.*;

import java.util.Date;
import java.util.List;
import java.util.Set;

public interface UserRequireMapper {
    @Insert("insert into user_require(user_id, timestamp, state, node_id) " +
        "values (#{userId}, #{timestamp}, #{state}, #{nodeId})")
    @Options(useGeneratedKeys = true, keyProperty = "requireId", keyColumn = "require_id")
    int insert(RequireInfo requireInfo);

    @Insert("insert into user_require(user_id, timestamp, state, node_id, require_id, service_scheme_url) " +
        "values (#{userId}, #{timestamp}, #{state}, #{nodeId}, #{requireId}, #{serviceSchemeUrl})")
    void backup(RequireInfo requireInfo);

    @Select("select count(require_id) from user_require " +
        "where require_id=#{requireId} and node_id=#{nodeId}")
    int exist(RequireInfo requireInfo);

    @Select("select * from user_require where user_id=#{userId}")
    @Results({
        @Result(property = "userId", column = "user_id"),
        @Result(property = "requireId", column = "require_id"),
        @Result(property = "timestamp", column = "timestamp"),
        @Result(property = "serviceSchemeUrl", column = "service_scheme_url"),
        @Result(property = "state", column = "state", typeHandler = RequireStateHandle.class),
        @Result(property = "nodeId", column = "node_id")
    })
    List<RequireInfo> queryByUserId(@Param("userId") String userId);
    @Select("select require_id from user_require " +
            "where user_id like #{userId}  and state=#{state}")
    Set<Integer> findUserRequireIdsByDetail2(@Param("userId") String userId, @Param("state") int state);
    @Select("select require_id from user_require " +
            "where user_id like #{userId}")
    Set<Integer> findUserRequireIdsByDetail(@Param("userId") String userId);
    @Select("select * from user_require where timestamp > #{start} and timestamp < #{end} and state != 4")
    @Results({
        @Result(property = "userId", column = "user_id"),
        @Result(property = "requireId", column = "require_id"),
        @Result(property = "timestamp", column = "timestamp"),
        @Result(property = "serviceSchemeUrl", column = "service_scheme_url"),
        @Result(property = "state", column = "state", typeHandler = RequireStateHandle.class),
        @Result(property = "nodeId", column = "node_id")

    })
    List<RequireInfo> getAll(Date start, Date end);


    @Select("select * from user_require where require_id=#{requireId} and node_id=#{nodeId}")
    @Results({
        @Result(property = "userId", column = "user_id"),
        @Result(property = "requireId", column = "require_id"),
        @Result(property = "timestamp", column = "timestamp"),
        @Result(property = "serviceSchemeUrl", column = "service_scheme_url"),
        @Result(property = "state", column = "state", typeHandler = RequireStateHandle.class),
        @Result(property = "nodeId", column = "node_id")

    })
    RequireInfo queryByRequireId(@Param("requireId") int requireId, @Param("nodeId") String nodeId);

    @Update("update user_require set state=1, match_result=#{matchResult} where require_id = #{requireId}")
    void updateMatchResult(@Param("requireId") int requireId, @Param("matchResult") String matchResult);

    @Select("select match_result from user_require where require_id = #{requireId}")
    String getMatchResult(@Param("requireId") int requireId);

    @Select({
        "<script>",
        "select",
        "timestamp",
        "from user_require",
        "where require_id in",
        "<foreach collection='ids' item='id' open='(' separator=',' close=')'>",
        "#{id}",
        "</foreach>",
        "</script>"
    })
    List<Date> getDatesByRequireIds(@Param("ids") List<Integer> ids);

    @Delete("delete from user_require where require_id = #{requireId} and node_id=#{nodeId}")
    void deleteUserRequire(@Param("requireId") int requireId, @Param("nodeId") String nodeId);
}
