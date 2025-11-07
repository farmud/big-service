package com.example.demo.pojo;

import lombok.Getter;
import lombok.Setter;

import java.util.HashSet;
import java.util.Set;

/**
 * @author gym
 */
@Getter
@Setter
public class SPTCategory {
    private Integer id;
    private String name;
    private String description;
    private Integer parentId;
    private Integer childrenCount;
    private Set<SPTCategory> children = new HashSet<>();
    private boolean removed;
}
