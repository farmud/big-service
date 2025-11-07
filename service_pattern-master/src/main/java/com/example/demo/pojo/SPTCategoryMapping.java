package com.example.demo.pojo;

import lombok.Getter;
import lombok.Setter;

/**
 * @author gym
 * @version 1.0
 * @date 2023/12/9 16:47
 */
@Getter
@Setter
public class SPTCategoryMapping {
    private SPTemplate spTemplate;
    private SPTCategory spCategory;
    private Integer sptId;
    private Integer categoryId;
    private Boolean fullLink;
}
