package com.example.demo.Controller.VO;

import com.example.demo.pojo.SPTPropertyMapping;
import lombok.Getter;
import lombok.Setter;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * @author gym
 * @version 1.0
 * @date 2023/12/11 14:52
 */
@Getter
@Setter
public class UpdataSPTVO {
    private Integer sptId;
    private String name;
    private String description;
    private Map<Integer,Boolean> categories =new HashMap<>();
    private List<SPTPropertyMapping> sptProperties = new ArrayList<>();
}
