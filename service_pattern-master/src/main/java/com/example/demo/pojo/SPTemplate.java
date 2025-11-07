package com.example.demo.pojo;

import lombok.Getter;
import lombok.Setter;

import java.util.ArrayList;
import java.util.List;

/**
 * @author gym
 */
@Getter
@Setter
public class SPTemplate {
    private Integer id;
    private String name;
    private String description;
    private List<SPTCategory> categories = new ArrayList<>();
}
