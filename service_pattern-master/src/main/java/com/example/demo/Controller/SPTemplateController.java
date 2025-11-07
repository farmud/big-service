package com.example.demo.Controller;

import com.example.demo.Controller.VO.UpdataSPTVO;
import com.example.demo.base.Response;
import com.example.demo.base.ResultCode;
import com.example.demo.pojo.SPTPropertyMapping;
import com.example.demo.pojo.SPTemplate;
import com.example.demo.service.SPTemplateService;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * @author gym
 * @version 1.0
 * @date 2023/12/9 16:40
 */
@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@JsonIgnoreProperties({"hibernateLazyInitializer", "handler"})
public class SPTemplateController {
    @Autowired
    private SPTemplateService spTemplateService;

    /**
     * 获取模板和属性信息
     *
     * @param id
     * @return
     */
    @GetMapping(value = "searchsptemplate")
    public SPTemplate searchSPTemplate(@RequestParam int id) {
        return spTemplateService.searchSPTemplate(id);
    }

    /**
     * 获取模板的属性、选项信息
     *
     * @param id
     * @return
     */
    @GetMapping(value = "/searchsptemplateandprop")
    public List<SPTPropertyMapping> searchSPTemplateAndProperty(@RequestParam int id) {
        return spTemplateService.searchSPTemplateAndProperty(id);
    }

    @RequestMapping(value = "/insertsptemplate", method = RequestMethod.POST)
    public int insertSPTemplate(@RequestBody UpdataSPTVO updataSPTVO) {
        SPTemplate spTemplate = new SPTemplate();
        spTemplate.setName(updataSPTVO.getName());
        spTemplate.setDescription(updataSPTVO.getDescription());

        Map<Integer, Boolean> categoryIds = updataSPTVO.getCategories();
        List<SPTPropertyMapping> sptPropertyMappingList = updataSPTVO.getSptProperties();
        return spTemplateService.insertSPTemplate(spTemplate, categoryIds, sptPropertyMappingList);
    }

    @RequestMapping(value = "/updatesptemplate", method = RequestMethod.POST)
    public void updateSPTemplate(@RequestBody UpdataSPTVO updataSPTVO) {
        SPTemplate spTemplate = new SPTemplate();
        spTemplate.setId(updataSPTVO.getSptId());
        spTemplate.setName(updataSPTVO.getName());
        spTemplate.setDescription(updataSPTVO.getDescription());
        Map<Integer, Boolean> categoryIds = updataSPTVO.getCategories();
        List<SPTPropertyMapping> sptPropertyMappingList = updataSPTVO.getSptProperties();
        spTemplateService.updateSPTemplate(spTemplate, categoryIds, sptPropertyMappingList);
    }


    @GetMapping(value = "/sptemplate/list")
    public List<SPTemplate> ListSPTemplate() {
        return spTemplateService.getAllTemplates();
    }

    /**
     * @param name
     * @param description
     * @param category 是，间隔的字符串
     * @param page
     * @param limit
     * @return
     */
    @CrossOrigin
    @RequestMapping(value = "/sptemplate/query", method = RequestMethod.GET)
    public ResponseEntity<Response> querySPTemplate(@RequestParam(value = "name", defaultValue = "") String name, @RequestParam(value = "description", defaultValue = "") String description, @RequestParam(value = "category", defaultValue = "") String category, @RequestParam(value = "page", defaultValue = "0") int page, @RequestParam(value = "limit", defaultValue = "10") int limit) {
        if (page < 0) {
            page = 0;
        }
        if (limit <= 0) {
            limit = 10;
        }
        List<SPTemplate> list = new ArrayList<SPTemplate>();
        Map<String, Object> data = new HashMap<>();
        Page pageHelper = PageHelper.startPage(page, limit, true);
        if (category.equals("") || category.equals("-")) {
            list = spTemplateService.queryWithConditions2(name, description);
        } else {
            list = spTemplateService.queryWithConditions(name, description, category);
        }
        data.put("total", pageHelper.getTotal());
        data.put("nowPage", page);
        data.put("data", list);
        return new ResponseEntity<>(
                new Response(ResultCode.SUCCESS, "查询成功", data),
                HttpStatus.OK);
    }

    @RequestMapping(value = "/delspt", method = RequestMethod.DELETE)
    public boolean delSPT(@RequestParam int id) {
        return spTemplateService.delSPTByPrimaryId(id);
    }


}
