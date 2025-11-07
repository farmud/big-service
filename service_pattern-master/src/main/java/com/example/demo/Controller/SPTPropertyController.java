package com.example.demo.Controller;

import com.example.demo.base.Response;
import com.example.demo.base.ResultCode;
import com.example.demo.pojo.SPTProperty;
import com.example.demo.service.SPTPropertyService;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * @author gym
 */
@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@JsonIgnoreProperties({"hibernateLazyInitializer", "handler"})
public class SPTPropertyController {
    @Autowired
    private SPTPropertyService sptPropertyService;

    @GetMapping(value = "searchsptproperty")
    public SPTProperty searchSPTProperty(@RequestParam int id) {
        return sptPropertyService.searchSPTProperty(id);
    }

    @RequestMapping(value = "/insertsptproperty", method = RequestMethod.POST)
    public int insertSPTProperty(@RequestBody SPTProperty sptProperty) {
        return sptPropertyService.insertSPTProperty(sptProperty);
    }

    @RequestMapping(value = "/updatesptproperty", method = RequestMethod.POST)
    public int updateSPTProperty(@RequestBody SPTProperty sptProperty) {
        return sptPropertyService.updateSPTProperty(sptProperty);
    }

    @GetMapping(value = "/sptproperty/list")
    public List<SPTProperty> ListSPTProperty() {
        return sptPropertyService.getAllProperties();
    }

    @RequestMapping(value = "/sptproperty/listbyquery", method = RequestMethod.GET)
    public ResponseEntity<Response>  ListSPTPropertyByQuery(@RequestParam(value = "name", defaultValue = "") String name, @RequestParam(value = "page", defaultValue = "0") int page, @RequestParam(value = "limit", defaultValue = "10") int limit) {
        if (page < 0) {
            page = 0;
        }
        if (limit <= 0) {
            limit = 10;
        }
        SPTProperty sptProperty = new SPTProperty();
        sptProperty.setName(name);
        Map<String, Object> data = new HashMap<>();
        Page pageHelper = PageHelper.startPage(page, limit, true);
        List<SPTProperty> properties = sptPropertyService.getPropertiesbyQuery(sptProperty);
        data.put("total", pageHelper.getTotal());
        data.put("nowPage", page);
        data.put("data", properties);
        return new ResponseEntity<>(
                new Response(ResultCode.SUCCESS, "查询成功", data),
                HttpStatus.OK);

    }

    @RequestMapping(value = "/delsptproperty", method = RequestMethod.DELETE)
    public boolean delSPTProperty(@RequestParam int id) {
        return sptPropertyService.delSPTCategory(id);
    }

}
