package com.example.demo.Controller;

import com.example.demo.pojo.scon;
import com.example.demo.pojo.sconKey;
import com.example.demo.service.sconService;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@JsonIgnoreProperties({"hibernateLazyInitializer", "handler"})
public class sconController {
    @Autowired
    private sconService sconservice;

    @RequestMapping(value = "/selectscon",method = RequestMethod.POST)
    public scon selectscon(@RequestBody sconKey key){
        return sconservice.selectscon(key);
    }

    @RequestMapping(value = "/insertscon",method = RequestMethod.POST)
    public int insertscon(@RequestBody scon scon){
        return sconservice.insertscon(scon);
    }
}
