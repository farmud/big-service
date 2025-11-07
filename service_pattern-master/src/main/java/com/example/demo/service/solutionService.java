package com.example.demo.service;

import com.example.demo.pojo.solution;

public interface solutionService {
    solution findsolution(String sid);
    int insertsolution(solution solution);
}
