package com.example.demo.service;

import com.example.demo.pojo.capacity;

public interface capacityService {
    int insertcapacity(capacity cap);
    capacity searchcapacity(int sid);
    int updatecapacity(capacity cap);
}
