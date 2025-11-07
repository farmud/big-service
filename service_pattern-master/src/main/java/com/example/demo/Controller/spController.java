package com.example.demo.Controller;

import com.example.demo.Controller.VO.FindSPbySPTVO;
import com.example.demo.pojo.sp;
import com.example.demo.pojo.sp_old;
import com.example.demo.service.spService;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@JsonIgnoreProperties({"hibernateLazyInitializer", "handler"})
public class spController {
    @Autowired
    private spService spservice;

    @GetMapping(value = "findsp")
    public List<sp> findsp() {
        List<sp> list = spservice.findsp();
        return list;
    }

    @GetMapping(value = "findspbyid")
    public List findspbyid(@RequestParam String spid) {
        List list = spservice.findspbyid(spid);
        return list;
    }

    @RequestMapping(value = "/findspbyall", method = RequestMethod.POST)
    public List<sp> findspbyall(@RequestBody sp sp) {
        List<sp> list = spservice.findspbyall(sp);
        //gym:注释掉这部分 sp的领域提取到模板中
//        System.out.println(sp.getSpField());
//        if (!sp.getSpField().equals("test")) {
//            List<HashSet<String>> jo = new ArrayList<>();
//            HashSet<sp> hash = new HashSet<>();
//            for (sp i : list) {
//                String[] str = i.getSpField().split(",");
//                List<String> _list = Arrays.asList(str);
//                HashSet<String> set = new HashSet<>(_list);
//                jo.add(set);
//            }
//
//            HashSet<String> field = new HashSet<>(Arrays.asList(sp.getSpField().split(",")));
//
//            for (String value : field) {
//                for (int i = 0; i < list.size(); i++) {
//                    if ((!jo.get(i).contains(value)) && (!value.equals(""))) {
//                        hash.add(list.get(i));
//                    }
//                }
//            }
//            for (sp i : hash) {
//                list.remove(i);
//            }
//        }
//        System.out.println(list);
        return list;
    }

    @RequestMapping(value = "/findspbyspt", method = RequestMethod.POST)
    public List<sp> findspbyspt(@RequestBody FindSPbySPTVO findSPbySPTVO) {
        sp sp = findSPbySPTVO.getSp();
        String cons = findSPbySPTVO.getCons();
        List<sp> list = spservice.findspbyspt(sp, cons);

        return list;
    }

    @RequestMapping(value = "/findprocessbyall", method = RequestMethod.POST)
    public List<sp> findprocessbyall(@RequestBody sp sp) {
        List<sp> list = spservice.findprocessbyall(sp);
        //因为去掉模式废弃了领域属性
//        List<HashSet<String>> jo = new ArrayList<>();
//        HashSet<sp> hash = new HashSet<>();
//        for (sp i : list) {
//            String[] str = i.getSpField().split(",");
//            List<String> _list = Arrays.asList(str);
//            HashSet<String> set = new HashSet<>(_list);
//            jo.add(set);
//        }
//
//        HashSet<String> field = new HashSet<>(Arrays.asList(sp.getSpField().split(",")));
//
//        for (String value : field) {
//            for (int i = 0; i < list.size(); i++) {
//                if ((!jo.get(i).contains(value)) && (!value.equals(""))) {
//                    hash.add(list.get(i));
//                }
//            }
//        }
//        for (sp i : hash) {
//            list.remove(i);
//        }
        return list;
    }

    @GetMapping(value = "findspid")
    public List findspid() {
        List list = spservice.findspid();
        return list;
    }

    @GetMapping(value = "findspname")
    public List findspname() {
        List list = spservice.findspname();
        return list;
    }

    @GetMapping(value = "findspfunc")
    public List findspfunc() {
        List list = spservice.findspfunc();
        return list;
    }

    @GetMapping(value = "findspfield")
    public List findspfield() {
        List list = spservice.findspfield();
        return list;
    }

    @RequestMapping(value = "/addsp", method = RequestMethod.POST)
    public int addsp(@RequestBody sp sp) {
        return spservice.addsp(sp);
    }

    @RequestMapping(value = "/delsp", method = RequestMethod.POST)
    public int delsp(@RequestBody sp sp) {
        return spservice.delsp(sp);
    }

    @RequestMapping(value = "/updatesp", method = RequestMethod.POST)
    public int updatesp(@RequestBody sp_old sp_old) {
        return spservice.updatesp(sp_old);
    }

    @RequestMapping(value = "/upsp", method = RequestMethod.POST)
    public int upsp(@RequestBody sp sp) {
        return spservice.upsp(sp);
    }

    @GetMapping(value = "selectsp")
    public sp selectsp(@RequestParam String spid) {
        return spservice.selectsp(spid);
    }
}
