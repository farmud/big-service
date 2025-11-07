//package cn.edu.hit.ices.solution.flowable;
//
//import bsh.Interpreter;
//import cn.edu.hit.ices.solution.service.SessionManager;
//import org.apache.commons.io.IOUtils;
//import org.flowable.bpmn.converter.BpmnXMLConverter;
//import org.flowable.bpmn.model.*;
//import org.flowable.engine.*;
//import org.flowable.engine.repository.Deployment;
//import org.flowable.image.ProcessDiagramGenerator;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.boot.CommandLineRunner;
//import org.springframework.boot.WebApplicationType;
//import org.springframework.boot.autoconfigure.SpringBootApplication;
//import org.springframework.boot.builder.SpringApplicationBuilder;
//import org.springframework.context.annotation.Bean;
//import org.springframework.context.annotation.ComponentScan;
//import org.springframework.web.client.RestTemplate;
//
//import java.io.IOException;
//import java.io.InputStream;
//import java.io.OutputStream;
//import java.lang.Process;
//import java.nio.file.Files;
//import java.nio.file.Paths;
//import java.nio.file.StandardOpenOption;
//import java.util.ArrayList;
//import java.util.Collections;
//import java.util.List;
//import java.util.Scanner;
//
//@SpringBootApplication
//@ComponentScan(basePackages = {"cn.edu.hit.ices.conf",
//        "cn.edu.hit.ices.solution.service","cn.edu.hit.ices.solution.flowable"})
//public class FlowableConsoleApplication implements CommandLineRunner{
//    @Bean
//    public RestTemplate restTemplate() {
//        return new RestTemplate();
//    }
//
//    public static void main(String[] args) {
//        SpringApplicationBuilder builder = new SpringApplicationBuilder(FlowableConsoleApplication.class);
//        builder.headless(false).web(WebApplicationType.NONE).run(args);
//    }
//
//    @Override
//    public void run(String... args) throws Exception {
////        String bytes = new String(convertToXML);
////        String bytes = Files.lines(Paths.get("D:\\Yu-hsin Wang\\Desktop\\201911040041101.bpmn20.xml")).collect(Collectors.joining(""));
////        System.out.println(bytes);
////        String tenantId = "2422042838839468037";//这个Id用于多租户，对每个用户生成一个，当前暂使用该固定值
////        Deployment deploy = repositoryService.createDeployment().tenantId(tenantId).addString("NewProcess.bpmn20.xml", bytes).deploy();
////        logger.info("======部署id:"+deploy.getId());
////        System.out.println("======部署id:"+deploy.getId());
////        repositoryService.createProcessDefinitionQuery().list().forEach(processDefinition -> {
////            repositoryService.deleteDeployment(processDefinition.getDeploymentId());
////                });
//
//        BpmnModel model = new BpmnModel();
//        /**
//         * 创建process节点 并添加至process
//         * <process id="myProcess" name="My process" isExecutable="true">
//         */
//        org.flowable.bpmn.model.Process process = new org.flowable.bpmn.model.Process();
//        //executabl内置默认为true
//        process.setId("myProcess");
//        process.setName("My process");
//
//
//        /**
//         * 创建开始结束节点 并添加至process
//         * <startEvent id="startevent1" name="Start"></startEvent>
//         * <endEvent id="endevent2" name="End"></endEvent>
//         */
//        StartEvent startEvent = new StartEvent();
//        startEvent.setId("startevent1");
//        startEvent.setName("Start");
//
//        EndEvent endEvent = new EndEvent();
//        endEvent.setId("endevent2");
//        endEvent.setName("End");
//
//        process.addFlowElement(startEvent);
//        process.addFlowElement(endEvent);
//
//        /**
//         * 创建任务节点 并添加至process
//         * <userTask id="usertask1" name="提交审批"></userTask>
//         */
//        UserTask userTask1 = genarateUserTask("usertask1","提交审批");
//        UserTask userTask2 = genarateUserTask("usertask2","总经理审批");
//        UserTask userTask3 = genarateUserTask("usertask3","部门经理审批");
//
//        process.addFlowElement(userTask1);
//        process.addFlowElement(userTask2);
//        process.addFlowElement(userTask3);
//        /**
//         * 创建排他网关 并添加至process
//         * <exclusiveGateway id="exclusivegateway1" name="Exclusive Gateway"></exclusiveGateway>
//         */
//        ExclusiveGateway exclusiveGateway = genarateExclusiveGateway("exclusivegateway1","Exclusive Gateway");
//
//        process.addFlowElement(exclusiveGateway);
//
//        /**
//         * 创建连线 并添加至process
//         * <sequenceFlow id="flow1" sourceRef="startevent1" targetRef="usertask1"></sequenceFlow>
//         */
//        SequenceFlow sequenceFlow1 = genarateSequenceFlow("flow1","","startevent1","usertask1","",process);
//        process.addFlowElement(sequenceFlow1);
//        /**
//         * 创建连线 并添加至process
//         * <sequenceFlow id="flow2" sourceRef="usertask1" targetRef="exclusivegateway1"></sequenceFlow>
//         */
//        SequenceFlow sequenceFlow2 = genarateSequenceFlow("flow2","","usertask1","exclusivegateway1","",process);
//        process.addFlowElement(sequenceFlow2);
//
//        /**
//         * 创建连线 并添加至process
//         * <sequenceFlow id="flow3" name="大于三天" sourceRef="exclusivegateway1" targetRef="usertask2">
//         *     <conditionExpression xsi:type="tFormalExpression"><![CDATA[${day>3}]]></conditionExpression>
//         *  </sequenceFlow>
//         */
//        SequenceFlow sequenceFlow3 = genarateSequenceFlow("flow3","大于三天","exclusivegateway1","usertask2","${day>3}",process);
//        process.addFlowElement(sequenceFlow3);
//
//        /**
//         * 创建连线 并添加至process
//         * <sequenceFlow id="flow4" name="小于三天" sourceRef="exclusivegateway1" targetRef="usertask3">
//         *    <conditionExpression xsi:type="tFormalExpression"><![CDATA[${day<=3}]]></conditionExpression>
//         *  </sequenceFlow>
//         */
//        SequenceFlow sequenceFlow4 = genarateSequenceFlow("flow4","小于三天","exclusivegateway1","usertask3","${day<=3}",process);
//        process.addFlowElement(sequenceFlow4);
//
//        /**
//         * 创建连线 并添加至process
//         *     <sequenceFlow id="flow6" sourceRef="usertask2" targetRef="endevent2"></sequenceFlow>
//         *     <sequenceFlow id="flow7" sourceRef="usertask3" targetRef="endevent2"></sequenceFlow>
//         */
//        SequenceFlow sequenceFlow6 = genarateSequenceFlow("flow6","","usertask2","endevent2","",process);
//        SequenceFlow sequenceFlow7 = genarateSequenceFlow("flow7","","usertask3","endevent2","",process);
//        process.addFlowElement(sequenceFlow6);
//        process.addFlowElement(sequenceFlow7);
//
//        /**
//         * 为排他网关添加出线
//         */
//        List<SequenceFlow> outgoingFlows = new ArrayList<>();
//        outgoingFlows.add(sequenceFlow3);
//        outgoingFlows.add(sequenceFlow4);
//        exclusiveGateway.setOutgoingFlows(outgoingFlows);
//
//        /**
//         * 将process封装至模型对象
//         */
//        model.addProcess(process);
//
//        BpmnXMLConverter bpmnXMLConverter = new BpmnXMLConverter();
//        byte[] bytes = bpmnXMLConverter.convertToXML(model);
//        System.out.println(new String(bytes));
//
//        System.exit(0);
//
//        ProcessEngineConfiguration engconf = processEngine.getProcessEngineConfiguration();
//        ProcessDiagramGenerator diagramGenerator = engconf.getProcessDiagramGenerator();
//        OutputStream out = Files.newOutputStream(Paths.get("D:\\Yu-hsin Wang\\Desktop\\课题\\多层聚合\\test.jpg"),
//                StandardOpenOption.CREATE,StandardOpenOption.WRITE);
////        sessionManager.generateJPG(model,out);
//
//        InputStream in = ((org.flowable.image.impl.DefaultProcessDiagramGenerator)diagramGenerator)
//                            .generateDiagram(model, "bmp", Collections.emptyList(),false);
//        byte[] buf = new byte[1024];
//        int legth = 0;
//        try {
//            while ((legth = in.read(buf)) != -1) {
//                out.write(buf, 0, legth);
//            }
//            out.flush();
//        } catch (IOException e) {
//            e.printStackTrace();
//        } finally {
//            IOUtils.closeQuietly(out);
//            IOUtils.closeQuietly(in);
//        }
//
//        System.out.println("Created!");
//        System.exit(0);
//
//        Scanner scanner = new Scanner(System.in);
//        System.out.println("请输入命令：/help--帮助，/exit 退出, /list 输出未完成的语句");
//        Interpreter interpreter = new Interpreter();
//        interpreter.set("context",this);
//
//
//        List<String> context = new ArrayList<>();
//        while (true){
//            String line = scanner.nextLine();
//            if (line.trim().equalsIgnoreCase("/exit")){
//                break;
//            }
//            if (line.trim().equalsIgnoreCase("/help")){
//                System.out.println("请输入命令：/help--帮助，/exit 退出, /list 输出未完成的语句");
//            }
//            if (line.trim().equalsIgnoreCase("/list")){
//                context.forEach(System.out::println);
//            }
//
//            if (!line.endsWith(" \\")) {
//                context.add(line);
//                try {
//                    interpreter.eval(String.join(" ", context));
//                }catch (Exception ex){
//                    ex.printStackTrace();
//                }
//                context.clear();
//            }else {
//                context.add(line.substring(0,line.length()-2));
//            }
//        }
//        System.exit(0);
//    }
//
//    /**
//     * 创建连线
//     */
//    private SequenceFlow genarateSequenceFlow(String id, String name,String sourceRef, String tartgetRef, String conditionExpression, org.flowable.bpmn.model.Process process) {
//        SequenceFlow sequenceFlow = new SequenceFlow(sourceRef,tartgetRef);
//        sequenceFlow.setId(id);
//        if(name != null && name != ""){
//            sequenceFlow.setName(name);
//        }
//        sequenceFlow.setSourceFlowElement(process.getFlowElement(sourceRef));
//        sequenceFlow.setTargetFlowElement(process.getFlowElement(tartgetRef));
//        if(conditionExpression !=null && conditionExpression != ""){
//            sequenceFlow.setConditionExpression(conditionExpression);
//        }
//        return sequenceFlow;
//    }
//
//    /**
//     * 创建排他网关
//     */
//    private ExclusiveGateway genarateExclusiveGateway(String id, String name) {
//        ExclusiveGateway exclusiveGateway = new ExclusiveGateway();
//        exclusiveGateway.setId(id);
//        exclusiveGateway.setName(name);
//        return exclusiveGateway;
//    }
//
//    /**
//     * 创建用户人物节点
//     */
//    private UserTask genarateUserTask(String id, String name) {
//        UserTask userTask = new UserTask();
//        userTask.setId(id);
//        userTask.setName(name);
//        return userTask;
//    }
//
//    public interface FlowableContext{
//        ProcessEngine getProcessEngine();
//
//        RuntimeService getRuntimeService();
//
//        TaskService getTaskService();
//
//        RepositoryService getRepositoryService() ;
//
//        DynamicBpmnService getDynamicBpmnService();
//    }
//    public static FlowableContext context;
//
//
///*
//public static class ConsoleApplication implements CommandLineRunner, FlowableContext {
//@Override
//public void run(String... args) throws Exception {
//Scanner scanner = new Scanner(System.in);
//System.out.println("请输入命令：/help--帮助，/exit 退出, /list 输出未完成的语句");
//context =this;
//Interpreter interpreter = new Interpreter();
//interpreter.set("context",this);
//
//List<String> context = new ArrayList<>();
//while (true){
//String line = scanner.nextLine();
//if (line.trim().equalsIgnoreCase("/exit")){
//break;
//}
//if (line.trim().equalsIgnoreCase("/help")){
//System.out.println("请输入命令：/help--帮助，/exit 退出, /list 输出未完成的语句");
//}
//if (line.trim().equalsIgnoreCase("/list")){
//context.forEach(System.out::println);
//}
//
//context.add(line.substring(0,line.length()-2));
//if (!line.endsWith(" \\")) {
//interpreter.eval(String.join(" ", context));
//context.clear();
//}
//}
//System.exit(0);
//
////        if (Capabilities.haveSwing()) {
////            Util.startSplashScreen();
////
////            try {
////                interpreter.eval("desktop()");
////            } catch (EvalError evalError) {
////                System.err.println("Couldn't start desktop: " + evalError);
////            }
////        } else {
////            System.err.println("Can't find javax.swing package:  An AWT based Console is available but not built by default.");
////        }
//
//System.in.read();
//
//System.out.println("Number of process definitions : "
//+ repositoryService.createProcessDefinitionQuery().count());
//repositoryService.createProcessDefinitionQuery().list().forEach(processDefinition -> {
//System.out.println(processDefinition);
//System.out.println(processDefinition.getKey());
//System.out.println(processDefinition.getDescription());
//System.out.println(processDefinition.getVersion());
//});
//
//System.out.println("Number of tasks : " + taskService.createTaskQuery().count());
//taskService.createTaskQuery().list().forEach(task -> {
//System.out.println(task);
//System.out.println(task.getProcessDefinitionId());
//System.out.println(task.getProcessInstanceId());
//System.out.println(task.getProcessVariables());
//});
//
//List<Execution> executionList = runtimeService.createExecutionQuery()  //创建正在执行的流程查询对象
//.processDefinitionKey("Expense")   //根据流程定义的key查询
//.orderByProcessInstanceId()  //根据流程实例id排序
//.desc()  //倒序
//.list();  //查询出集合
//for(Execution execution: executionList){
//System.out.println("正在执行的流程对象的id: "+execution.getId());
//System.out.println("所属流程实例的id:"+execution.getProcessInstanceId());
//System.out.println("正在活动的节点的id: "+execution.getActivityId());
//}
//
////        BpmnModel bpmnModel = new BpmnModel();
//
//System.exit(0);
//
////        String bytes = new String(convertToXML);
//String bytes = Files.lines(Paths.get("D:\\Yu-hsin Wang\\Desktop\\课题\\平台开发\\NewProcess.bpmn20.xml")).collect(Collectors.joining(""));
//System.out.println(bytes);
//String tenantId = "2422042838839468037";//这个Id用于多租户，对每个用户生成一个，当前暂使用该固定值
//Deployment deploy = repositoryService.createDeployment().tenantId(tenantId).addString("NewProcess.bpmn20.xml", bytes).deploy();
////        logger.info("======部署id:"+deploy.getId());
//System.out.println("======部署id:"+deploy.getId());
//}
//
//*/
//@Autowired
//        private ProcessEngine processEngine;
//        @Autowired
//        private RuntimeService runtimeService;
//        @Autowired
//        private TaskService taskService;
//        @Autowired
//        private RepositoryService repositoryService;
//        @Autowired
//        private DynamicBpmnService dynamicBpmnService;
//
//        @Autowired
//    SessionManager sessionManager;
//
//        public ProcessEngine getProcessEngine() {
//            return processEngine;
//        }
//
//        public void setProcessEngine(ProcessEngine processEngine) {
//            this.processEngine = processEngine;
//        }
//
//        public RuntimeService getRuntimeService() {
//            return runtimeService;
//        }
//
//        public void setRuntimeService(RuntimeService runtimeService) {
//            this.runtimeService = runtimeService;
//        }
//
//        public TaskService getTaskService() {
//            return taskService;
//        }
//
//        public void setTaskService(TaskService taskService) {
//            this.taskService = taskService;
//        }
//
//        public RepositoryService getRepositoryService() {
//            return repositoryService;
//        }
//
//        public void setRepositoryService(RepositoryService repositoryService) {
//            this.repositoryService = repositoryService;
//        }
//
//        public DynamicBpmnService getDynamicBpmnService() {
//            return dynamicBpmnService;
//        }
//
//        public void setDynamicBpmnService(DynamicBpmnService dynamicBpmnService) {
//            this.dynamicBpmnService = dynamicBpmnService;
//        }
////    }
//}
//
