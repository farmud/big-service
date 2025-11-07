package cn.edu.hit.ices.solution.controller;

import cn.edu.hit.ices.solution.component.RabbitMQProducer;
import cn.edu.hit.ices.solution.config.RabbitConfig;
import cn.edu.hit.ices.solution.service.TodoService;
import com.alibaba.fastjson.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

@Controller
@CrossOrigin(origins = "*", allowedHeaders = "*", methods = {RequestMethod.GET, RequestMethod.POST})
public class ExServiceController {

    @Autowired
    private RabbitMQProducer rabbitMQProducer;

    @Autowired
    private TodoService todoService;

    @ResponseBody
    @RequestMapping(value = "/solution/exServiceStart", method = RequestMethod.POST)
    public String processExService(@RequestBody String serviceInfo){
        System.out.println(serviceInfo);
        rabbitMQProducer.sendServiceInfo(serviceInfo, RabbitConfig.ROUTEKEY_EXSERVICE);
        return "success";
    }

    @ResponseBody
    @RequestMapping(value = "/solution/exServiceFinish", method = RequestMethod.POST)
    public String finishExService(@RequestBody JSONObject jsonObject){
        System.out.println(jsonObject.toJSONString());
        rabbitMQProducer.sendServiceInfo(jsonObject.toJSONString(), RabbitConfig.ROUTEKEY_FINISH_EXSERVICE);
        return "success";
    }

    @ResponseBody
    @RequestMapping(value = "/solution/inform/todoService", method = RequestMethod.POST)
    public String informTodoService(@RequestBody JSONObject jsonObject){
        System.out.println(jsonObject);
        todoService.saveExternTodoService(jsonObject);
        return "success";
    }

    @ResponseBody
    @RequestMapping(value = "/solution/change/serviceState", method = RequestMethod.POST)
    public String changeTodoServiceState(@RequestBody net.sf.json.JSONObject jsonObject){
        System.out.println(jsonObject);
        todoService.changeTodoServiceState(jsonObject);
        return "success";
    }

    @ResponseBody
    @RequestMapping(value = "/solution/finish/todoService", method = RequestMethod.POST)
    public String finishTodoService(@RequestBody JSONObject jsonObject){
        System.out.println(jsonObject);
        todoService.finishTodoService(jsonObject);
        return "success";
    }
}
