package com.example.demo.service;

import com.example.demo.pojo.service;

import java.util.List;

public interface serviceService {
    List<service> selectservice(service service);

    int insertservice(service service);
}
