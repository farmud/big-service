package com.example.demo.pojo;

import lombok.Getter;
import lombok.Setter;

import java.util.ArrayList;
import java.util.List;

/**
 * @author gym
 * @version 1.0
 * @date 2023/12/12 13:30
 */
@Getter
@Setter
public class SPTPropertyMapping {
    Integer sptId;
    Integer sptPropertyId;
    String unit;
    String threshold;
    Boolean isMust;
    Boolean couldSelect;
    Boolean couldMulti;
    //额外的属性
    String sptPropertyName;
    List<SPTPropertyMappingOption> options=new ArrayList<>();

}
