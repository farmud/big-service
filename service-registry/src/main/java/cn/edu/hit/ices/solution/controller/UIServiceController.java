package cn.edu.hit.ices.solution.controller;

import cn.edu.hit.ices.solution.service.NodeService;
import cn.edu.hit.ices.solution.service.UIServiceTemplate;
import com.alibaba.fastjson.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

@Controller
@CrossOrigin(origins = "*", allowedHeaders = "*", methods = {RequestMethod.GET, RequestMethod.POST})
public class UIServiceController {

    @Autowired
    private NodeService nodeService;

    @Autowired
    private UIServiceTemplate uiServiceTemplate;

    /**
     * 通过此接口获取当前节点id，前端调用
     * @return
     */
    @ResponseBody
    @RequestMapping(value = "/nodeInfo/current", method = RequestMethod.GET)
    public JSONObject currentInfo(){
        String iodId = nodeService.getIosId();
        JSONObject jsonObject = new JSONObject();
        jsonObject.put("iodId", iodId);
        return jsonObject;
    }

    //区分此服务是否为本地方案中的服务，如果是的话，一切正常；如果不是，则特殊处理（以下两个Controller）
    /**
     * 处理UI服务在当前节点的情况，在本地节点进行装配，前端调用
     * @return
     */
    @ResponseBody
    @RequestMapping(value = "/assembleTemplate/currentNode", method = RequestMethod.GET)
    public JSONObject currentNodeUIService(@RequestParam(value = "statusId") String statusId){
        return uiServiceTemplate.currentNodeAssemble(statusId);
    }

    /**
     * 处理UI服务是在外部方案中的服务
     * @return
     */
    @ResponseBody
    @RequestMapping(value = "/assembleTemplate/exSolution", method = RequestMethod.GET)
    public JSONObject exSolutionUIService(@RequestParam(value = "statusId") String statusId){
        return uiServiceTemplate.exSolutionAssemble(statusId);
    }

    /**
     * 处理UI服务在外部节点的情况，在本地节点进行装配，前端调用
     * @param statusId
     * @return
     */
    @ResponseBody
    @RequestMapping(value = "/assembleTemplate/exNode", method = RequestMethod.GET)
    public JSONObject exNodeUIService(@RequestParam(value = "statusId") String statusId){
        return uiServiceTemplate.exNodeAssemble(statusId);
    }

    //如果是本地方案中的服务，直接结束；如果是外地方案中的服务，则获取结果后传给对方即可
    @ResponseBody
    @RequestMapping(value = "/finishUIService", method = RequestMethod.GET)
    public JSONObject finishUIService(@RequestParam(value = "statusId") String statusId){

        return uiServiceTemplate.finishUIService(statusId);
    }

    @ResponseBody
    @RequestMapping(value = "/finishExternSolutionService", method = RequestMethod.GET)
    public JSONObject finishExternSolutionService(@RequestParam(value = "statusId") String statusId){
        return uiServiceTemplate.finishExternSolutionService(statusId);
    }

    /**
     * 供同一节点的ios模块调用
     * @param serviceId
     * @return
     */
    @ResponseBody
    @RequestMapping(value = "/getUITemplate/view", method = RequestMethod.GET)
    public String getUIViewTemplate(@RequestParam(value = "serviceId") Long serviceId){
        return uiServiceTemplate.getViewTemplate(serviceId);
    }


    /**
     * 供同一节点的ios模块调用
     * @param serviceId
     * @return
     */
    @ResponseBody
    @RequestMapping(value = "/getUITemplate/after", method = RequestMethod.GET)
    public String getUIAfterTemplate(@RequestParam(value = "serviceId") Long serviceId){
        return uiServiceTemplate.getAfterTemplate(serviceId);
    }

}
