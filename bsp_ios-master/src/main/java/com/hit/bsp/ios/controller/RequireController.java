package com.hit.bsp.ios.controller;

import com.alibaba.fastjson.JSONObject;
import com.hit.bsp.ios.service.RequireService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.*;

@RestController
@CrossOrigin(origins = "*", allowedHeaders = "*", methods = {RequestMethod.GET, RequestMethod.POST})
public class RequireController {

    @Autowired
    RequireService requireService;

    @Qualifier(value = "firstJdbcTemplate")
    @Autowired
    JdbcTemplate jdbcTemplate;

    @ResponseBody
    @RequestMapping(value = "/require/match", method = RequestMethod.POST)
    public String matchRequire(@RequestBody JSONObject jsonObject){
        return requireService.matchRequire(jsonObject);
    }

    @ResponseBody
    @RequestMapping(value = "/require/rematch", method = RequestMethod.GET)
    public String rematchRequire(@RequestParam(name = "requireId") int requireId, @RequestParam(name = "solutionId") String solutionId){
        requireService.rematchRequire(requireId, solutionId);
        return "success";
    }

    @ResponseBody
    @RequestMapping(value = "/require/rematch-result", method = RequestMethod.POST)
    public String rematchResult(@RequestBody JSONObject jsonObject){
        requireService.rematchResult(jsonObject);
        return "success";
    }

    @ResponseBody
    @RequestMapping(value = "/require/upload-require", method = RequestMethod.GET)
    public String uploadRequire(@RequestParam("start-time") String startTime){
        JSONObject[] requires = requireService.getRequireByTime(startTime);
        return requireService.uploadRequires(requires);
    }

    @ResponseBody
    @RequestMapping(value = "/require/match/flag", method = RequestMethod.GET)
    public String getMatchFlag(@RequestParam("requireId") String requireId){
        String sql = "select service_scheme_url from user_require where require_id=(?)";
        String ret = jdbcTemplate.queryForObject(sql, String.class, requireId);
        System.out.println("match_flag: " + ret);
        return ret;
    }

}
