package com.example.demo.pojo;

import lombok.Data;

/**
 * @author gym
 * @version 1.0
 * @date 2023/12/12 15:09
 */

@Data
public class SPTPropertyMappingOption {

    private Integer id;
//    private SPTPropertyMapping sptPropertyMapping;
    private Integer sptId;
    private Integer sptPropertyId;
    private String valueType;
    private Float minValue;
    private Float maxValue;
    private String value;
}