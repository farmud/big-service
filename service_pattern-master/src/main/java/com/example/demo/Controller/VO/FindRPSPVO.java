package com.example.demo.Controller.VO;

import lombok.Getter;
import lombok.Setter;

/**
 * @author gym
 * @version 1.0
 * @date 2024/1/4 20:30
 * 根据需求模式、服务模式名称、约束查找偶对表的请求参数
 */
@Getter
@Setter
public class FindRPSPVO {
    String  rpName;
    String spName;
    private String context;
}
