package cn.edu.hit.ices.solution.service;

import cn.edu.hit.ices.solution.entity.SolutionInstance;
import cn.edu.hit.ices.solution.dao.SolutionInstanceRepository;
import org.flowable.bpmn.model.FlowableListener;
import org.flowable.engine.delegate.DelegateExecution;
import org.flowable.engine.delegate.ExecutionListener;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Example;
import org.springframework.stereotype.Service;

import java.util.Map;
import java.util.Optional;
import java.util.concurrent.ConcurrentHashMap;

@Service(value = "edgeListener")
public class EdgeListener implements ExecutionListener {
    @Autowired
    SessionManager sessionManager;
    @Autowired
    private SolutionInstanceRepository instanceRepository;

    @Override
    public void notify(DelegateExecution execution) {
        FlowableListener listener = execution.getCurrentFlowableListener();
        String processId = execution.getProcessInstanceId();
        SolutionInstance query = new SolutionInstance();
        query.setProcessId(processId);
        Optional<SolutionInstance> session = instanceRepository.findOne(Example.of(query));
        if (!session.isPresent())
            return;

        Map<String,String> parameterMap = new ConcurrentHashMap<>();
        listener.getFieldExtensions().stream()
                .forEach(fieldExtension -> {
                    parameterMap.put(fieldExtension.getFieldName(),fieldExtension.getStringValue());
                });
        if (parameterMap.containsKey("assign_from") && parameterMap.containsKey("assign_to")){
            String assign_to = parameterMap.get("assign_to");
            String assign_from = parameterMap.get("assign_from");
            System.out.println("assign_from："+assign_from);
            System.out.println("assign_to："+assign_to);
            System.out.println("assign_to_value："+session.get().getTempVars().get(assign_from));

            session.get().getTempVars().put(assign_to,session.get().getTempVars().get(assign_from));
        }
        instanceRepository.saveAndFlush(session.get());
    }
}
