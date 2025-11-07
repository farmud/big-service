package cn.edu.hit.ices.solution.component;

import cn.edu.hit.ices.service.dao.ServiceRepository;
import cn.edu.hit.ices.service.entity.ServiceApi;
import cn.edu.hit.ices.service.entity.ServiceApiType;
import cn.edu.hit.ices.solution.config.RabbitConfig;
import cn.edu.hit.ices.solution.dao.NodeInfo;
import cn.edu.hit.ices.solution.dao.ServiceStatusRepository;
import cn.edu.hit.ices.solution.dao.SolutionInstanceRepository;
import cn.edu.hit.ices.solution.entity.InvokeResult;
import cn.edu.hit.ices.solution.entity.ServiceStatus;
import cn.edu.hit.ices.solution.entity.SolutionInstance;
import cn.edu.hit.ices.solution.service.NodeService;
import cn.edu.hit.ices.solution.service.ServiceInvoker;
import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.alibaba.fastjson.TypeReference;
import com.alibaba.fastjson.serializer.SerializerFeature;
import com.rabbitmq.client.Channel;
import org.flowable.engine.TaskService;
import org.springframework.amqp.core.Message;

import org.springframework.amqp.rabbit.annotation.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Example;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

@Component
public class RabbitMQConsumer {

    @Autowired
    private SolutionInstanceRepository instanceRepository;

    @Autowired
    private ServiceStatusRepository serviceStatusRepository;

    @Autowired
    private TaskService taskService;

    @Autowired
    private RabbitMQProducer rabbitMQProducer;

    @Autowired
    private ServiceRepository serviceRepository;

    @Autowired
    private NodeService nodeService;

    @Autowired
    private ExServiceComponent exServiceComponent;

    @Autowired
    private ServiceInvoker serviceInvoker;

    @RabbitListener(
            bindings = @QueueBinding(
                    value = @Queue(value = RabbitConfig.QUEUE_SOLUTION, durable = "true"),
                    exchange = @Exchange(value = RabbitConfig.EXCHANGE, type = "direct", durable = "true"),
                    key = RabbitConfig.ROUTEKEY_SOLUTION
            )
    )
    @RabbitHandler
    public void processSolution(Message message, Channel channel) throws IOException{
        long deliveryTag = message.getMessageProperties().getDeliveryTag();
        try {
//            System.out.println(message);

            // 手工ack
//            channel.basicAck(deliveryTag,true);
            channel.basicNack(deliveryTag,false,true);
            System.out.println("Consumer#solution-----message-----success:    " + new String(message.getBody()));
            Thread.sleep(5000);
        } catch (InterruptedException e) {
            e.printStackTrace();
            channel.basicNack(deliveryTag,false,true);
            System.out.println("Consumer#solution-----message-----failure");
        }

    }

    @RabbitListener(
            bindings = @QueueBinding(
                    value = @Queue(value = RabbitConfig.QUEUE_SOLUTION, durable = "true"),
                    exchange = @Exchange(value = RabbitConfig.EXCHANGE, type = "direct", durable = "true"),
                    key = RabbitConfig.ROUTEKEY_SOLUTION
            )
    )
    @RabbitHandler
    public void processSolution1(Message message, Channel channel) throws IOException{
        long deliveryTag = message.getMessageProperties().getDeliveryTag();
        try {
//            System.out.println(message);

            // 手工ack
            channel.basicAck(deliveryTag,true);
            System.out.println("Consumer#solution1-----message-----success:    " + new String(message.getBody()));
            Thread.sleep(3000);
        } catch (InterruptedException e) {
            e.printStackTrace();
            channel.basicNack(deliveryTag,false,true);
            System.out.println("Consumer#solution1-----message-----failure");
        }

    }

    /**
     * 执行内部服务
     * @param message
     * @param channel
     * @throws IOException
     */
    @RabbitListener(
        bindings = @QueueBinding(
                value = @Queue(value = RabbitConfig.QUEUE_SERVICE, durable = "true"),
                exchange = @Exchange(value = RabbitConfig.EXCHANGE, type = "direct", durable = "true"),
                key = RabbitConfig.ROUTEKEY_SERVICE
        )
    )
    @RabbitHandler
    public void processService(Message message, Channel channel) throws IOException{
        long deliveryTag = message.getMessageProperties().getDeliveryTag();

        String s = new String(message.getBody());
        JSONObject jsonObject = JSON.parseObject(s);
        System.out.println();

        String iosId = nodeService.getIosId();
        if(!iosId.equals(jsonObject.getString("nodeId"))){
            System.out.println(iosId + ":  本地节点不存在外部节点需要调用的服务");
            try {
                channel.basicNack(deliveryTag,false,true);
            } catch (IOException ex) {
                ex.printStackTrace();
            }
            return;
        }

        new Thread(()->{
            // 调用所需
            Map<String,Object> context = JSONObject.parseObject(jsonObject.getJSONObject("context").toJSONString(), new TypeReference<Map<String, Object>>(){});
//            context = jsonObject.getObject("context", context.getClass());

            ServiceStatus status = null;
            Optional<SolutionInstance> optionalSolutionInstance = instanceRepository.findById(jsonObject.getLong("sessionID"));
            SolutionInstance solutionInstance = optionalSolutionInstance.get();

//            Service service = new Service();
//            service.setId(jsonObject.getLong("serviceID"));
            ServiceStatus serviceStatus = new ServiceStatus();
            serviceStatus.setServiceInfo(jsonObject.getLong("serviceID"));
            serviceStatus.setSession(solutionInstance);
            Example<ServiceStatus> query = Example.of(serviceStatus);
            Optional<ServiceStatus> optionalServiceStatus = serviceStatusRepository.findOne(query);
            status = optionalServiceStatus.get();

            String apiTemplate = jsonObject.getString("templateContext");
            //主要接口调用
            InvokeResult result = null;
            try {
                System.out.println("进入本地服务调度线程：" + Thread.currentThread());
                result = serviceInvoker.invoke(apiTemplate, context);
                //是否请求成功，此处为主接口，必须有返回结果，且调用需成功
                if (result==null || !result.isSuccess()){
                    status.setServiceStage(ServiceStatus.ServiceStage.FAIL);
                    status.setErrorMessage("接口调用失败！");
                    channel.basicNack(deliveryTag,false,true);
                    System.out.println("Consumer#solution-----message-----failure");
                    return;
                }
                status.setCurrentValue(result.getResult().toString());

                String taskID = jsonObject.getString("taskID");
                String output = jsonObject.getString("output_var");

                //parameterMap["output_var"] 存放的是服务执行完成后将结果赋给那个临时变量
                if (output != null){
                    status.setOutputVar(output);
                    solutionInstance.getTempVars().put(output, status.getCurrentValue());
                }

                status.setServiceStage(ServiceStatus.ServiceStage.FINISH);
                instanceRepository.saveAndFlush(solutionInstance);
                serviceStatusRepository.save(status);
                //结束该Flowable Task
                taskService.complete(taskID);

                channel.basicAck(deliveryTag,true);
                System.out.println("Consumer#solution-----message-----success:    " + new String(message.getBody()));

                // 结束所需，需要放在消息队列里
//                Map<String,String> parameterMap = null;
//                SolutionInstance session = null;

//                HashMap<String, Object> finishMessage = new HashMap<>();
//                finishMessage.put("sessionID", jsonObject.getLong("sessionID"));
//                finishMessage.put("serviceID", jsonObject.getLong("serviceID"));
//                finishMessage.put("taskID", jsonObject.getString("taskID"));
//                finishMessage.put("output_var", jsonObject.getString("output_var"));
//
//                System.out.println(JSON.toJSONString(finishMessage));
//                rabbitMQProducer.sendServiceInfo(JSON.toJSONString(finishMessage, SerializerFeature.WriteMapNullValue), RabbitConfig.ROUTEKEY_FINISH_SERVICE);
//            status.setServiceStage(ServiceStatus.ServiceStage.FINISH);
            }
            catch (Exception e) {
                e.printStackTrace();
                status.setServiceStage(ServiceStatus.ServiceStage.FAIL);
                status.setErrorMessage("接口调用失败，"+e.getMessage());
                try {
                    channel.basicNack(deliveryTag,false,true);
                    System.out.println("Consumer#solution-----message-----failure");
                } catch (IOException ex) {
                    ex.printStackTrace();
                }
                return;
            }

        }).start();

    }

    /**
     * 结束内部服务
     * @param message
     * @param channel
     */
    @RabbitListener(
        bindings = @QueueBinding(
                value = @Queue(value = RabbitConfig.QUEUE_FINISH_SERVICE, durable = "true"),
                exchange = @Exchange(value = RabbitConfig.EXCHANGE, type = "direct", durable = "true"),
                key = RabbitConfig.ROUTEKEY_FINISH_SERVICE
        )
    )
    @RabbitHandler
    public void finishService(Message message, Channel channel) {
        long deliveryTag = message.getMessageProperties().getDeliveryTag();
        String s = new String(message.getBody());
        JSONObject jsonObject = JSON.parseObject(s);
        System.out.println();

        new Thread(()->{

//            ServiceStatus serviceStatus = new ServiceStatus();
//            serviceStatus.setServiceInfo(jsonObject.getLong("serviceID"));
//            serviceStatus.setSession(session);
//            Example<ServiceStatus> query = Example.of(serviceStatus);
//            Optional<ServiceStatus> optionalServiceStatus = serviceStatusRepository.findOne(query);
//            ServiceStatus status = optionalServiceStatus.get();

            try {
                // 手工ack
                channel.basicAck(deliveryTag,true);
                System.out.println("Consumer#finishService-----message-----success:    " + new String(message.getBody()));
            } catch (IOException e) {
                e.printStackTrace();
                try {
                    channel.basicNack(deliveryTag,false,true);
                } catch (IOException ex) {
                    ex.printStackTrace();
                }
                System.out.println("Consumer#finishService-----message-----failure");
            }
        }).start();
    }


    /**
     * 执行外部服务
     * @param message
     * @param channel
     * @throws IOException
     */
    @RabbitListener(
            bindings = @QueueBinding(
                    value = @Queue(value = RabbitConfig.QUEUE_EXSERVICE, durable = "true"),
                    exchange = @Exchange(value = RabbitConfig.EXCHANGE, type = "direct", durable = "true"),
                    key = RabbitConfig.ROUTEKEY_EXSERVICE
            )
    )
    @RabbitHandler
    public void processExService(Message message, Channel channel){
        long deliveryTag = message.getMessageProperties().getDeliveryTag();
        String s = new String(message.getBody());
        JSONObject jsonObject = JSON.parseObject(s);
        System.out.println();

        String iosId = nodeService.getIosId();
        if(iosId.equals(jsonObject.getString("nodeId"))){
            System.out.println(iosId + ":  本地节点不存在外部节点需要调用的服务");
            try {
                channel.basicNack(deliveryTag,false,true);
            } catch (IOException ex) {
                ex.printStackTrace();
            }
            return;
        }

        new Thread(()->{
            System.out.println("进入外部请求服务调度线程：" + Thread.currentThread());
            String ndoeId = jsonObject.getString("nodeId");
            NodeInfo nodeInfo = nodeService.getNodeInfo(ndoeId);
            Map<String,Object> context = JSONObject.parseObject(jsonObject.getJSONObject("context").toJSONString(), new TypeReference<Map<String, Object>>(){});
            long serviceId = jsonObject.getLong("serviceId");
            Optional<cn.edu.hit.ices.service.entity.Service> optionalService = serviceRepository.findById(serviceId);
            cn.edu.hit.ices.service.entity.Service service = optionalService.get();
            Set<ServiceApi> apis = service.getApis();
            //找到该服务的主要接口，将来如果加入了服务接口ID，就将此处的查询替换掉
            ServiceApi api = apis.stream().filter(apii->apii.getApiType()== ServiceApiType.REQUEST)
                    .findFirst()
                    .orElse(null);
            String apiTemplate = api.getTemplateContext();
            InvokeResult result = null;
            try {
                result = serviceInvoker.invoke(apiTemplate, context);
                if(result == null || !result.isSuccess()){
                    result = new InvokeResult();
                    result.setSuccess(false);
                }
                jsonObject.put("result", result);
                exServiceComponent.remoteFinish(nodeInfo, jsonObject);

                // 手工ack
                channel.basicAck(deliveryTag,true);
                System.out.println("Consumer#exService-----message-----success:    " + new String(message.getBody()));
            }  catch (IOException e) {
                e.printStackTrace();
                System.out.println("Consumer#exService-----message-----failure");
                try {
                    channel.basicNack(deliveryTag,false,true);
                } catch (IOException ex) {
                    ex.printStackTrace();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }).start();

    }

    /**
     * 结束外部服务
     * @param message
     * @param channel
     * @throws IOException
     */
    @RabbitListener(
            bindings = @QueueBinding(
                    value = @Queue(value = RabbitConfig.QUEUE_FINISH_EXSERVICE, durable = "true"),
                    exchange = @Exchange(value = RabbitConfig.EXCHANGE, type = "direct", durable = "true"),
                    key = RabbitConfig.ROUTEKEY_FINISH_EXSERVICE
            )
    )
    @RabbitHandler
    public void finishExService(Message message, Channel channel) throws IOException{
        long deliveryTag = message.getMessageProperties().getDeliveryTag();
        String s = new String(message.getBody());
        JSONObject jsonObject = JSON.parseObject(s);
        System.out.println();

        String iosId = nodeService.getIosId();
        if(!iosId.equals(jsonObject.getString("nodeId"))){
            System.out.println(iosId + ":  本地节点不存在外部节点需要结束的服务");
            try {
                channel.basicNack(deliveryTag,false,true);
            } catch (IOException ex) {
                ex.printStackTrace();
            }
            return;
        }

        new Thread(()->{
            try {
                System.out.println("进入外部服务结束线程：" + Thread.currentThread());
                InvokeResult result = jsonObject.getObject("result", new TypeReference<InvokeResult>(){});
                ServiceStatus status = null;
                Optional<SolutionInstance> optionalSolutionInstance = instanceRepository.findById(jsonObject.getLong("sessionID"));
                SolutionInstance solutionInstance = optionalSolutionInstance.get();

                ServiceStatus serviceStatus = new ServiceStatus();
                serviceStatus.setServiceInfo(jsonObject.getLong("serviceId"));
                serviceStatus.setSession(solutionInstance);
                Example<ServiceStatus> query = Example.of(serviceStatus);
                Optional<ServiceStatus> optionalServiceStatus = serviceStatusRepository.findOne(query);
                status = optionalServiceStatus.get();

                if (!result.isSuccess()){
                    status.setServiceStage(ServiceStatus.ServiceStage.FAIL);
                    status.setErrorMessage("接口调用失败！");
                    System.out.println("Consumer#exServiceStart-----message-----failure");
                    return;
                }
                status.setCurrentValue(result.getResult().toString());

                String taskID = jsonObject.getString("taskID");
                String output = jsonObject.getString("output_var");

                //parameterMap["output_var"] 存放的是服务执行完成后将结果赋给那个临时变量
                if (output != null){
                    status.setOutputVar(output);
                    solutionInstance.getTempVars().put(output, status.getCurrentValue());
                }

                status.setServiceStage(ServiceStatus.ServiceStage.FINISH);
                instanceRepository.saveAndFlush(solutionInstance);
                serviceStatusRepository.saveAndFlush(status);

                // 手工ack
                channel.basicAck(deliveryTag,true);
                System.out.println("Consumer#exServiceFinish-----message-----success:    " + new String(message.getBody()));
                //结束该Flowable Task
                taskService.complete(taskID);
            } catch (IOException e) {
                e.printStackTrace();
                try {
                    channel.basicNack(deliveryTag,false,true);
                } catch (IOException ex) {
                    ex.printStackTrace();
                }
                System.out.println("Consumer#exServiceFinish-----message-----failure");
            }
        }).start();

    }


}
