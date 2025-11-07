package cn.edu.hit.ices.solution.service;

import cn.edu.hit.ices.service.dao.ServiceRepository;
import cn.edu.hit.ices.service.entity.ServiceApi;
import cn.edu.hit.ices.service.entity.ServiceApiType;
import cn.edu.hit.ices.solution.dao.*;
import cn.edu.hit.ices.solution.entity.*;
import com.alibaba.fastjson.JSONObject;
import freemarker.template.Configuration;
import freemarker.template.Template;
import freemarker.template.TemplateException;
import freemarker.template.Version;
import org.flowable.bpmn.model.BpmnModel;
import org.flowable.bpmn.model.Process;
import org.flowable.bpmn.model.UserTask;
import org.flowable.engine.RepositoryService;
import org.flowable.engine.TaskService;
import org.flowable.task.api.Task;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import javax.script.ScriptContext;
import javax.script.ScriptException;
import java.io.IOException;
import java.io.Reader;
import java.io.StringReader;
import java.io.StringWriter;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

import static cn.edu.hit.ices.solution.service.ApiHandler.scriptEngine;

@Service
public class UIServiceTemplate {

    @Autowired
    private ServiceStatusRepository serviceStatusRepository;

    @Autowired
    private ExternServiceStatusRepository externServiceStatusRepository;

    @Autowired
    private RepositoryService repositoryService;

    @Autowired
    private SolutionInstanceRepository instanceRepository;

    @Autowired
    ServiceSolutionRepository solutionRepository;

    @Autowired
    private ServiceRepository serviceRepository;

    @Autowired
    private NodeService nodeService;

    @Autowired
    private TaskService taskService;

    @Autowired
    private RestTemplate restTemplate;

    @Autowired
    private ServiceInvoker serviceInvoker;

    @Value("${ios.ip}")
    private String iosIp;

    /**
     * 根据远程节点id，以及服务id，获取ui服务所对应的 view 类型templatecontext
     * @param nodeId
     * @param serviceId
     * @return
     */
    public String getRemoteUIViewTemplate(String nodeId, Long serviceId){
        NodeInfo nodeInfo = nodeService.getNodeInfo(nodeId);
        ResponseEntity<String> template = restTemplate.getForEntity("http://" + nodeInfo.ip + "/getUITemplate/view?serviceId={serviceId}", String.class, serviceId);
        return template.getBody();
    }


    /**
     * 根据远程节点id，以及服务id，获取ui服务所对应的 after 类型templatecontext
     * @param nodeId
     * @param serviceId
     * @return
     */
    public String getRemoteUIAfterTemplate(String nodeId, Long serviceId){
        NodeInfo nodeInfo = nodeService.getNodeInfo(nodeId);
        ResponseEntity<String> template = restTemplate.getForEntity("http://" + nodeInfo.ip + "/getUITemplate/after?serviceId={serviceId}", String.class, serviceId);
        return template.getBody();
    }

    /**
     * 根据服务id获取对应的view类型的templatecontext
     * @param serviceId
     * @return
     */
    public String getViewTemplate(Long serviceId){
        Optional<cn.edu.hit.ices.service.entity.Service> optionalService = serviceRepository.findById(serviceId);
        cn.edu.hit.ices.service.entity.Service service = optionalService.get();
        Set<ServiceApi> apis = service.getApis();
        //找到该服务的主要接口，将来如果加入了服务接口ID，就将此处的查询替换掉
        ServiceApi api = apis.stream().filter(apii->apii.getApiType()== ServiceApiType.VIEW)
                .findFirst()
                .orElse(null);

        return api.getTemplateContext();
    }

    /**
     * 根据服务id获取对应的after类型的templatecontext
     * @param serviceId
     * @return
     */
    public String getAfterTemplate(Long serviceId){
        Optional<cn.edu.hit.ices.service.entity.Service> optionalService = serviceRepository.findById(serviceId);
        cn.edu.hit.ices.service.entity.Service service = optionalService.get();
        Set<ServiceApi> apis = service.getApis();
        //找到该服务的主要接口，将来如果加入了服务接口ID，就将此处的查询替换掉
        ServiceApi api = apis.stream().filter(apii->apii.getApiType()== ServiceApiType.AFTER)
                .findFirst()
                .orElse(null);

        return api.getTemplateContext();
    }


//    /**
//     * 获取远端节点UI服务执行之后的结果
//     * @param postBody 包含服务
//     * @return
//     */
//    public JSONObject getAfterResult(JSONObject postBody){
//
//    }


    /**
     * 使用template以及context自动装配
     * @param templateContext
     * @param context
     * @return
     * @throws IOException
     * @throws TemplateException
     */
    public String templateAssemble(String templateContext, Map<String, Object> context) throws IOException, TemplateException {
        System.out.println("开始装配:");
        System.out.println("template:    " + templateContext);
        System.out.println("context:    " + context.toString());
        System.out.println("结束装配:");
        Configuration configuration = new Configuration(new Version("2.3.30"));
        Reader templateReader = new StringReader(templateContext);
        Template template = new Template("template1", templateReader, configuration);
        StringWriter writer = new StringWriter();
        template.process(context, writer);
        return writer.toString();
    }


    /**
     * 根据statusId 查询UI服务对应的Template，在本地进行装配
     * @param statusId
     * @return
     */
    public JSONObject currentNodeAssemble(String statusId) {
        System.out.println("currentNodeAssemble statusId:    " + statusId);
        Optional<ServiceStatus> serviceStatusOptional = serviceStatusRepository.findById(Long.parseLong(statusId));
        if(!serviceStatusOptional.isPresent()){
//            return "Find no serviceStatus";
            return null;
        }
        ServiceStatus serviceStatus = serviceStatusOptional.get();
        SolutionInstance session = serviceStatus.getSession();

        Task delegateTask = taskService.createTaskQuery()
                .processInstanceId(session.getProcessId())
                .taskName(serviceStatus.getActivityName())
                .singleResult();

        System.out.println("currentNodeAssemble getTaskDefinitionKey:    " + delegateTask.getTaskDefinitionKey());

        BpmnModel bpmnModel = repositoryService.getBpmnModel(session.getProcessDefinitionId());
        Process process = bpmnModel.getProcesses().get(0);
//        Process process = bpmnModel.getProcessById(session.getProcessId());
        UserTask task = (UserTask) process.getFlowElementMap().get(delegateTask.getTaskDefinitionKey());

        Map<String,String> parameterMap = new HashMap<>();
        task.getTaskListeners().stream()
                .flatMap(listener -> listener.getFieldExtensions().stream())
                .forEach(fieldExtension -> {
                    parameterMap.put(fieldExtension.getFieldName(),fieldExtension.getStringValue());
                });

        String nodeAndServiceId = parameterMap.get("service_name");
        String[] idInfo = nodeAndServiceId.split("_");
        parameterMap.put("service_name", idInfo[1]);
        //获取该Task对应的服务Id
        String serviceId = parameterMap.get("service_name");

        /**
         * 接口上下文信息设置
         */
        Map<String,Object> context = new HashMap<>();
        //服务地址，例如：http://${service_path}/my_app
//        context.put("service_path",service.getServicePath());
        context.put("sessionId",session.getSessionId());
        ScriptContext scriptContext = scriptEngine.getContext();
        session.getTempVars().forEach((key,value)->{
            scriptContext.setAttribute("param_"+key,value,ScriptContext.ENGINE_SCOPE);
        });

        if (parameterMap.containsKey("properties")){
            String props = parameterMap.get("properties");
            for (String prop : props.split(",")) {
                String key = prop.trim();
                String valueVar = parameterMap.get(key);
                if (valueVar.startsWith("js:")){
                    try {
                        Object result = scriptEngine.eval(valueVar.substring(3));
                        context.put("param_"+key,result);
                    } catch (ScriptException e) {
                        e.printStackTrace();
                    }
                } else if (valueVar.startsWith("val:")){
                    context.put("param_"+key,valueVar.substring(4));
                } else {
                    context.put("param_"+key,session.getTempVars().get(valueVar));
                }
            }
        }

        Optional<cn.edu.hit.ices.service.entity.Service> optionalService = serviceRepository.findById(serviceStatus.getServiceInfo());
        cn.edu.hit.ices.service.entity.Service service = optionalService.get();

        Set<ServiceApi> apis = service.getApis();
        //找到该服务的主要接口，将来如果加入了服务接口ID，就将此处的查询替换掉
        ServiceApi api = apis.stream().filter(apii->apii.getApiType()== ServiceApiType.VIEW)
                .findFirst()
                .orElse(null);

        String assembledTemplate = null;
        try {
            assembledTemplate = templateAssemble(api.getTemplateContext(), context);
            System.out.println("assemble:    " + assembledTemplate);
        } catch (Exception e) {
            e.printStackTrace();
//            assembledTemplate = "Assemble Exception";
            assembledTemplate = null;
        }
//        JSONObject retJsonObject = new JSONObject();
//        retJsonObject.put("assembledTemplate", assembledTemplate);
        System.out.println("statusId:" + statusId);
        System.out.println("paramaps:" + parameterMap);
        System.out.println("contexts:" + context);
        return JSONObject.parseObject(assembledTemplate);
//        return assembledTemplate;
    }

    /**
     * 根据statusId 查询UI服务对应的Template，在本地进行装配
     * @param statusId
     * @return
     */
    public JSONObject exSolutionAssemble(String statusId) {
        System.out.println("exSolutionAssemble statusId:    " + statusId);
        ExternServiceStatus externServiceStatus = new ExternServiceStatus();
//        externServiceStatus.setOriId(Long.parseLong(statusId));
//        Example<ExternServiceStatus> externServiceStatusExample = Example.of(externServiceStatus);
        Optional<ExternServiceStatus> externServiceStatusOptional = externServiceStatusRepository.findById(Long.parseLong(statusId));
        if(!externServiceStatusOptional.isPresent()){
            return null;
        }
        externServiceStatus = externServiceStatusOptional.get();
        String contextString = externServiceStatus.getContext();
        JSONObject jsonObject = JSONObject.parseObject(contextString);
        Map<String,Object> context = new HashMap<>();
        for(String key : jsonObject.keySet()){
            context.put(key, jsonObject.get(key));
        }

        Optional<cn.edu.hit.ices.service.entity.Service> optionalService = serviceRepository.findById(externServiceStatus.getServiceInfo());
        cn.edu.hit.ices.service.entity.Service service = optionalService.get();

        Set<ServiceApi> apis = service.getApis();
        //找到该服务的主要接口，将来如果加入了服务接口ID，就将此处的查询替换掉
        ServiceApi api = apis.stream().filter(apii->apii.getApiType()== ServiceApiType.VIEW)
                .findFirst()
                .orElse(null);

        String assembledTemplate = null;
        try {
            assembledTemplate = templateAssemble(api.getTemplateContext(), context);
            System.out.println("assemble:    " + assembledTemplate);
        } catch (Exception e) {
            e.printStackTrace();
//            assembledTemplate = "Assemble Exception";
            assembledTemplate = null;
        }
        System.out.println("statusId:" + statusId);
        System.out.println("contexts:" + context);
        return JSONObject.parseObject(assembledTemplate);
    }

    /**
     * 处理UI服务在外部节点的情况，先向对应的节点访问得到对应服务的apiTemplate，再在本地进行装配
     * @param statusId
     * @return
     */
    public JSONObject exNodeAssemble(String statusId){
        Optional<ServiceStatus> serviceStatusOptional = serviceStatusRepository.findById(Long.parseLong(statusId));
        if(!serviceStatusOptional.isPresent()){
//            return "Find no serviceStatus";
            return null;
        }
        ServiceStatus serviceStatus = serviceStatusOptional.get();
        SolutionInstance session = serviceStatus.getSession();

        Task delegateTask = taskService.createTaskQuery()
                .processInstanceId(session.getProcessId())
                .taskName(serviceStatus.getActivityName())
                .singleResult();

        System.out.println("currentNodeAssemble getTaskDefinitionKey:    " + delegateTask.getTaskDefinitionKey());

        BpmnModel bpmnModel = repositoryService.getBpmnModel(session.getProcessDefinitionId());
        Process process = bpmnModel.getProcesses().get(0);
//        Process process = bpmnModel.getProcessById(session.getProcessId());
        UserTask task = (UserTask) process.getFlowElementMap().get(delegateTask.getTaskDefinitionKey());

        Map<String,String> parameterMap = new HashMap<>();
        task.getTaskListeners().stream()
                .flatMap(listener -> listener.getFieldExtensions().stream())
                .forEach(fieldExtension -> {
                    parameterMap.put(fieldExtension.getFieldName(),fieldExtension.getStringValue());
                });

        String nodeAndServiceId = parameterMap.get("service_name");
        String[] idInfo = nodeAndServiceId.split("_");
        parameterMap.put("service_name", idInfo[1]);
        //获取该Task对应的服务Id
        String serviceId = parameterMap.get("service_name");

        /**
         * 接口上下文信息设置
         */
        Map<String,Object> context = new HashMap<>();
        //服务地址，例如：http://${service_path}/my_app
//        context.put("service_path",service.getServicePath());
        context.put("sessionId",session.getSessionId());
        ScriptContext scriptContext = scriptEngine.getContext();
        session.getTempVars().forEach((key,value)->{
            scriptContext.setAttribute("param_"+key,value,ScriptContext.ENGINE_SCOPE);
        });

        if (parameterMap.containsKey("properties")){
            String props = parameterMap.get("properties");
            for (String prop : props.split(",")) {
                String key = prop.trim();
                String valueVar = parameterMap.get(key);
                if (valueVar.startsWith("js:")){
                    try {
                        Object result = scriptEngine.eval(valueVar.substring(3));
                        context.put("param_"+key,result);
                    } catch (ScriptException e) {
                        e.printStackTrace();
                    }
                } else if (valueVar.startsWith("val:")){
                    context.put("param_"+key,valueVar.substring(4));
                } else {
                    context.put("param_"+key,session.getTempVars().get(valueVar));
                }
            }
        }

        String nodeId = serviceStatus.getNodeId();
        String templateContext = this.getRemoteUIViewTemplate(nodeId, serviceStatus.getServiceInfo());

        String assembledTemplate = null;
        try {
            assembledTemplate = templateAssemble(templateContext, context);
            System.out.println("assemble:    " + assembledTemplate);
        } catch (Exception e) {
            e.printStackTrace();
//            assembledTemplate = "Assemble Exception";
            assembledTemplate = null;
        }
        return JSONObject.parseObject(assembledTemplate);
    }

    /**
     * 根据服务对应的statusId，获取服务执行结果，存入数据库中
     * @param statusId
     * @return
     */
    public JSONObject finishUIService(String statusId){
        // 找出对应的serviceStatus对象
        Optional<ServiceStatus> serviceStatusOptional = serviceStatusRepository.findById(Long.parseLong(statusId));
        if(!serviceStatusOptional.isPresent()){
//            return "Find no serviceStatus";
            return null;
        }
        ServiceStatus serviceStatus = serviceStatusOptional.get();
        // 找出serviceStatus对象对应的solution实例对象
        SolutionInstance session = serviceStatus.getSession();

        // 设置serviceStatus对象为FINISH
        serviceStatus.setServiceStage(ServiceStatus.ServiceStage.FINISH);

        // 获取serviceStatus对应的调度Task对象
        Task task = taskService.createTaskQuery()
                .processInstanceId(session.getProcessId())
                .taskName(serviceStatus.getActivityName())
                .singleResult();

        // 将调度的Task对象转变成为UserTask对象
        BpmnModel bpmnModel = repositoryService.getBpmnModel(session.getProcessDefinitionId());
        Process process = bpmnModel.getProcesses().get(0);
        UserTask userTask = (UserTask) process.getFlowElementMap().get(task.getTaskDefinitionKey());

        // 获取userTask的配置域信息
        Map<String, String> parameterMap = new HashMap<>();
        userTask.getTaskListeners().stream()
                .flatMap(listener -> listener.getFieldExtensions().stream())
                .forEach(fieldExtension -> {
                    parameterMap.put(fieldExtension.getFieldName(), fieldExtension.getStringValue());
                });

        /**
         * 接口上下文信息设置
         */
        Map<String,Object> context = new HashMap<>();
        //服务地址，例如：http://${service_path}/my_app
//        context.put("service_path",service.getServicePath());
        context.put("sessionId",session.getSessionId());
        ScriptContext scriptContext = scriptEngine.getContext();
        session.getTempVars().forEach((key,value)->{
            scriptContext.setAttribute("param_"+key,value,ScriptContext.ENGINE_SCOPE);
        });

        if (parameterMap.containsKey("properties")){
            String props = parameterMap.get("properties");
            for (String prop : props.split(",")) {
                String key = prop.trim();
                String valueVar = parameterMap.get(key);
                if (valueVar.startsWith("js:")){
                    try {
                        Object result = scriptEngine.eval(valueVar.substring(3));
                        context.put("param_"+key,result);
                    } catch (ScriptException e) {
                        e.printStackTrace();
                    }
                } else if (valueVar.startsWith("val:")){
                    context.put("param_"+key,valueVar.substring(4));
                } else {
                    context.put("param_"+key,session.getTempVars().get(valueVar));
                }
            }
        }


        // 获取服务所在的实际id
        String nodeId = serviceStatus.getNodeId();
        String iodId = nodeService.getIosId();

        InvokeResult result = null;
        // 根据服务是否在当前节点上采取不同的操作
        if(!nodeId.equals(iodId)){
            String apiTemplate = this.getRemoteUIAfterTemplate(nodeId, serviceStatus.getServiceInfo());
            try {
                result = serviceInvoker.invoke(apiTemplate, context);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }else{
            long serviceInfo = serviceStatus.getServiceInfo();
            Optional<cn.edu.hit.ices.service.entity.Service> optionalService = serviceRepository.findById(serviceInfo);
            cn.edu.hit.ices.service.entity.Service service = optionalService.get();
            Optional<ServiceApi> apiOptional = service.getApis().stream()
                    .filter(apii -> apii.getApiType() == ServiceApiType.AFTER).findFirst();
            ServiceApi api = apiOptional.get();
            try {
                // 此部分由于腾讯云过期，所以UI服务获取结果地址改为实验室服务器地址；或将数据库中所有API中"http://150.158.158.184:8877/monitor"改为实验室地址也可以
                String apiTemplateContext = new String(api.getTemplateContext());
                System.out.println(apiTemplateContext);
//                apiTemplateContext.replace("150\\.158\\.158\\.184:8877", "10\\.147\\.18\\.104:30025"); // 替换不了，可能是正则的原因
                String[] split = apiTemplateContext.split("150.158.158.184:8877");
                apiTemplateContext = split[0] + "10.147.18.104:30025" + split[1];
                System.out.println(apiTemplateContext);

                result = serviceInvoker.invoke(apiTemplateContext, context);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        System.out.println("UIServiceTemplate:    " + result.getResult().toString());

        String output = parameterMap.get("output_var");
        serviceStatus.setOutputVar(output);
        serviceStatus.setCurrentValue(result.getResult().toString());
        session.getTempVars().put(serviceStatus.getOutputVar(), result.getResult().toString());
        //保存执行后结果，并修改task状态
        instanceRepository.saveAndFlush(session);
        JSONObject jsonObject = new JSONObject();
        jsonObject.put("result", result);
        taskService.complete(task.getId());

        // 判断实例合适执行结束
        int finishNum = 0;
        for(ServiceStatus status1 : session.getStatuses()){
            if(status1.getServiceStage().equals(ServiceStatus.ServiceStage.FINISH)){
                finishNum++;
            }
        }
        if(finishNum == session.getStatuses().size()){
            session.setState(ServiceSolution.State.FINISH);
            session.getSolution().setState(ServiceSolution.State.FINISH);
            instanceRepository.saveAndFlush(session);
            solutionRepository.saveAndFlush(session.getSolution());
        }
        return jsonObject;
    }

    /**
     * 根据服务对应的statusId，获取服务执行结果，发送给对应的节点
     * @param statusId
     * @return
     */
    public JSONObject finishExternSolutionService(String statusId){
        System.out.println("finishExternSolutionService:            " + statusId);
        // 找出对应的serviceStatus对象
        ExternServiceStatus externServiceStatus = new ExternServiceStatus();
        Optional<ExternServiceStatus> externServiceStatusOptional = externServiceStatusRepository.findById(Long.parseLong(statusId));
        if(!externServiceStatusOptional.isPresent()){
            return null;
        }
        externServiceStatus = externServiceStatusOptional.get();



        String contextString = externServiceStatus.getContext();
        JSONObject jsonObject = JSONObject.parseObject(contextString);
        Map<String,Object> context = new HashMap<>();
        for(String key : jsonObject.keySet()){
            context.put(key, jsonObject.get(key));
        }

        // 获取服务所在服务方案所处节点的实际id
        String nodeId = externServiceStatus.getSolutionNodeId();

        InvokeResult result = null;
        long serviceInfo = externServiceStatus.getServiceInfo();
        Optional<cn.edu.hit.ices.service.entity.Service> optionalService = serviceRepository.findById(serviceInfo);
        cn.edu.hit.ices.service.entity.Service service = optionalService.get();
        Optional<ServiceApi> apiOptional = service.getApis().stream()
                .filter(apii -> apii.getApiType() == ServiceApiType.AFTER).findFirst();
        ServiceApi api = apiOptional.get();
        try {
            result = serviceInvoker.invoke(api.getTemplateContext(), context);
        } catch (Exception e) {
            e.printStackTrace();
        }
        System.out.println("UIServiceTemplate:    " + result.getResult().toString());

        // 设置serviceStatus对象为FINISH
        externServiceStatus.setServiceStage(ServiceStatus.ServiceStage.FINISH);
        externServiceStatus.setCurrentValue(result.getResult().toString());

        // 向对应服务方案所在的节点发送执行后的结果
        // 准备对方的url
        String svcAddr = (String) nodeService.getNodeAddr(nodeId).get("serviceAddr");
        String url = svcAddr + "/solution/finish/todoService";

        // 准备传送的数据
        JSONObject postData = new JSONObject();
        postData.put("statusId", externServiceStatus.getOriId());
        postData.put("currentValue", externServiceStatus.getCurrentValue());
        postData.put("stage", externServiceStatus.getServiceStage());

        // 发送数据
        ResponseEntity<String> responseEntity = restTemplate.postForEntity(url, postData, String.class);

        // 保存服务执行后状态
        externServiceStatusRepository.saveAndFlush(externServiceStatus);
        JSONObject ret = new JSONObject();
        jsonObject.put("result", result);
        return ret;
    }
}
