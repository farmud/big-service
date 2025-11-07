//package cn.edu.hit.ices.solution.service;
//
//import cn.edu.hit.ices.service.entity.ServiceApi;
//import cn.edu.hit.ices.service.entity.ServiceApiType;
//import cn.edu.hit.ices.solution.dao.SolutionInstanceRepository;
//import cn.edu.hit.ices.solution.entity.InvokeResult;
//import cn.edu.hit.ices.solution.entity.ServiceStatus;
//import cn.edu.hit.ices.solution.entity.SolutionInstance;
//import org.flowable.bpmn.model.FieldExtension;
//import org.flowable.bpmn.model.ServiceTask;
//import org.flowable.engine.TaskService;
//import org.flowable.engine.delegate.DelegateExecution;
//import org.flowable.engine.delegate.JavaDelegate;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.data.domain.Example;
//import org.springframework.stereotype.Service;
//
//import java.util.*;
//
//@Service(value = "apiHandler")
//public class ApiHandler implements JavaDelegate {
//    @Autowired
//    private TaskService taskService;
//    @Autowired
//    SessionManager sessionManager;
//    @Autowired
//    private SolutionInstanceRepository instanceRepository;
//    @Autowired
//    private ServiceInvoker serviceInvoker;
//
//    @Override
//    public void execute(DelegateExecution execution){
//        String processId = execution.getProcessInstanceId();//获取Flowable的ProcessInstanceId
//
//        //根据ProcessInstanceId查找服务方案实例
//        SolutionInstance query = new SolutionInstance();
//        query.setProcessId(processId);
//        Timer timer = new Timer();
//        TimerTask task = new TimerTask() {
//            int count = 0;
//            @Override
//            public void run() {
//                count++;
//                Optional<SolutionInstance> sessionOptional = instanceRepository.findOne(Example.of(query));
//                if (sessionOptional.isPresent()){
//                    execute2(execution,sessionOptional.get());
//                }else if(count<10){
//                    timer.schedule(this,1000);
//                }else {
//                    //TODO　报错
//                    throw new RuntimeException("服务方案无法找到");
//                }
//            }
//        };
//        timer.schedule(task,1000);
//    }
//    public void execute2(DelegateExecution execution,SolutionInstance session) {
//        System.out.println("进入execute2");
//        System.out.println(execution.getCurrentFlowElement().getClass());
//        //从Flowable获取Task信息（其中的各项参数）
//        ServiceTask task = (ServiceTask) execution.getCurrentFlowElement();
//        Map<String,String> parameterMap = new HashMap<>();
//        for (FieldExtension fieldExtension : task.getFieldExtensions()) {
//            parameterMap.put(fieldExtension.getFieldName(),fieldExtension.getStringValue());
//        }
//        //获取该Task对应的服务Id
//        String serviceId = parameterMap.get("service_name");
////        现在的BPMN只指定到服务，将来会指定到接口，因此可能会有：
////        String apiId = parameterMap.get("api_id");
//
//        //找到该服务下的服务状态对象（ServiceStatus），ServiceStatus在服务方案实例创建时生成并初始化
//        Optional<ServiceStatus> statusOptional = session.getStatuses().stream()
//                .filter(serviceStatus -> serviceId.equals(""+serviceStatus.getServiceInfo().getId()))
//                .findFirst();
//        if (!statusOptional.isPresent()){
//            return;
//        }
//        ServiceStatus status = statusOptional.get();
//        cn.edu.hit.ices.service.entity.Service service = status.getServiceInfo();
//
//        Set<ServiceApi> apis = service.getApis();
//        //找到该服务的主要接口，将来如果加入了服务接口ID，就将此处的查询替换掉
//        ServiceApi api = apis.stream().filter(apii->apii.getApiType()== ServiceApiType.REQUEST)
//                .findFirst()
//                .orElse(null);
//
//        if (api == null) {
//            status.setServiceStage(ServiceStatus.ServiceStage.FAIL);
//            status.setErrorMessage("无法找到相应的接口！");
//            return;
//        }
//
//        /**
//         * 接口上下文信息设置
//         */
//        Map<String,Object> context = new HashMap<>();
//        //服务地址，例如：http://${service_path}/my_app
//        context.put("service_path",service.getServicePath());
//        context.put("sessionId",session.getSessionId());
//        if (parameterMap.containsKey("properties")){
//            String props = parameterMap.get("properties");
//            for (String prop : props.split(",")) {
//                String key = prop.trim();
//                String valueVar = parameterMap.get(key);
//                context.put("param_"+key,valueVar);
//            }
//        }
//
//    }
//
//    public void setTaskService(TaskService taskService) {
//        this.taskService = taskService;
//    }
//
//    public void setServiceInvoker(ServiceInvoker serviceInvoker) {
//        this.serviceInvoker = serviceInvoker;
//    }
//}
