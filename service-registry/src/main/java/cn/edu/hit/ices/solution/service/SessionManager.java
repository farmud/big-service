package cn.edu.hit.ices.solution.service;

import cn.edu.hit.ices.service.dao.ServiceRepository;
import cn.edu.hit.ices.service.dao.UserGroupRepository;
import cn.edu.hit.ices.service.dao.UserInfoRepository;
import cn.edu.hit.ices.service.entity.Service;
import cn.edu.hit.ices.service.entity.UserGroup;
import cn.edu.hit.ices.service.entity.UserInfo;
import cn.edu.hit.ices.solution.dao.ServiceSolutionRepository;
import cn.edu.hit.ices.solution.dao.ServiceStatusRepository;
import cn.edu.hit.ices.solution.dao.SolutionInstanceRepository;
import cn.edu.hit.ices.solution.entity.ExternServiceStatus;
import cn.edu.hit.ices.solution.entity.ServiceSolution;
import cn.edu.hit.ices.solution.entity.ServiceStatus;
import cn.edu.hit.ices.solution.entity.SolutionInstance;
import cn.edu.hit.ices.utils.SnowFlake;
import net.sf.json.JSONObject;
import org.apache.commons.collections.CollectionUtils;
import org.apache.commons.io.IOUtils;
import org.apache.commons.lang.StringUtils;
import org.flowable.bpmn.converter.BpmnXMLConverter;
import org.flowable.bpmn.model.Process;
import org.flowable.bpmn.model.*;
import org.flowable.engine.*;
import org.flowable.engine.history.HistoricActivityInstance;
import org.flowable.engine.history.HistoricProcessInstance;
import org.flowable.engine.repository.Deployment;
import org.flowable.engine.repository.ProcessDefinition;
import org.flowable.engine.runtime.ProcessInstance;
import org.flowable.image.ProcessDiagramGenerator;
import org.neo4j.driver.internal.shaded.io.netty.util.internal.ConcurrentSet;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.context.annotation.Scope;
import org.springframework.data.domain.Example;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.http.ResponseEntity;
import org.springframework.web.client.RestTemplate;

import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Optional;

//import jdk.nashorn.internal.runtime.arrays.ArrayIndex;

@org.springframework.stereotype.Service
@Scope("singleton")
public class SessionManager {
//    Map<Long, SolutionInstance> sessionMap = new ConcurrentHashMap<Long, SolutionInstance>();//sessionId->session
    SnowFlake snowFlake = new SnowFlake(5,5);

    @Autowired
    ServiceSolutionRepository solutionRepository;
    @Autowired
    SolutionInstanceRepository instanceRepository;
    @Autowired
    ServiceStatusRepository statusRepository;

    @Autowired
    UserGroupRepository userGroupRepository;

    @Autowired
    ServiceStatusRepository serviceStatusRepository;

    @Autowired
    UserInfoRepository userInfoRepository;

    @Autowired
    RestTemplate restTemplate;

    @Autowired
    private NodeService nodeService;

//    @Deprecated
//    public Long startServiceSolution(String deployId, long lifespan){
//        Long sessionId = snowFlake.nextId();
//
//        List<ServiceStatus> statuses = new ArrayList<>();
//        //查出所有相关的服务，初始化状态为未开始
////        ProcessDefinition processDefinition = repositoryService.getProcessDefinition(deployId);
//
//
//        BpmnModel bpmnModel = repositoryService.getBpmnModel(deployId);
//        Process process = bpmnModel.getProcesses().get(0);
//
//        for (FlowElement flowElement : process.getFlowElements()) {
//            Service serviceInfo;
//            if (flowElement instanceof ServiceTask){
//                serviceInfo = loadServiceFromServiceTask((ServiceTask) flowElement);
//            }else if (flowElement instanceof UserTask){
//                serviceInfo = loadServiceFromUserTask((UserTask) flowElement);
//            }else {
//                continue;
//            }
//
//            ServiceStatus serviceStatus = new ServiceStatus();
//            serviceStatus.setServiceInfo(serviceInfo);
//            serviceStatus.setServiceStage(ServiceStatus.ServiceStage.CREATED);
//            serviceStatus.setCurrentValue("{}");
//            statuses.add(serviceStatus);
//        }
////        Collection<UserTask> flowElements = process.findFlowElementsOfType(UserTask.class);
//
//        SolutionInstance solutionInstance = new SolutionInstance();
//        solutionInstance.setSessionId(sessionId);
//        solutionInstance.setCreateTimestamp(System.currentTimeMillis());
//        solutionInstance.setLifeSpan(lifespan);
////        solutionInstance.setType("ServiceSolution");
//
//
//        ProcessInstance processInstance = runtimeService.startProcessInstanceById(deployId);
//        solutionInstance.setProcessId(processInstance.getId());
//        solutionInstance.setDeployId(deployId);
//
//        solutionInstance.setStatuses(statuses);
////        sessionMap.put(sessionId, solutionInstance);
//        instanceRepository.saveAndFlush(solutionInstance);
//        return sessionId;
//    }
//
    @Deprecated
    public Long createSolutionAndStart(String filename, String bpmn, String username){
        Long sessionId = snowFlake.nextId();
        List<ServiceStatus> statuses = new ArrayList<>();
//        bpmn = bpmn.replaceAll("bpmnElement=\"2019","bpmnElement=\"sid-2019");
        bpmn = bpmn.replaceAll("sourceRef=\"sid","sourceRef=\"_sid");
        bpmn = bpmn.replaceAll("targetRef=\"sid","targetRef=\"_sid");
        Deployment deploy = repositoryService.createDeployment()
                .tenantId(""+sessionId)
                .name(""+sessionId)
                .addString(filename+".bpmn20.xml", bpmn)
                .deploy();

        Optional<ProcessDefinition> processDefinition = repositoryService.createProcessDefinitionQuery()
                .deploymentId(deploy.getId())
                .list().stream().findFirst();

        if (!processDefinition.isPresent()){
            System.out.println(deploy.getId());
        }

        BpmnModel bpmnModel = repositoryService.getBpmnModel(processDefinition.get().getId());
        Process process = bpmnModel.getProcesses().get(0);
        for (FlowElement flowElement : process.getFlowElements()) {
            Service serviceInfo;
            if (flowElement instanceof ServiceTask){
                serviceInfo = loadServiceFromServiceTask((ServiceTask) flowElement);
            }else if (flowElement instanceof UserTask){
                serviceInfo = loadServiceFromUserTask((UserTask) flowElement);
            }else {
                continue;
            }

            ServiceStatus serviceStatus = new ServiceStatus();
            serviceStatus.setServiceInfo(serviceInfo.getServiceId());
            serviceStatus.setServiceStage(ServiceStatus.ServiceStage.CREATED);
            serviceStatus.setCurrentValue("{}");
            statuses.add(serviceStatus);
        }
        SolutionInstance solutionInstance = new SolutionInstance();
        ServiceSolution solution = new ServiceSolution();
        solution.setId(System.currentTimeMillis());
        UserInfo user = new UserInfo();
        List<UserInfo> users = userInfoRepository.findAll(Example.of(user));
        if (users.size()>0){
            solution.setCreator(users.get(0));
        }
        solution.setState(ServiceSolution.State.RUNNING);
        solution.setStartTimestamp(new Date());
        solution.setDescription("模式实例的执行"); //todo 改成传值
        solution.setOperationUrl("http://10.147.19.68:18080/flowable-explorer/modeler.html?modelId="+filename); //todo 改成动态的
        solution.setInitialTimestamp(new Date());

        solutionInstance.setSolution(solution);
        solutionInstance.setSessionId(sessionId);
        solutionInstance.setCreateTimestamp(System.currentTimeMillis());
        solutionInstance.setLifeSpan(86400*1000L);
        solutionInstance.setStartTimestamp(new Date());
        solutionInstance.setState(ServiceSolution.State.RUNNING);
//        solutionInstance.setType("ServiceSolution");

        ProcessInstance processInstance = runtimeService.startProcessInstanceById(processDefinition.get().getId());
        solutionInstance.setProcessId(processInstance.getId());
        solutionInstance.setProcessDefinitionId(processDefinition.get().getId());
        solutionInstance.setDeployId(deploy.getId());


        solutionInstance.setStatuses(statuses);
//        sessionMap.put(sessionId, solutionInstance);
        solutionRepository.saveAndFlush(solution);
        instanceRepository.saveAndFlush(solutionInstance);
        return sessionId;
    }

    public SolutionInstance initSolution(Long id,String filename,String bpmn){
        Optional<ServiceSolution> solutionOptional = solutionRepository.findById(id);
        long instanceId = snowFlake.nextId();
        if (solutionOptional.isPresent()) {
            ServiceSolution solution = solutionOptional.get();
            List<ServiceStatus> statuses = new ArrayList<>();

            Deployment deploy = repositoryService.createDeployment()
                    .tenantId("" + instanceId)
                    .name("" + solution.getDescription())
                    .addString(filename + ".bpmn20.xml", bpmn)
                    .deploy();

            Optional<ProcessDefinition> processDefinition = repositoryService.createProcessDefinitionQuery()
                    .deploymentId(deploy.getId())
                    .list().stream().findFirst();

            if (!processDefinition.isPresent()) {
                System.out.println(deploy.getId());
            }

            BpmnModel bpmnModel = repositoryService.getBpmnModel(processDefinition.get().getId());
            Process process = bpmnModel.getProcesses().get(0);
            for (FlowElement flowElement : process.getFlowElements()) {
                Service serviceInfo;

                ServiceStatus serviceStatus = new ServiceStatus();
                // 两类Task的loadService方法的内部逻辑相同？
                if (flowElement instanceof ServiceTask) {
                    serviceInfo = loadServiceFromServiceTask((ServiceTask) flowElement);
                    serviceStatus.setRoleAssignee("Provider");
                    serviceStatus.setUserAssignee("Provider");
                } else if (flowElement instanceof UserTask) {
                    UserTask userTask = ((UserTask) flowElement);
                    List<String> groups = userTask.getCandidateGroups();
                    List<String> candidateUsers = userTask.getCandidateUsers();
                    String assignee = userTask.getAssignee();

                    JSONObject bpmnAssignee = new JSONObject();
                    bpmnAssignee.put("assignee",assignee);
                    bpmnAssignee.put("groups",groups);
                    bpmnAssignee.put("candidateUsers",candidateUsers);
                    serviceStatus.setBpmnAssigneeConfig(bpmnAssignee.toString());

//                    if (CollectionUtils.isEmpty(groups) && CollectionUtils.isEmpty(candidateUsers) && StringUtils.isEmpty(assignee)) {
//                        serviceStatus.setRoleAssignee("User");
//                        serviceStatus.setUserAssignee(solution.getCreator().getUid());
//                    } else if (StringUtils.isNotEmpty(assignee)) {
//                        //TODO　将来补充对 assignee 的校验，以确保是正常用户
//                        if (solution.getCreator().getUid().equalsIgnoreCase(assignee)) {
//                            serviceStatus.setRoleAssignee("User");
//                        } else {
//                            serviceStatus.setRoleAssignee("Worker");
//                        }
//                        serviceStatus.setUserAssignee(assignee);
//                    } else if (CollectionUtils.isNotEmpty(candidateUsers) && StringUtils.isEmpty(assignee)) {
//                        serviceStatus.setRoleAssignee("Worker");
//                        serviceStatus.setUserAssignee(null);
//                    } else {
//                        serviceStatus.setRoleAssignee(null);
//                        serviceStatus.setUserAssignee(null);
//                    }
                    // -------------更改以上注释代码，修改指定serviceStatus中角色的逻辑
                    if (CollectionUtils.isEmpty(groups) && CollectionUtils.isEmpty(candidateUsers) && StringUtils.isEmpty(assignee)) {
                        serviceStatus.setUserAssignee(solution.getCreator().getUid());
                        List<UserGroup> list = userGroupRepository.queryByUserId(solution.getCreator().getUid());
                        serviceStatus.setRoleAssignee(list.get(0).getGroupName());
                    } else if(CollectionUtils.isNotEmpty(groups) && CollectionUtils.isEmpty(candidateUsers) && StringUtils.isEmpty(assignee)){
                        serviceStatus.setUserAssignee(solution.getCreator().getUid());
                        serviceStatus.setRoleAssignee(groups.get(0));
                    } else if (StringUtils.isNotEmpty(assignee)) {
                        //TODO　将来补充对 assignee 的校验，以确保是正常用户
                        if (solution.getCreator().getUid().equalsIgnoreCase(assignee)) {
                            serviceStatus.setRoleAssignee("User");
                        } else {
                            serviceStatus.setRoleAssignee("Worker");
                        }
                        serviceStatus.setUserAssignee(assignee);
                    } else if (CollectionUtils.isNotEmpty(candidateUsers) && StringUtils.isEmpty(assignee)) {
                        serviceStatus.setRoleAssignee("Worker");
                        serviceStatus.setUserAssignee(null);
                    } else {
                        serviceStatus.setRoleAssignee(null);
                        serviceStatus.setUserAssignee(null);
                    }
                    // -------------更改结束
                    serviceInfo = loadServiceFromUserTask((UserTask) flowElement);
                } else {
                    continue;
                }

                // 设置NodeId为服务所处的实际节点id
                if (serviceInfo.getServiceName().contains("_")) {
                    String[] serviceInfos = serviceInfo.getServiceName().split("_");
                    serviceStatus.setServiceInfo(Long.parseLong(serviceInfos[1]));
                    serviceStatus.setNodeId(serviceInfos[0]);
                    serviceStatus.setActivityName(flowElement.getName());
                } else {
                    serviceStatus.setServiceInfo(serviceInfo.getId());
                    serviceStatus.setNodeId(nodeService.getIosId());
//                    serviceStatus.setActivityName(serviceInfo.getServiceName());
                    serviceStatus.setActivityName(flowElement.getName());
                }
                serviceStatus.setServiceStage(ServiceStatus.ServiceStage.CREATED);
                serviceStatus.setCurrentValue("{}");

                statuses.add(serviceStatus);
            }

            SolutionInstance solutionInstance = new SolutionInstance();
            solutionInstance.setSessionId(instanceId);
            solutionInstance.setSolution(solution);
            solutionInstance.setCreateTimestamp(System.currentTimeMillis());
            solutionInstance.setLifeSpan(86400 * 1000L);
            solutionInstance.setProcessDefinitionId(processDefinition.get().getId());
            solutionInstance.setDeployId(deploy.getId());

            solutionInstance.setState(ServiceSolution.State.INITIALIZATION);
            instanceRepository.save(solutionInstance);
            for (ServiceStatus status : statuses) {
                status.setSession(solutionInstance);
                statusRepository.save(status);
            }
            return solutionInstance;
        }
        return null;
    }

    public SolutionInstance startSolution(SolutionInstance solutionInstance){
        //先检查所有Task是否已分配角色
        if (solutionInstance==null || solutionInstance.getStatuses().stream()
                .anyMatch(serviceStatus -> StringUtils.isEmpty(serviceStatus.getUserAssignee()))){
            return null;
        }

        // -------------新增代码，通知外部节点其应该执行的服务
        String curNodeId = nodeService.getIosId();
        List<ServiceStatus> serviceStatusList = solutionInstance.getStatuses();
        for(ServiceStatus curServiceStatus : serviceStatusList){
            if(!curServiceStatus.getNodeId().equals(curNodeId)){
                // 准备对应节点的url
                com.alibaba.fastjson.JSONObject addrs = nodeService.getNodeAddr(curServiceStatus.getNodeId());
                String nodeSVCAddr = (String) addrs.get("serviceAddr");
                String url = nodeSVCAddr + "/solution/inform/todoService";

                // 准备发送给对应节点的数据
                ExternServiceStatus externServiceStatus = new ExternServiceStatus();
                externServiceStatus.copyFromServiceStatus(curServiceStatus);
                externServiceStatus.setSolutionNodeId(curNodeId);
                JSONObject jsonObject = new JSONObject();
                jsonObject.put("extern", externServiceStatus);

                // 发送数据
                ResponseEntity<String> ret = restTemplate.postForEntity(url, jsonObject, String.class);
                if(!ret.getBody().equals("success")){
                    return null;
                }
            }
        }
        // -------------新增代码结束
        waitProcess.add(solutionInstance.getProcessDefinitionId());
        ProcessInstance processInstance = runtimeService.startProcessInstanceById(solutionInstance.getProcessDefinitionId());
        solutionInstance.setProcessId(processInstance.getId());

        System.out.println("sessionManager:" + Thread.currentThread());

        solutionInstance.setStartTimestamp(new Date());
        solutionInstance.setState(ServiceSolution.State.RUNNING);
        solutionInstance = instanceRepository.save(solutionInstance);
        waitProcess.remove(solutionInstance.getProcessDefinitionId());
        return solutionInstance;
    }

    static final ConcurrentSet<String> waitProcess = new ConcurrentSet<>();

    @Autowired
    private ServiceRepository serviceRepository;

    private Service loadServiceFromUserTask(UserTask userTask) {
//        for (FieldExtension f : userTask.getTaskListeners().get(0).getFieldExtensions()) {
//            System.out.println(f.getFieldName());
//            System.out.println(f.getStringValue());
//        }
//        print(process.getFlowElementMap().get("select_operation").getTaskListeners().get(0).getFieldExtensions()
//        userTask.getTaskListeners().stream().filter(listener -> {
//
//        })
        Optional<String[]> serviceInfo = userTask.getTaskListeners().stream()
                .flatMap(listener -> listener.getFieldExtensions().stream())
                .filter(fieldExtension -> "service_name".equals(fieldExtension.getFieldName()))
                .map(FieldExtension::getStringValue)
                .map(str -> str.split("_"))
                .findFirst();

//        String iosId = nodeService.getIosId(); todo gym暂时删掉
        String iosId ="127.0.0.1";

        if (serviceInfo.isPresent()){
            // 防止是外部服务时，本地查不到服务，生成serviceStatus时出错
            Service exService = new Service();
            //todo gym  暂时删掉 原来的service id是 ip_id.我这里只有id
//            exService.setServiceName(serviceInfo.get()[0] + "_" + serviceInfo.get()[1]);
//             if(!iosId.equals(serviceInfo.get()[0])){
//                 return exService;
//             }
//            long serviceId = Long.parseLong(serviceInfo.get()[1]);
            long serviceId = Long.parseLong(serviceInfo.get()[0]);
            Optional<Service> service = serviceRepository.findById(serviceId);
            return service.orElse(exService);
        }
        return null;
    }

    private Service loadServiceFromServiceTask(ServiceTask serviceTask) {
        Optional<String[]> serviceInfo = serviceTask.getFieldExtensions().stream()
                .filter(fieldExtension -> "service_name".equals(fieldExtension.getFieldName()))
                .map(FieldExtension::getStringValue)
                .map(str -> str.split("_"))
                .findFirst();
        if (serviceInfo.isPresent()){
            long serviceId = Long.parseLong(serviceInfo.get()[1]);
            Optional<Service> service = serviceRepository.findById(serviceId);
            // 防止是外部服务时，本地查不到服务，生成serviceStatus时出错
            Service exService = new Service();
            exService.setServiceName(serviceInfo.get()[0] + "_" + serviceInfo.get()[1]);
            return service.orElse(exService);

//            Optional<Service> service = serviceRepository.findById(serviceId.getAsLong());
//            return service.orElse(null);
        }
        return null;
    }

    public boolean isFinished(String processInstanceId) {
        return historyService.createHistoricProcessInstanceQuery().finished()
                .processInstanceId(processInstanceId).count() > 0;
    }

    public void generateDiagram(HttpServletResponse httpServletResponse, String processId) {
        /**
         * 获得当前活动的节点
         */
        String processDefinitionId = "";
        if (this.isFinished(processId)) {// 如果流程已经结束，则得到结束节点
            HistoricProcessInstance pi = historyService.createHistoricProcessInstanceQuery().processInstanceId(processId).singleResult();

            processDefinitionId=pi.getProcessDefinitionId();
        } else {// 如果流程没有结束，则取当前活动节点
            // 根据流程实例ID获得当前处于活动状态的ActivityId合集
            ProcessInstance pi = runtimeService.createProcessInstanceQuery().processInstanceId(processId).singleResult();
            processDefinitionId=pi.getProcessDefinitionId();
        }
        List<String> highLightedActivitis = new ArrayList<String>();

        /**
         * 获得活动的节点
         */
        List<HistoricActivityInstance> highLightedActivitList =  historyService.createHistoricActivityInstanceQuery().processInstanceId(processId).orderByHistoricActivityInstanceStartTime().asc().list();

        for(HistoricActivityInstance tempActivity : highLightedActivitList){
            String activityId = tempActivity.getActivityId();
            highLightedActivitis.add(activityId);
        }

        List<String> flows = new ArrayList<>();
        //获取流程图
        BpmnModel bpmnModel = repositoryService.getBpmnModel(processDefinitionId);
        ProcessEngineConfiguration engconf = processEngine.getProcessEngineConfiguration();

        ProcessDiagramGenerator diagramGenerator = engconf.getProcessDiagramGenerator();
//        InputStream in = diagramGenerator.generateDiagram(
//                bpmnModel,
//                "bmp",
//                highLightedActivitis,
//                flows,
//                engconf.getActivityFontName(),
//                engconf.getLabelFontName(),
//                engconf.getAnnotationFontName(),
//                engconf.getClassLoader(),
//                1.0,
//                true);
        InputStream in = diagramGenerator.generateDiagram(
                bpmnModel,
                "png",
                highLightedActivitis,
                flows,
                "宋体",
                "宋体",
                "宋体",
                engconf.getClassLoader(),
                1.0,
                true);
        OutputStream out = null;
        byte[] buf = new byte[1024];
        int legth = 0;
        try {
            out = httpServletResponse.getOutputStream();
            while ((legth = in.read(buf)) != -1) {
                out.write(buf, 0, legth);
            }
        } catch (IOException e) {
           e.printStackTrace();
        } finally {
            IOUtils.closeQuietly(out);
            IOUtils.closeQuietly(in);
        }
    }

    public void generateJPG(BpmnModel model,OutputStream out){
        ProcessEngineConfiguration engconf = processEngine.getProcessEngineConfiguration();
        ProcessDiagramGenerator diagramGenerator = engconf.getProcessDiagramGenerator();
        InputStream in = diagramGenerator.generatePngDiagram(model,true);
        byte[] buf = new byte[1024];
        int legth = 0;
        try {
            while ((legth = in.read(buf)) != -1) {
                out.write(buf, 0, legth);
            }
            out.flush();
        } catch (IOException e) {
            e.printStackTrace();
        } finally {
            IOUtils.closeQuietly(out);
            IOUtils.closeQuietly(in);
        }
    }

    public String generateXML(List<String> tasks,String name){
        BpmnModel model = new BpmnModel();
        /**
         * 创建process节点 并添加至process
         * <process id="myProcess" name="My process" isExecutable="true">
         */
        org.flowable.bpmn.model.Process process = new org.flowable.bpmn.model.Process();
        //executabl内置默认为true
        process.setId(name);
        process.setName(name);

        /**
         * 创建开始结束节点 并添加至process
         * <startEvent id="startevent1" name="Start"></startEvent>
         * <endEvent id="endevent2" name="End"></endEvent>
         */
        StartEvent startEvent = new StartEvent();
        startEvent.setId("startevent1");
        startEvent.setName("Start");

        EndEvent endEvent = new EndEvent();
        endEvent.setId("endevent2");
        endEvent.setName("End");

        process.addFlowElement(startEvent);
        process.addFlowElement(endEvent);

        /**
         * 创建任务节点 并添加至process
         * <userTask id="usertask1" name="提交审批"></userTask>
         */
        UserTask[] userTasks = new UserTask[tasks.size()];
        for (int i = 0; i < tasks.size(); i++) {
            userTasks[i] = new UserTask();
            userTasks[i].setName(tasks.get(i));
            userTasks[i].setId(tasks.get(i)+i+tasks.get(i).hashCode());
            process.addFlowElement(userTasks[i]);
        }

        for (int i = 0; i < tasks.size()-1; i++) {
            SequenceFlow sequenceFlow = genarateSequenceFlow(name+i,"",userTasks[i].getId(),userTasks[i+1].getId(),"",process);
            process.addFlowElement(sequenceFlow);
        }
        SequenceFlow sequenceFlow0 = genarateSequenceFlow(name+"_start","","startevent1",userTasks[0].getId(),"",process);
        SequenceFlow sequenceFlow1 = genarateSequenceFlow(name+"_end","","endevent2",userTasks[userTasks.length-1].getId(),"",process);
        process.addFlowElement(sequenceFlow0);
        process.addFlowElement(sequenceFlow1);

        model.addProcess(process);
        BpmnXMLConverter bpmnXMLConverter = new BpmnXMLConverter();
        byte[] bytes = bpmnXMLConverter.convertToXML(model);
        return new String(bytes);
    }

    private SequenceFlow genarateSequenceFlow(String id, String name,String sourceRef, String tartgetRef, String conditionExpression, org.flowable.bpmn.model.Process process) {
        SequenceFlow sequenceFlow = new SequenceFlow(sourceRef,tartgetRef);
        sequenceFlow.setId(id);
        if(name != null && name != ""){
            sequenceFlow.setName(name);
        }
        sequenceFlow.setSourceFlowElement(process.getFlowElement(sourceRef));
        sequenceFlow.setTargetFlowElement(process.getFlowElement(tartgetRef));
        if(conditionExpression !=null && conditionExpression != ""){
            sequenceFlow.setConditionExpression(conditionExpression);
        }
        return sequenceFlow;
    }

    @Autowired
    private RuntimeService runtimeService;
    @Autowired
    private HistoryService historyService;
    @Autowired
    private RepositoryService repositoryService;



    //TODO 后续需测一下这个注入是否正确
    @Qualifier("processEngine")
    @Autowired
    private ProcessEngine processEngine;

//    public Map<Long, SolutionInstance> getSessionMap() {
//        return sessionMap;
//    }
}
