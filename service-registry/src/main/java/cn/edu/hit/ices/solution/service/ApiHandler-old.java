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
//
//    @Override
//    public void execute(DelegateExecution execution) {
//        String processId = execution.getProcessInstanceId();//获取Flowable的ProcessInstanceId
//
//        //根据ProcessInstanceId查找服务方案实例
//        SolutionInstance query = new SolutionInstance();
//        query.setProcessId(processId);
//        Optional<SolutionInstance> sessionOptional = instanceRepository.findOne(Example.of(query));
//        if (!sessionOptional.isPresent()){
//            return;
//        }
//        SolutionInstance session = sessionOptional.get();
//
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
//        //查看该服务有无初始化接口，如果有，则在主要接口执行前调用之
//        Optional<ServiceApi> beforeApi = apis.stream().filter(x->x.getApiType()==ServiceApiType.BEFORE).findFirst();
//        if (beforeApi.isPresent()){
//            InvokeResult result = null;
//            try {
//                result = serviceInvoker.invoke(beforeApi.get(),context);
//                //是否请求成功, 此处允许没有返回（result为空）,但不允许请求失败
//                if (result!=null && !result.isSuccess()){
//                    status.setServiceStage(ServiceStatus.ServiceStage.FAIL);
//                    status.setErrorMessage("初始化接口调用失败！");
//                    return;
//                }
//            } catch (Exception e) {
////                e.printStackTrace();
//                status.setServiceStage(ServiceStatus.ServiceStage.FAIL);
//                status.setErrorMessage("初始化接口调用失败，"+e.getMessage());
//                return;
//            }
//        }
//
//        //主要接口调用
//        InvokeResult result = null;
//        try {
//            result = serviceInvoker.invoke(api,context);
//            //是否请求成功，此处为主接口，必须有返回结果，且调用需成功
//            if (result==null || !result.isSuccess()){
//                status.setServiceStage(ServiceStatus.ServiceStage.FAIL);
//                status.setErrorMessage("接口调用失败！");
//                return;
//            }
//            status.setCurrentValue(result.getResult().toString());
////            status.setServiceStage(ServiceStatus.ServiceStage.FINISH);
//        }
//        catch (Exception e) {
////            e.printStackTrace();
//            status.setServiceStage(ServiceStatus.ServiceStage.FAIL);
//            status.setErrorMessage("接口调用失败，"+e.getMessage());
//            return;
//        }
//
//        //查看该服务有无After接口，如果有，则在主要接口执行后调用，该接口的若存在返回值，则使用该接口返回覆盖主接口结果
//        Optional<ServiceApi> afterApi = apis.stream().filter(x->x.getApiType()==ServiceApiType.AFTER).findFirst();
//        if (afterApi.isPresent()){
//            InvokeResult result2 = null;
//            try {
//                result2 = serviceInvoker.invoke(afterApi.get(),context);
//                //是否请求成功, 非主要接口，允许没有返回（result为空）,但不允许请求失败
//                if (result2!=null && !result.isSuccess()){
//                    status.setServiceStage(ServiceStatus.ServiceStage.FAIL);
//                    status.setErrorMessage("After接口调用失败！");
//                    return;
//                }
//                if (result2!=null){
//                    status.setCurrentValue(result2.getResult().toString());
//                }
//            } catch (Exception e) {
////                e.printStackTrace();
//                status.setServiceStage(ServiceStatus.ServiceStage.FAIL);
//                status.setErrorMessage("After接口调用失败，"+e.getMessage());
//                return;
//            }
//        }
//
//        //parameterMap["output_var"] 存放的是服务执行完成后将结果赋给那个临时变量
//        if (parameterMap.containsKey("output_var")){
//            status.setOutputVar(parameterMap.get("output_var"));
//            session.getTempVars().put(parameterMap.get("output_var"),status.getCurrentValue());
//        }
//
//        status.setServiceStage(ServiceStatus.ServiceStage.FINISH);
//        instanceRepository.saveAndFlush(session);
//
//        //结束该Flowable Task
//        taskService.complete(task.getId());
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
