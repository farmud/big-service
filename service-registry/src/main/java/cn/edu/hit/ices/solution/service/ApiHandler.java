package cn.edu.hit.ices.solution.service;

import cn.edu.hit.ices.service.dao.ServiceRepository;
import cn.edu.hit.ices.service.entity.ServiceApi;
import cn.edu.hit.ices.service.entity.ServiceApiType;
import cn.edu.hit.ices.solution.component.ExServiceComponent;
import cn.edu.hit.ices.solution.component.RabbitMQProducer;
import cn.edu.hit.ices.solution.config.RabbitConfig;
import cn.edu.hit.ices.solution.dao.NodeInfo;
import cn.edu.hit.ices.solution.dao.ServiceStatusRepository;
import cn.edu.hit.ices.solution.dao.SolutionInstanceRepository;
import cn.edu.hit.ices.solution.entity.ServiceStatus;
import cn.edu.hit.ices.solution.entity.SolutionInstance;
import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.serializer.SerializerFeature;
import jdk.nashorn.api.scripting.NashornScriptEngine;
import jdk.nashorn.api.scripting.NashornScriptEngineFactory;
import org.flowable.bpmn.model.BpmnModel;
import org.flowable.bpmn.model.Process;
import org.flowable.bpmn.model.UserTask;
import org.flowable.engine.RepositoryService;
import org.flowable.engine.TaskService;
import org.flowable.engine.delegate.TaskListener;
import org.flowable.task.service.delegate.DelegateTask;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Example;
import org.springframework.stereotype.Service;

import javax.script.ScriptContext;
import javax.script.ScriptException;
import java.util.*;

@Service(value = "apiHandler")
public class ApiHandler implements TaskListener {
    @Autowired
    private TaskService taskService;
    @Autowired
    SessionManager sessionManager;
    @Autowired
    private SolutionInstanceRepository instanceRepository;
    @Autowired
    private ServiceInvoker serviceInvoker;
    @Autowired
    private RepositoryService repositoryService;

    @Autowired
    private ServiceRepository serviceRepository;

    @Autowired
    private ServiceStatusRepository serviceStatusRepository;

    @Autowired
    private RabbitMQProducer rabbitMQProducer;

    @Autowired
    private NodeService nodeService;

    @Autowired
    private ExServiceComponent exServiceComponent;

    @Override
    public void notify(DelegateTask delegateTask) {
        System.out.println("notify:" + Thread.currentThread());

        String processId = delegateTask.getProcessInstanceId();
        //根据ProcessInstanceId查找服务方案实例
        SolutionInstance query = new SolutionInstance();
        query.setProcessId(processId);

        new Thread(new Runnable() {
            @Override
            public void run() {
                int i = 0;
                while (SessionManager.waitProcess.contains(delegateTask.getProcessDefinitionId())){
                    try {
                        Thread.sleep(100);
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                    }
                    if (i>1000){
                        SessionManager.waitProcess.remove(delegateTask.getProcessDefinitionId());
                        return;
                    }
                    i++;
                }
                Optional<SolutionInstance> sessionOptional = instanceRepository.findOne(Example.of(query));
                notify2(delegateTask,sessionOptional.get());
            }
        }).start();
//        Timer timer = new Timer();
//        TimerTask task = new TimerTask() {
//            int count = 0;
//            @Override
//            public void run() {
//                count++;
//                Optional<SolutionInstance> sessionOptional = instanceRepository.findOne(Example.of(query));
//                if (sessionOptional.isPresent()){
//                    count = 0;
//                    notify2(delegateTask, sessionOptional.get());
//                }else if(count < 10){
//                    // 通过反射设置状态值，可以重复调度同一个TimerTask对象
//                    Class myTimerTaskClass = this.getClass();
//                    try {
//                        Field field = myTimerTaskClass.getSuperclass().getDeclaredField("state");
//                        field.setAccessible(true);
//                        field.set(this, 0);
//                        timer.schedule(this, 1000);
//                    } catch (NoSuchFieldException | IllegalAccessException e) {
//                        e.printStackTrace();
//                    }
//                }
//            }
//        };
//        timer.schedule(task,1000);
    }

    public static NashornScriptEngine scriptEngine = (NashornScriptEngine) new NashornScriptEngineFactory().getScriptEngine();

    public void notify2(DelegateTask delegateTask,SolutionInstance session) {
        System.out.println(delegateTask.getId() +  ":  notify2:  " + Thread.currentThread());
//        String assignee = delegateTask.getCandidates().stream().map(IdentityLinkInfo::getGroupId).collect(Collectors.joining())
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
        // 服务所在节点id
        String nodeId = idInfo[0];
        // 本机节点id
        String iosId = nodeService.getIosId();
//        NodeInfo nodeInfo = new NodeInfo();
//        nodeInfo.setIp("127.0.0.1:8090");

//        现在的BPMN只指定到服务，将来会指定到接口，因此可能会有：
//        String apiId = parameterMap.get("api_id");

        //找到该服务下的服务状态对象（ServiceStatus），ServiceStatus在服务方案实例创建时生成并初始化

        ServiceStatus example = new ServiceStatus();
        example.setSession(session);
        example.setServiceInfo(Long.parseLong(serviceId));
        Optional<ServiceStatus> statusOptional = serviceStatusRepository.findOne(Example.of(example));
//        System.out.println(session.getStatuses());
//        Optional<ServiceStatus> statusOptional = session.getStatuses().stream()
//                .filter(serviceStatus -> serviceId.equals(""+serviceStatus.getServiceInfo()))
//                .findFirst();
        if (!statusOptional.isPresent()){
            return;
        }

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

        // 发送消息到消息队列 内容应包括：
        // - api.getTemplateContext()
        // - context
        // - task.getId()
        // - session.getId()  //就是SolutionInstance 对象的ID
        // - serviceStatus 的ID 或 Service的ID(建议用Service的ID，就是status.serviceInfo.serviceId)
        HashMap<String, Object> message = new HashMap<>();
        message.put("context", context);
        message.put("sessionID", session.getSessionId());
        message.put("taskID", delegateTask.getId());
        message.put("output_var", parameterMap.get("output_var"));
        message.put("nodeId", iosId);
        System.out.println(JSON.toJSONString(message));

        if(!nodeId.equals(iosId)){
            // 外界服务调用
            // 获取服务所在节点的ip信息
            NodeInfo nodeInfo = nodeService.getNodeInfo(nodeId);
            message.put("serviceId", parameterMap.get("service_name"));

            exServiceComponent.remoteCall(nodeInfo, message);
            return;
        }

        ServiceStatus status = statusOptional.get();
        long serviceInfo = status.getServiceInfo();
        Optional<cn.edu.hit.ices.service.entity.Service> optionalService = serviceRepository.findById(serviceInfo);
        cn.edu.hit.ices.service.entity.Service service = optionalService.get();

        Set<ServiceApi> apis = service.getApis();
        //找到该服务的主要接口，将来如果加入了服务接口ID，就将此处的查询替换掉
        ServiceApi api = apis.stream().filter(apii->apii.getApiType()== ServiceApiType.REQUEST)
                .findFirst()
                .orElse(null);

        if (api == null) {
            status.setServiceStage(ServiceStatus.ServiceStage.FAIL);
            status.setErrorMessage("本地服务无法找到相应的接口！");
            return;
        }

        message.put("templateContext", api.getTemplateContext());
        message.put("serviceID", service.getId());

        rabbitMQProducer.sendServiceInfo(JSON.toJSONString(message, SerializerFeature.WriteMapNullValue), RabbitConfig.ROUTEKEY_SERVICE);

        //TODO 在消息消费方应当做的事情：
        // - 1.根据 SolutionInstance对象的ID 和 Service的ID 查出 ServiceStatus 对象，将服务调用情况写入
        // - 2.将接口结果写到output_var对应的session.tempVars 里面
        // - 3/修改Task状态  taskService.complete(taskId);
    }
}
