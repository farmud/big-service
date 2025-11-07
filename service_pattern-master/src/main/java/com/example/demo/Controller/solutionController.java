package com.example.demo.Controller;

import com.example.demo.pojo.solution;
import com.example.demo.service.solutionService;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@JsonIgnoreProperties({"hibernateLazyInitializer", "handler"})
public class solutionController {
    @Autowired
    private solutionService solutionservice;

    @GetMapping(value = "findsolution")
    public solution findsolution(@RequestParam String sid){
        return solutionservice.findsolution(sid);
    }

    @RequestMapping(value = "/insertsolution",method = RequestMethod.POST)
    public int insertsolution(@RequestBody solution solution){
        return solutionservice.insertsolution(solution);
    }
}
