package cn.edu.hit.ices.solution.service;

import cn.edu.hit.ices.service.dao.ServiceApiRepository;
import cn.edu.hit.ices.service.dao.ServiceRepository;
import cn.edu.hit.ices.solution.dao.ServiceStatusRepository;
import cn.edu.hit.ices.solution.dao.SolutionInstanceRepository;
import cn.edu.hit.ices.solution.entity.ServiceStatus;
import cn.edu.hit.ices.solution.entity.SolutionInstance;
import net.sf.json.JSONObject;
import org.flowable.bpmn.model.BpmnModel;
import org.flowable.bpmn.model.Process;
import org.flowable.bpmn.model.UserTask;
import org.flowable.engine.RepositoryService;
import org.flowable.engine.TaskService;
import org.flowable.engine.delegate.TaskListener;
import org.flowable.task.service.delegate.DelegateTask;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Example;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import javax.script.ScriptContext;
import javax.script.ScriptException;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;

import static cn.edu.hit.ices.solution.service.ApiHandler.scriptEngine;

//import cn.edu.hit.ices.servicemanager.conf.secondary.ServiceInvokeTemplate;
//import cn.edu.hit.ices.servicemanager.dao.secondry.ServiceInvokeTemplateRepository;

@Service(value = "uiHandler")
public class UiHandler implements TaskListener {
    @Autowired
    private TaskService taskService;
    @Autowired
    private SessionManager sessionManager;
    @Autowired
    private ServiceApiRepository serviceApiRepository;
    @Autowired
    private ServiceRepository serviceRepository;
//    @Autowired
//    private ServiceInvokeTemplateRepository serviceInvokeTemplateRepository;
    @Autowired
    private RepositoryService repositoryService;

    @Autowired
    private SolutionInstanceRepository instanceRepository;

    @Autowired
    private ServiceStatusRepository serviceStatusRepository;

    @Autowired
    private RestTemplate restTemplate;

    @Autowired
    private NodeService nodeService;

    private Lock saveLock = new ReentrantLock();

    @Override
    public void notify(DelegateTask delegateTask) {
//        new Timer().schedule(new TimerTask() {
//            @Override
//            public void run() {
//                notify2(delegateTask);
//            }
//        },3000);

        System.out.println("UIHandler notify:" + Thread.currentThread());

        String processId = delegateTask.getProcessInstanceId();
        //根据ProcessInstanceId查找服务方案实例
        SolutionInstance query = new SolutionInstance();
        query.setProcessId(processId);

        new Thread(new Runnable() {
            @Override
            public void run() {
                saveLock.lock();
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
                notify2(delegateTask, sessionOptional.get(), saveLock);
                saveLock.unlock();
            }
        }).start();
    }

    public void notify2(DelegateTask delegateTask, SolutionInstance session, Lock saveLock) {
        String logInfo = "UIHandler notify2------" + Thread.currentThread() + "------";
        System.out.println(logInfo);
        System.out.println(logInfo + "getTaskDefinitionKey:    " + delegateTask.getTaskDefinitionKey());

        BpmnModel bpmnModel = repositoryService.getBpmnModel(session.getProcessDefinitionId());
        Process process = bpmnModel.getProcesses().get(0);
        UserTask userTask = (UserTask) process.getFlowElementMap().get(delegateTask.getTaskDefinitionKey());


        Map<String,String> parameterMap = new ConcurrentHashMap<>();
        userTask.getTaskListeners().stream()
                .flatMap(listener -> listener.getFieldExtensions().stream())
                .forEach(fieldExtension -> {
                    parameterMap.put(fieldExtension.getFieldName(),fieldExtension.getStringValue());
                });

        String nodeAndServiceId = parameterMap.get("service_name");
        String[] idInfo = nodeAndServiceId.split("_");
        parameterMap.put("service_name", idInfo[1]);
        // 服务所在节点id
        String nodeId = idInfo[0];
        // 本机节点id
        String iosId = nodeService.getIosId();

        //获取该Task对应的服务Id
        String serviceId = parameterMap.get("service_name");
        System.out.println(logInfo + "serviceId:    " + serviceId);

        // 获取对应的服务状态
        Optional<ServiceStatus> status = session.getStatuses().stream()
                .filter(serviceStatus -> serviceId.equals(""+serviceStatus.getServiceInfo()))
                .findFirst();

        // 更新服务状态
        ServiceStatus serviceStatus = status.get();
        serviceStatus.setServiceStage(ServiceStatus.ServiceStage.RUNNING);
        if (parameterMap.containsKey("output_var")){
            status.get().setOutputVar(parameterMap.get("output_var"));
        }

        instanceRepository.saveAndFlush(session);

        // 判断此时这个服务是否在自己节点上，如果在的话，一切正常进行；如果不在，通知对方节点可以运行，并且把需要用到的context带过去
        if(!nodeId.equals(iosId)){
            /**
             * 接口上下文信息设置
             */
            Map<String,Object> context = new HashMap<>();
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
            // 准备对方节点地址
            String svcAddr = (String) nodeService.getNodeAddr(nodeId).get("serviceAddr");
            String url = svcAddr + "/solution/change/serviceState";

            // 准备传送数据
            JSONObject jsonObject = new JSONObject();
            jsonObject.put("oriId", serviceStatus.getId());
            jsonObject.put("solutionNodeId", iosId);
            jsonObject.put("outputVar", serviceStatus.getOutputVar());
            jsonObject.put("stage", serviceStatus.getServiceStage().toString());
            jsonObject.put("context", context);
            System.out.println("UIHandler Context: " + jsonObject.getString("context"));

            ResponseEntity<String> responseEntity = restTemplate.postForEntity(url, jsonObject, String.class);
            return;
        }
        System.out.println("开始遍历statuses状态");
        session.getStatuses().stream().forEach((status1)->{
            System.out.println(status1.getServiceInfo().toString() + "----" + status1.getServiceStage());
        });
        System.out.println("结束遍历statuses状态");
    }


}
