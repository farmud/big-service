package cn.edu.hit.ices.solution.flowable;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
//import org.activiti.bpmn.model.BpmnModel;
import org.flowable.bpmn.converter.BpmnXMLConverter ;
import org.flowable.bpmn.converter.XMLStreamReaderUtil;
import org.flowable.bpmn.model.BpmnModel;
import org.flowable.bpmn.model.UserTask;

import javax.xml.stream.XMLInputFactory;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.XMLStreamReader;
import java.io.BufferedReader;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.List;
import java.util.stream.Collectors;

//测试 Flowable 的 candidateGroups 提取问题
public class BpmnTest {
    public static void main(String[] args) throws IOException, XMLStreamException {
//        BpmnModel model = new BpmnModel();
        BufferedReader modelEditorSource = Files.newBufferedReader(Paths.get("D:\\Projects\\BigService\\service-registry\\src\\main\\java\\cn\\edu\\hit\\ices\\solution\\process.bpmn20.xml"));
        XMLInputFactory factory = XMLInputFactory.newInstance();
        XMLStreamReader xmlStreamReader = factory.createXMLStreamReader(modelEditorSource);
        BpmnModel model = new BpmnXMLConverter().convertToBpmnModel(xmlStreamReader);

        model.getProcesses().forEach(process -> {
            System.out.println("----------------------------------");
            System.out.println("process id:" + process.getId());
            process.getFlowElements().forEach(flowElement -> {
                System.out.println("============================");
                System.out.println(flowElement.getName()+"\t"+flowElement.getId()+"\t"+flowElement.getClass().getName());
                if (flowElement instanceof UserTask){
                    UserTask userTask = (UserTask) flowElement;
                    List<String> groups = userTask.getCandidateGroups();
                    List<String> candidateUsers = userTask.getCandidateUsers();
                    String assignee = userTask.getAssignee();
                    System.out.println(groups);
                    System.out.println(candidateUsers);
                    System.out.println(assignee);
                }
                System.out.println("============================");
            });
            System.out.println("----------------------------------");
        });
    }
}
