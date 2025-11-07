package com.example.demo.Controller;

import com.example.demo.pojo.service;
import com.example.demo.pojo.sseq;
import com.example.demo.service.serviceService;
import com.example.demo.service.sseqService;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@JsonIgnoreProperties({"hibernateLazyInitializer", "handler"})
public class sseqController {
    @Autowired
    private sseqService sseqservice;

    @Autowired
    private serviceService serviceservice;

    @RequestMapping(value = "/insertsseq",method = RequestMethod.POST)
    public int insertsseq(@RequestBody sseq sseq){
        return sseqservice.insertsseq(sseq);
    }

    @RequestMapping(value = "/searchsseq",method = RequestMethod.POST)
    public List<sseq> searchsseq(@RequestBody sseq sseq){
        return sseqservice.searchsseq(sseq);
    }

    @RequestMapping(value = "/selectservice",method = RequestMethod.POST)
    public List<service> selectservice(@RequestBody service service){
        return serviceservice.selectservice(service);
    }

    @RequestMapping(value = "/insertservice",method = RequestMethod.POST)
    public int insertservice(@RequestBody service service){
        return serviceservice.insertservice(service);
    }

}
