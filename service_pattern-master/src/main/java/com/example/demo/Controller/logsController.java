package com.example.demo.Controller;

import com.example.demo.service.logsService;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@JsonIgnoreProperties({"hibernateLazyInitializer", "handler"})
public class logsController {
    @Autowired
    private logsService logsservice;

    @GetMapping(value = "getAllLogs")
    public List getAllLogs(){
        List list = logsservice.getAllLogs();
        return list;
    }

    @GetMapping(value = "hello")
    public String helloworld(){
        return "helloworld";
    }
}
