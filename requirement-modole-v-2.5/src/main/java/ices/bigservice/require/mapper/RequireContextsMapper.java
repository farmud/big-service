package ices.bigservice.require.mapper;

import ices.bigservice.require.domain.RequireContext;
import org.apache.ibatis.annotations.*;

import java.util.List;

public interface RequireContextsMapper {
    @Insert("insert into require_contexts (require_id, `key`, `value`, node_id) " +
        "values (#{requireId}, #{key}, #{value}, #{nodeId})")
    void insert(int requireId, String key, String value, String nodeId);

    @Select("select * from require_contexts where require_id = #{requireId} and node_id=#{nodeId}")
    @Results({
        @Result(property = "requireId", column = "require_id"),
        @Result(property = "nodeId", column = "node_id")
    })
    List<RequireContext> getContextById(int requireId, @Param("nodeId") String nodeId);
}
