package com.example.demo.Controller;

import com.example.demo.pojo.SPTCategory;
import com.example.demo.service.SPTCategoryService;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@JsonIgnoreProperties({"hibernateLazyInitializer", "handler"})
public class SPTCategoryController {
    @Autowired
    private SPTCategoryService SPTCategoryService;

    @GetMapping(value = "searchsptcategory")
    public SPTCategory searchSPTCategory(@RequestParam int id) {
        return SPTCategoryService.searchSPTCategory(id);
    }

    @RequestMapping(value = "/insertsptCategory", method = RequestMethod.POST)
    public int insertSPTCategory(@RequestBody SPTCategory SPTCategory) {
        return SPTCategoryService.insertSPTCategory(SPTCategory);
    }

    @RequestMapping(value = "/updatesptCategory", method = RequestMethod.POST)
    public int updateSPTCategory(@RequestBody SPTCategory SPTCategory) {
        return SPTCategoryService.updateSPTCategory(SPTCategory);
    }

    @GetMapping(value = "/sptCategory/roots")
    public List<SPTCategory> ListSPTCategoryRoot() {
        return SPTCategoryService.getAllCategories();
    }

    @GetMapping(value = "/sptCategory/children")
    public List<SPTCategory> listSPTCategoryChild(@RequestParam int parentId) {
        return SPTCategoryService.getAllChildren(parentId);
    }

    @RequestMapping(value = "/delsptcategory", method = RequestMethod.POST)
    public boolean delSPTCategory(@RequestBody SPTCategory SPTCategory) {
        return SPTCategoryService.delSPTCategory(SPTCategory);
    }
}
