package com.hit.bsp.center.controller;

import com.alibaba.fastjson.JSONObject;;
import com.hit.bsp.center.service.SPService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@CrossOrigin(origins = "*", allowedHeaders = "*", methods = {RequestMethod.GET, RequestMethod.POST})
public class SPController {

    @Autowired
    public SPService spService;

    @ResponseBody
    @RequestMapping(value = "/query/sp", method = RequestMethod.GET)
    public Map querySp(@RequestParam("spid") String spid) {
        Map ret = spService.querySp(spid);
        System.out.println("/query/sp?spid=" + spid);
        return ret;
    }

    @ResponseBody
    @RequestMapping(value = "/query/sseq", method = RequestMethod.GET)
    public List<Map<String, Object>> querySseq(@RequestParam("spid") String spid){
        List<Map<String, Object>> ret = spService.querySSEQ(spid);
        System.out.println("/query/sseq?spid=" + spid);
        return ret;
    }

    @ResponseBody
    @RequestMapping(value = "/query/rpsprecord", method = RequestMethod.GET)
    public List<Map<String, Object>> queryRpsprecord(@RequestParam("rpid") String rpid,
                                                     @RequestParam("context") String context){
        List<Map<String, Object>> ret = spService.queryRpsprecord(rpid, context);
        System.out.println("/query/rpsprecord-----------start");
        System.out.println("rpid" + rpid);
        for(Map tmp : ret){
            System.out.println(tmp.toString());
        }
        System.out.println("context" + context);
        System.out.println("/query/rpsprecord-----------end");
        return ret;
    }

    @ResponseBody
    @RequestMapping(value = "/insert/sseq", method = RequestMethod.POST)
    public boolean insertRpsprecord(@RequestBody JSONObject jsonObject){
        System.out.println(jsonObject);
        return spService.insertSSEQ(jsonObject);
    }
}
