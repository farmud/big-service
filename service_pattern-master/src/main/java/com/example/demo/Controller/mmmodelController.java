package com.example.demo.Controller;

import com.example.demo.pojo.mmmodelKey;
import com.example.demo.pojo.mmmodelWithBLOBs;
import com.example.demo.service.mmmodelService;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@JsonIgnoreProperties({"hibernateLazyInitializer", "handler"})
public class mmmodelController {
    @Autowired
    private mmmodelService mmmodelservice;

    @RequestMapping(value = "/insertmodel",method = RequestMethod.POST)
    public int insertmodel(@RequestBody mmmodelWithBLOBs model){
        return mmmodelservice.insertModel(model);
    }

    @RequestMapping(value = "/selectmodel", method = RequestMethod.POST)
    public mmmodelWithBLOBs selectmodel(@RequestBody mmmodelKey key) {
        return mmmodelservice.selectModel(key);
    }

    @RequestMapping(value = "/updatemodel", method = RequestMethod.POST)
    public int updatemodel(@RequestBody mmmodelWithBLOBs model) {
        return mmmodelservice.updateModel(model);
    }

    @RequestMapping(value = "/deletemodel", method = RequestMethod.POST)
    public int deletemodel(@RequestBody mmmodelKey key) {
        return mmmodelservice.deleteModel(key);
    }
}
