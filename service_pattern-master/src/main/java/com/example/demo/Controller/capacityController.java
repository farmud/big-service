package com.example.demo.Controller;

import com.example.demo.pojo.capacity;
import com.example.demo.service.capacityService;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@JsonIgnoreProperties({"hibernateLazyInitializer", "handler"})
public class capacityController {
    @Autowired
    private capacityService service;

    @GetMapping(value = "searchcapacity")
    public capacity searchcapacity(@RequestParam int sid){
        return service.searchcapacity(sid);
    }

    @RequestMapping(value = "/insertcapacity",method = RequestMethod.POST)
    public int insertcapacity(@RequestBody capacity cap){
        return service.insertcapacity(cap);
    }

    @RequestMapping(value = "/updatecapacity",method = RequestMethod.POST)
    public int updatecapacity(@RequestBody capacity cap){
        return service.updatecapacity(cap);
    }
}
