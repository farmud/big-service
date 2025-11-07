package com.example.demo.service.Impl;

import com.example.demo.dao.logsMapper;
import com.example.demo.service.logsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class logsServiceImpl implements logsService {

    @Autowired
    private logsMapper logsmapper;

    @Override
    public List getAllLogs() {
        return logsmapper.getAllLogs();
    }
}
