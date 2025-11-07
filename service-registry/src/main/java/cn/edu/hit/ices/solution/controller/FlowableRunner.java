package cn.edu.hit.ices.solution.controller;

import cn.edu.hit.ices.service.dao.ServiceApiRepository;
import cn.edu.hit.ices.service.dao.ServiceRepository;
import cn.edu.hit.ices.service.dao.UserGroupRepository;
import cn.edu.hit.ices.service.entity.*;
import cn.edu.hit.ices.solution.dao.ExternServiceStatusRepository;
import cn.edu.hit.ices.solution.dao.ServiceStatusRepository;
import cn.edu.hit.ices.solution.entity.*;
import cn.edu.hit.ices.solution.dao.ServiceSolutionRepository;
import cn.edu.hit.ices.solution.dao.SolutionInstanceRepository;
import cn.edu.hit.ices.service.dao.UserInfoRepository;
import cn.edu.hit.ices.solution.service.NodeService;
import cn.edu.hit.ices.solution.service.ServiceInvoker;
import cn.edu.hit.ices.solution.service.SessionManager;
import cn.edu.hit.ices.utils.SnowFlake;
import net.sf.json.JSONObject;
import org.flowable.bpmn.model.BpmnModel;
import org.flowable.bpmn.model.Process;
import org.flowable.bpmn.model.UserTask;
import org.flowable.engine.RepositoryService;
import org.flowable.engine.RuntimeService;
import org.flowable.engine.TaskService;
import org.flowable.task.api.Task;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Example;
import org.springframework.data.domain.ExampleMatcher;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;

import javax.servlet.http.HttpServletResponse;
import javax.transaction.Transactional;
import javax.xml.soap.Node;
import java.io.IOException;
import java.util.*;
import java.util.stream.Collectors;

import static cn.edu.hit.ices.utils.DBUtils.*;

@RestController
public class FlowableRunner {
    static SnowFlake snowFlake = new SnowFlake(4,4);

    @Autowired
    private ServiceRepository serviceRepository;

    @CrossOrigin
    @RequestMapping(value="/process/list",method= RequestMethod.GET)
    public List getProcessDefinitions(){
        return repositoryService.createProcessDefinitionQuery().list()
                .stream().map(pd->{
                    JSONObject jsonObject = new JSONObject();
                    jsonObject.put("id",pd.getId());
                    jsonObject.put("key",pd.getKey());
                    jsonObject.put("name",pd.getName());
                    jsonObject.put("version",pd.getVersion());
                    return jsonObject;
                }).collect(Collectors.toList());
    }

    @CrossOrigin
    @RequestMapping(value="/task/list",method= RequestMethod.GET)
    public List getTaskQueries(){
        return taskService.createTaskQuery().list().stream().collect(Collectors.toList())
                .stream().map(task -> {
                    JSONObject jsonObject = new JSONObject();
                    jsonObject.put("id",task.getId());
                    jsonObject.put("name",task.getName());
                    jsonObject.put("processId",task.getProcessInstanceId());
                    return jsonObject;
                }).collect(Collectors.toList());
    }

    @CrossOrigin
    @RequestMapping(value="/deploy/{name}",method= RequestMethod.POST)
    public Long deployBPMN2(@PathVariable("name") String name, @RequestBody Map<String,String> body){
        String bpmn = body.get("bpmn");
        System.out.println(bpmn);
        String username = body.get("username");
        System.out.println(username);
        return sessionManager.createSolutionAndStart(name,bpmn,username);
    }
//
//    @CrossOrigin
//    @RequestMapping(value="/deploy_old/{name}",method= RequestMethod.POST)
//    public String deployBPMN(@PathVariable("name") String name, @RequestBody Map<String,String> body){
//        String bpmn = body.get("bpmn");
//        System.out.println(bpmn);
//        String username = body.get("username");
//        System.out.println(username);
//        String tenantId = "2422042838839468037";//这个Id用于多租户，对每个用户生成一个，当前暂使用该固定值
//        Deployment deploy = repositoryService.createDeployment().tenantId(tenantId).addString(name, bpmn).deploy();
////        logger.info("======部署id:"+deploy.getId());
//        System.out.println("======部署id:"+deploy.getId());
//        return deploy.getId();
//    }

//    @CrossOrigin
//    @RequestMapping(value="/process/start/{id}",method= RequestMethod.GET)
//    public Map<String, Long> startProcess(@PathVariable("id") String deployId){
//        Long sessionId = sessionManager.startServiceSolution(deployId,86400*1000);
//        return Collections.singletonMap("result",sessionId);
//    }

    @CrossOrigin
    @RequestMapping(value="/process/session/{id}",method= RequestMethod.GET)
    public Map<String,Object> loadSession(@PathVariable("id") Long sessionId){
        Optional<SolutionInstance> optional = instanceRepository.findById(sessionId);
        return Collections.singletonMap("result", optional.orElse(null));
    }

    @CrossOrigin
    @RequestMapping(value="/process/sessionBySolution/{id}",method= RequestMethod.GET)
    public List<SolutionInstance> loadSessionBySolution(@PathVariable("id") Long solutionId){
        ServiceSolution serviceSolution = new ServiceSolution();
        serviceSolution.setId(solutionId);
        return instanceRepository.queryAllBySolution(serviceSolution);
    }

    @CrossOrigin
    @RequestMapping(value="/process/sessions",method= RequestMethod.GET)
    public List<SolutionInstance> listSession(){
        return instanceRepository.queryAllRunningSolution();
    }

    @CrossOrigin
    @RequestMapping(value="/process/updateSession/{id}/{serviceId}/{newStage}",method= RequestMethod.GET)
    public Map updateSession(@PathVariable("id") Long sessionId,
                             @PathVariable("serviceId") long serviceId,
                             @PathVariable("newStage") String stage,
                             @RequestParam("value") String value){
        Optional<SolutionInstance> optional = instanceRepository.findById(sessionId);
        if (!optional.isPresent()){
            return Collections.singletonMap("result",null);
        }
        SolutionInstance instance = optional.get();
        List<ServiceStatus> statuses = instance.getStatuses();
        statuses.stream().filter(serviceStatus -> serviceStatus.getServiceInfo()==serviceId)
                .forEach(serviceStatus -> {
                    serviceStatus.setServiceStage(ServiceStatus.ServiceStage.valueOf(stage));
                    Task task = taskService.createTaskQuery()
                            .processInstanceId(instance.getProcessId())
                            .taskName(serviceStatus.getActivityName())
                            .singleResult();

                    BpmnModel bpmnModel = repositoryService.getBpmnModel(instance.getProcessDefinitionId());
                    Process process = bpmnModel.getProcesses().get(0);
//        Process process = bpmnModel.getProcessById(session.getProcessId());
                    UserTask userTask = (UserTask) process.getFlowElementMap().get(task.getTaskDefinitionKey());

                    if (stage.equals(ServiceStatus.ServiceStage.FINISH.name())){
//                        Optional<ServiceApi> apiOptional = serviceStatus.getServiceInfo().getApis().stream()
//                                .filter(apii->apii.getApiType()== ServiceApiType.FINISH).findFirst();

                        long serviceInfo = serviceStatus.getServiceInfo();
                        Optional<cn.edu.hit.ices.service.entity.Service> optionalService =  serviceRepository.findById(serviceInfo);
                        cn.edu.hit.ices.service.entity.Service service = optionalService.get();
                        Optional<ServiceApi> apiOptional = service.getApis().stream()
                                .filter(apii->apii.getApiType()== ServiceApiType.AFTER).findFirst();

                        if (apiOptional.isPresent()){
                            ServiceApi api = apiOptional.get();
                            Map<String,String> parameterMap = new HashMap<>();
                            userTask.getTaskListeners().stream()
                                    .flatMap(listener -> listener.getFieldExtensions().stream())
                                    .forEach(fieldExtension -> {
                                        parameterMap.put(fieldExtension.getFieldName(),fieldExtension.getStringValue());
                                    });

                            /**
                             * 接口上下文信息设置
                             */
                            Map<String,Object> context = new HashMap<>();
                            context.put("sessionId",instance.getSessionId());
                            if (parameterMap.containsKey("properties")){
                                String props = parameterMap.get("properties");
                                for (String prop : props.split(",")) {
                                    String key = prop.trim();
                                    String valueVar = parameterMap.get(key);
                                    context.put("param_"+key,instance.getTempVars().get(valueVar));
                                }
                            }

                            try {
                                InvokeResult result = serviceInvoker.invoke(api.getTemplateContext(),context);
                                serviceStatus.setCurrentValue(result.getResult().toString());
                                instance.getTempVars().put(serviceStatus.getOutputVar(),result.getResult().toString());
                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                        }else {
                            serviceStatus.setCurrentValue(value);
                            instance.getTempVars().put(serviceStatus.getOutputVar(),value);
                        }
                        //修改task状态
                        taskService.complete(task.getId());
                    }
                });
        instanceRepository.saveAndFlush(instance);

        return Collections.singletonMap("result", instance);
    }

    @CrossOrigin
    @RequestMapping(value="/process/finish/{id}/{serviceId}",method= RequestMethod.GET)
    public Map finishSession(@PathVariable("id") Long sessionId,
                             @PathVariable("serviceId") long serviceId,
                             @RequestParam("value") String value){
        return updateSession(sessionId,serviceId,"FINISH",value);
    }

    @CrossOrigin
    @RequestMapping(value="/process/download/{id}",method= RequestMethod.GET)
    public void generateDiagram(@PathVariable("id")String processId,HttpServletResponse httpServletResponse){
        sessionManager.generateDiagram(httpServletResponse, processId);
    }

    @CrossOrigin
    @RequestMapping(value="/process/downloadXML/{name}",method= RequestMethod.GET)
    public void generateXML(@PathVariable("name")String name, @RequestParam("tasks") String tasks,HttpServletResponse httpServletResponse) throws IOException {
        String xml = sessionManager.generateXML(Arrays.stream(tasks.split(",")).collect(Collectors.toList()),name);
        httpServletResponse.getWriter().write(xml);
        httpServletResponse.getWriter().flush();
    }

    @CrossOrigin @RequestMapping(value="/solution/{id}",method= RequestMethod.GET)
    public ServiceSolution getServiceSolutionById(@PathVariable("id")Long id){
        return getById(id,solutionRepository);
    }

    @CrossOrigin @RequestMapping(value="/solution/list",method= RequestMethod.GET)
    public List<ServiceSolution> listServiceSolution(){
        System.out.println("/solution/list");
        return solutionRepository.findAll();
    }

    @CrossOrigin @RequestMapping(value="/solution/listByRequire/{requireId}",method= RequestMethod.GET)
    public List<ServiceSolution> listServiceSolution(@PathVariable("requireId")Integer requireId){
        ServiceSolution solution = new ServiceSolution();
        solution.setRequireId(requireId);
        Example<ServiceSolution> example = Example.of(solution);
        return solutionRepository.findAll(example);
    }

    @CrossOrigin @RequestMapping(value="/solution/query",method= RequestMethod.GET)
    public Page<ServiceSolution> queryServiceSolution(
            @RequestParam(value = "creator",defaultValue = "") String creator,
            @RequestParam(value = "description",defaultValue = "")String description,
            @RequestParam(value = "state",defaultValue = "")String state,
            @RequestParam(value = "page",defaultValue = "0") int page,
            @RequestParam(value = "limit",defaultValue = "10")int limit){
        if (page<0){
            page=0;
        }
        if (limit<=0){
            limit=10;
        }
        ServiceSolution solution = new ServiceSolution();

        UserInfo user = new UserInfo();
        user.setName(creator);
        List<UserInfo> users = userInfoRepository.findAll(Example.of(user));
        if (users.size()>0){
            solution.setCreator(users.get(0));
        }

        ServiceSolution.State solutionState;
        try {
            solutionState = ServiceSolution.State.valueOf(state);
        }catch (IllegalArgumentException|NullPointerException ex){
            solutionState = null;
        }
        solution.setState(solutionState);
        solution.setDescription(description);

        Example<ServiceSolution> example = Example.of(solution,
                ExampleMatcher.matching().withStringMatcher(
                        ExampleMatcher.StringMatcher.CONTAINING));

        return solutionRepository.findAll(example, PageRequest.of(page,limit));
    }


//    @CrossOrigin @RequestMapping(value="/solution/todo/service",method= RequestMethod.GET)
//    public Page<ServiceStatus> queryToDoService(
//            @RequestParam(value = "userName",defaultValue = "") String userName,
//            @RequestParam(value = "page",defaultValue = "0") int page,
//            @RequestParam(value = "limit",defaultValue = "10")int limit){
//        ServiceSolution solution = new ServiceSolution();
//        UserInfo user = new UserInfo();
//        user.setName(userName);
//        List<UserInfo> users = userInfoRepository.findAll(Example.of(user));
//        UserInfo curUser = null;
//
//        if (users.size()>0){
//            curUser = users.get(0);
//        }else{
//            System.out.printf("用户名不存在");
//            return null;
//        }
//
//        ServiceStatus serviceStatus = new ServiceStatus();
//        serviceStatus.setUserAssignee(curUser.getUid());
//        Example<ServiceStatus> example = Example.of(serviceStatus);
//
//        Page<ServiceStatus> pageRequest = serviceStatusRepository.findAll(example, PageRequest.of(page,limit));
//
//
//        return pageRequest;
//    }
    // 重写以上注释代码，如果发生其他隐藏问题，可以修改回去
    @CrossOrigin @RequestMapping(value="/solution/todo/service",method= RequestMethod.GET)
    public Page<ServiceStatus> queryToDoService(
            @RequestParam(value = "userName",defaultValue = "") String userName,
            @RequestParam(value = "page",defaultValue = "0") int page,
            @RequestParam(value = "limit",defaultValue = "10")int limit,
            @RequestParam(value = "stage",defaultValue = "") String serviceStage){
        // 获取用户角色
        UserInfo user = new UserInfo();
        user.setName(userName);
        List<UserInfo> users = userInfoRepository.findAll(Example.of(user));
        UserInfo curUser = null;
        if (users.size()>0){
            curUser = users.get(0);
        }else{
            System.out.printf("用户名不存在");
            return null;
        }
        String userRole = userGroupRepository.queryByUserId(curUser.getUid()).get(0).getGroupName();

        // 查询本地服务方案涉及的服务
        ServiceStatus serviceStatus = new ServiceStatus();
        serviceStatus.setRoleAssignee(userRole);
        if(!serviceStage.equals("")){
            serviceStatus.setServiceStage(ServiceStatus.ServiceStage.valueOf(serviceStage));
        }
//        serviceStatus.setNodeId(nodeService.getIosId());
        Example<ServiceStatus> serviceStatusExample = Example.of(serviceStatus);
        Page<ServiceStatus> serviceStatusPage = serviceStatusRepository.findAll(serviceStatusExample, PageRequest.of(page,limit));

        return serviceStatusPage;
    }

    @CrossOrigin @RequestMapping(value="/solution/todo/extern/service",method= RequestMethod.GET)
    public Page<ExternServiceStatus> queryExternToDoService(
            @RequestParam(value = "userName",defaultValue = "") String userName,
            @RequestParam(value = "page",defaultValue = "0") int page,
            @RequestParam(value = "limit",defaultValue = "10")int limit,
            @RequestParam(value = "stage",defaultValue = "") String serviceStage){
        // 获取用户角色
        UserInfo user = new UserInfo();
        user.setName(userName);
        List<UserInfo> users = userInfoRepository.findAll(Example.of(user));
        UserInfo curUser = null;
        if (users.size()>0){
            curUser = users.get(0);
        }else{
            System.out.printf("用户名不存在");
            return null;
        }
        String userRole = userGroupRepository.queryByUserId(curUser.getUid()).get(0).getGroupName();

        // 查询外部节点服务方案涉及到的服务
        ExternServiceStatus externServiceStatus = new ExternServiceStatus();
        externServiceStatus.setRoleAssignee(userRole);
        Example<ExternServiceStatus> externServiceStatusExample = Example.of(externServiceStatus);

        Page<ExternServiceStatus> externServiceStatusPage = externServiceStatusRepository.findAll(externServiceStatusExample, PageRequest.of(page,limit));

        return externServiceStatusPage;
    }


    @Transactional
    @CrossOrigin @RequestMapping(value="/solution/create",method= RequestMethod.GET)
    public Map<String,Object> addServiceSolution(
            @RequestParam(value = "requireId",defaultValue = "0") Integer requireId,
            @RequestParam(value = "creator",defaultValue = "") String creator,
            @RequestParam(value = "description",defaultValue = "")String description
    ){
        Map<String,Object> json = new HashMap<>();
        ServiceSolution solution = new ServiceSolution();
        solution.setDescription(description);
        UserInfo user = new UserInfo();
        user.setName(creator);
        List<UserInfo> users = userInfoRepository.findAll(Example.of(user));
        if (users.size()>0){
            solution.setCreator(users.get(0));
        }else {
            json.put("success",false);
            json.put("message","传入的用户名无效");
        }

        if (requireId<=0){
            json.put("success",false);
            json.put("message","传入的需求ID无效");
        }
        solution.setRequireId(requireId);
        solution.setId(snowFlake.nextId());
        solution.setState(ServiceSolution.State.INITIALIZATION);
        solution.setInitialTimestamp(new Date());

        solution = solutionRepository.saveAndFlush(solution);
        json.put("success",true);
        json.put("result",solution);
        return json;
    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value="/solution/toEditing/{id}",method= RequestMethod.GET)
    public Map<String,Object> updateServiceSolutionStateToEditing(@PathVariable("id")Long id){
        System.out.println("toEditing");
        Map<String,Object> json = new HashMap<>();
        Optional<ServiceSolution> optional = solutionRepository.findById(id);
        if (optional.isPresent()){
            ServiceSolution solution = optional.get();
            if (solution.getState()!=ServiceSolution.State.INITIALIZATION
//                    && solution.getState()!=ServiceSolution.State.EDITING
            ){
                json.put("success",false);
                json.put("message","服务方案已进行匹配");
            }else {
                solution.setState(ServiceSolution.State.EDITING);
                solution = solutionRepository.saveAndFlush(solution);
                json.put("success",true);
                json.put("result",solution);
            }
        }else {
            json.put("success",false);
            json.put("message","传入的ID无效");
        }
        return json;
    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value="/solution/toCreated/{id}",method= RequestMethod.GET)
    public Map<String,Object> updateServiceSolutionStateToCreated(@PathVariable("id")Long id,
                                                                  @RequestParam("url")String url){
        System.out.println("toCreated");
        Map<String,Object> json = new HashMap<>();
        Optional<ServiceSolution> optional = solutionRepository.findById(id);
        if (optional.isPresent()){
            ServiceSolution solution = optional.get();
            if (solution.getState()!=ServiceSolution.State.EDITING
//                    && solution.getState()!=ServiceSolution.State.EDITING
            ){
                json.put("success",false);
                json.put("message","服务方案已生成");
            }else {
                solution.setState(ServiceSolution.State.CREATED);
                solution.setOperationUrl(url);
                solution = solutionRepository.saveAndFlush(solution);
                json.put("success",true);
                json.put("result",solution);
            }
        }else {
            json.put("success",false);
            json.put("message","传入的ID无效");
        }
        return json;
    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value="/solution/start/{id}",method= RequestMethod.POST)
    public Map<String,Object> startSolutionState(@PathVariable("id")Long id,@RequestBody Map<String,String> body){
        System.out.println(id);
        Map<String,Object> json = new HashMap<>();
        Optional<ServiceSolution> optional = solutionRepository.findById(id);
        if (optional.isPresent()){
            ServiceSolution solution = optional.get();
            if (solution.getState()!=ServiceSolution.State.CREATED
//                    && solution.getState()!=ServiceSolution.State.EDITING
            ){
                json.put("success",false);
                json.put("message","服务方案已部署");
            }else {
                solution.setState(ServiceSolution.State.RUNNING);
                solution.setStartTimestamp(new Date());
                //TODO 加入服务方案的执行逻辑
                String bpmn = body.get("bpmn");
                System.out.println(bpmn);
                String filename = body.get("filename");
                System.out.println(filename);
                SolutionInstance instance = sessionManager.initSolution(id,filename,bpmn);
                solutionRepository.saveAndFlush(solution);
                json.put("success",true);
                json.put("result",instance.getSessionId());
            }
        }else {
            json.put("success",false);
            json.put("message","传入的ID无效");
        }
        return json;
    }


    @Transactional
    @CrossOrigin
    @RequestMapping(value="/solution/startInstance/{id}",method= RequestMethod.GET)
    public Map<String,Object> startSolutionInstance(@PathVariable("id")Long id){
        Map<String,Object> json = new HashMap<>();
        Optional<SolutionInstance> optional = instanceRepository.findById(id);
        if (optional.isPresent()){
            if (optional.get().getState()!= ServiceSolution.State.INITIALIZATION){
                json.put("success",false);
                json.put("message","方案实例已启动！");
                return json;
            }
            SolutionInstance instance = sessionManager.startSolution(optional.get());
            if (instance==null){
                json.put("success",false);
                json.put("message","请先为流程各阶段指派人员完成！");
            }else {
                json.put("success",true);
                json.put("result",instance.getSessionId());
            }
        }else {
            json.put("success",false);
            json.put("message","传入的ID无效");
        }
        return json;
    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value="/assign/{id}/{uid}",method= RequestMethod.POST)
    public Map<String,Object> assignWorker(@PathVariable("id")Long id,@PathVariable("uid")String uid){
        Map<String,Object> json = new HashMap<>();
        Optional<ServiceStatus> optional = serviceStatusRepository.findById(id);
        if (optional.isPresent()){
            ServiceStatus serviceStatus = optional.get();
            serviceStatus.setUserAssignee(uid);
            json.put("success",true);
            json.put("result",uid);
        }else {
            json.put("success",false);
            json.put("message","传入的ID无效");
        }
        return json;
    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value="/assignRole/{id}/{role}",method= RequestMethod.GET)
    public Map<String,Object> assignRole(@PathVariable("id")Long id,@PathVariable("role")String role){
        Map<String,Object> json = new HashMap<>();
        Optional<ServiceStatus> optional = serviceStatusRepository.findById(id);
        if (optional.isPresent()){
            ServiceStatus serviceStatus = optional.get();
            serviceStatus.setRoleAssignee(role);
            json.put("success",true);
            json.put("result",role);
            serviceStatusRepository.saveAndFlush(serviceStatus);
        }else {
            json.put("success",false);
            json.put("message","传入的ID无效");
        }
        return json;
    }

    @Autowired
    private ServiceStatusRepository serviceStatusRepository;

//    @Transactional
//    @CrossOrigin
//    @RequestMapping(value="/solution/update/{id}",method= RequestMethod.POST)
//    public ServiceSolution updateServiceSolution(
//            @PathVariable("id")Long id,
//            @RequestBody ServiceSolution context){
//        context.setId(id);
//        return solutionRepository.save(context);
//    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value="/solution/{id}",method= RequestMethod.DELETE)
    public boolean deleteServiceSolution(@PathVariable("id")Long id){
        solutionRepository.deleteById(id);
        return true;
    }

    @CrossOrigin
    @RequestMapping(value="/testService/{id}",method= RequestMethod.GET)
    public InvokeResult testApi(@PathVariable("id") Long apiId,@RequestParam("context") String context){
        Optional<ServiceApi> api = apiRepository.findById(apiId);
        if (api.isPresent()){
            String template = api.get().getTemplateContext();
            try {
                return serviceInvoker.invoke(template,JSONObject.fromObject(context));
            } catch (Exception e) {
                InvokeResult result = new InvokeResult();
                result.setSuccess(false);
                result.setRawText(e.getMessage());
                return result;
            }
        }
        InvokeResult result = new InvokeResult();
        result.setSuccess(false);
        result.setRawText("服务接口不存在！");
        return result;
    }

    @Autowired
    private ServiceInvoker serviceInvoker;
    @Autowired
    private ServiceApiRepository apiRepository;



    @Autowired
    private RuntimeService runtimeService;
    @Autowired
    private TaskService taskService;
    @Autowired
    private RepositoryService repositoryService;

    @Autowired
    SessionManager sessionManager;
    @Autowired
    ServiceSolutionRepository solutionRepository;
    @Autowired
    SolutionInstanceRepository instanceRepository;
    @Autowired
    UserInfoRepository userInfoRepository;

    @Autowired
    UserGroupRepository userGroupRepository;

    @Autowired
    NodeService nodeService;

    @Autowired
    ExternServiceStatusRepository externServiceStatusRepository;


    @Autowired
    RestTemplate restTemplate;
}
