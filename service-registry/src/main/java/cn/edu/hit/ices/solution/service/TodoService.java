package cn.edu.hit.ices.solution.service;

import cn.edu.hit.ices.solution.dao.ExternServiceStatusRepository;
import cn.edu.hit.ices.solution.dao.ServiceSolutionRepository;
import cn.edu.hit.ices.solution.dao.ServiceStatusRepository;
import cn.edu.hit.ices.solution.dao.SolutionInstanceRepository;
import cn.edu.hit.ices.solution.entity.ExternServiceStatus;
import cn.edu.hit.ices.solution.entity.ServiceSolution;
import cn.edu.hit.ices.solution.entity.ServiceStatus;
import cn.edu.hit.ices.solution.entity.SolutionInstance;
import com.alibaba.fastjson.JSONObject;
import org.flowable.engine.TaskService;
import org.flowable.task.api.Task;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Example;
import org.springframework.stereotype.Service;

import java.util.LinkedHashMap;
import java.util.Optional;

@Service
public class TodoService {

    @Autowired
    ExternServiceStatusRepository externServiceStatusRepository;

    @Autowired
    ServiceStatusRepository serviceStatusRepository;

    @Autowired
    TaskService taskService;

    @Autowired
    SolutionInstanceRepository instanceRepository;

    @Autowired
    ServiceSolutionRepository solutionRepository;

    public void saveExternTodoService(JSONObject jsonObject){
        ExternServiceStatus externServiceStatus = new ExternServiceStatus();
        externServiceStatus.copyFromMap((LinkedHashMap<String, Object>) jsonObject.get("extern"));
        externServiceStatusRepository.saveAndFlush(externServiceStatus);
    }

    public void changeTodoServiceState(net.sf.json.JSONObject jsonObject){
        ExternServiceStatus externServiceStatus = new ExternServiceStatus();
        externServiceStatus.setOriId(((Integer) jsonObject.get("oriId")).longValue());
        externServiceStatus.setSolutionNodeId((String) jsonObject.get("solutionNodeId"));
        Example<ExternServiceStatus> externServiceStatusExample = Example.of(externServiceStatus);
        Optional<ExternServiceStatus> externServiceStatusOptional = externServiceStatusRepository.findOne(externServiceStatusExample);
        externServiceStatus = externServiceStatusOptional.get();
        System.out.println(jsonObject.getString("context"));
        externServiceStatus.setContext(jsonObject.getString("context"));
        System.out.println(externServiceStatus.getContext());
        System.out.println("changeTodoServiceState Context: " + externServiceStatus.getContext());
        externServiceStatus.setServiceStage(ServiceStatus.ServiceStage.valueOf((String) jsonObject.get("stage")));
        externServiceStatus.setOutputVar((String) jsonObject.get("outputVar"));
        externServiceStatusRepository.saveAndFlush(externServiceStatus);
    }

    public void finishTodoService(JSONObject jsonObject){
        ServiceStatus serviceStatus = new ServiceStatus();
        Optional<ServiceStatus> optionalExternServiceStatus = serviceStatusRepository.findById(((Integer) jsonObject.get("statusId")).longValue());
        if(!optionalExternServiceStatus.isPresent()){
            System.out.println("无此服务");
            return;
        }
        serviceStatus = optionalExternServiceStatus.get();
        serviceStatus.setCurrentValue((String) jsonObject.get("currentValue"));
        serviceStatus.setServiceStage(ServiceStatus.ServiceStage.valueOf((String) jsonObject.get("stage")));

        SolutionInstance session = serviceStatus.getSession();
        Task task = taskService.createTaskQuery()
                .processInstanceId(session.getProcessId())
                .taskName(serviceStatus.getActivityName())
                .singleResult();
        session.getTempVars().put(serviceStatus.getOutputVar(), serviceStatus.getCurrentValue());
        //保存执行后结果，并修改task状态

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
    }

}
