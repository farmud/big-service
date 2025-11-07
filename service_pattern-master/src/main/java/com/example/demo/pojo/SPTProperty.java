package com.example.demo.pojo;

import lombok.*;

import javax.persistence.Entity;

/**
 * @author gym
 */
@Getter
@Setter
public class SPTProperty {
    private Integer id;
    private String name;
    //正负性
    private Boolean positive;
    // 可否作为优化目标
    private Boolean couldOptimize;

//    private Boolean couldFilter;// 可否作为过滤条件
}
