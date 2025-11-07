package com.hit.bsp.center.mapper;

import com.hit.bsp.dao.NodeInfo;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface NodeInfoMapper {
    @Results(id = "nodeInfo", value = {
            @Result(id=true, column = "node_id", property = "id"),
            @Result(column = "node_ip", property = "ip"),
            @Result(column = "node_location", property = "location"),
            @Result(column = "node_description", property = "description")
    })
    @Select("select * from node_info")
    List<NodeInfo> getAllNodeInfo();

    @Insert("insert into node_info (node_id, node_ip, node_location, node_description) VALUES (#{id}, #{ip}, #{location}, #{description})")
    int addNodeInfo(NodeInfo nodeInfo);

    @Update("update node_info set node_ip=#{ip}, node_location=#{location}, node_description=#{description} where node_id=#{id}")
    int updateNodeInfo(NodeInfo nodeInfo);

    @Delete("delete from node_info where node_id=#{id}")
    int deleteNodeInfo(String id);

    @Results({
            @Result(id=true, column = "node_id", property = "id"),
            @Result(column = "node_ip", property = "ip"),
            @Result(column = "node_location", property = "location"),
            @Result(column = "node_description", property = "description")
    })
    @Select("select * from node_info where node_id=#{id}")
    NodeInfo getNodeInfo(String id);

}
