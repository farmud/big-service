package com.hit.bsp.center.component;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.hit.bsp.center.configuration.RabbitConfig;
import com.hit.bsp.dao.NodeInfo;
import com.hit.bsp.center.service.EXServiceReturn;
import com.hit.bsp.center.service.NodeService;
import com.rabbitmq.client.Channel;
import org.springframework.amqp.core.Message;

import org.springframework.amqp.rabbit.annotation.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;

import java.io.IOException;

@Component
public class RabbitMQConsumer {

    @Autowired
    NodeService nodeService;

    @Autowired
    EXServiceReturn exServiceReturn;

    @Autowired
    RestTemplate restTemplate;

    @Value("${module.require.addr}")
    private String requireModuleAddr;

    @RabbitListener(
            bindings = @QueueBinding(
                    value = @Queue(value = RabbitConfig.QUEUE_MATCH, durable = "true"),
                    exchange = @Exchange(value = RabbitConfig.EXCHANGE, type = "direct", durable = "true"),
                    key = RabbitConfig.ROUTEKEY_MATCH
            )
    )
    @RabbitHandler
    public void processRequire(Message message, Channel channel) throws IOException {
        long deliveryTag = message.getMessageProperties().getDeliveryTag();
        String s = new String(message.getBody());
        JSONObject jsonObject = JSON.parseObject(s);

        System.out.println(jsonObject.getJSONObject("goalTree").toJSONString());

        //TODO: 使用中心节点匹配api，获取匹配结果返回
        ResponseEntity<JSONObject> responseEntity = restTemplate.postForEntity(requireModuleAddr + "/api/itree-matching", jsonObject.getJSONObject("goalTree"), JSONObject.class);
        String nodeId = jsonObject.getString("nodeId");
        NodeInfo nodeInfo = nodeService.getNodeData(nodeId);
//        NodeInfo nodeInfo = new NodeInfo();
//        nodeInfo.setIp("127.0.0.1:9009");
        System.out.println(responseEntity.getBody().toJSONString());
        jsonObject.put("result", responseEntity.getBody());
        exServiceReturn.returnResult(nodeInfo, jsonObject);

        try {
            // 手工ack
            channel.basicAck(deliveryTag,true);
            System.out.println("Consumer#centerRequireMatch-----message-----success:    " + new String(message.getBody()));
        } catch (IOException e) {
            e.printStackTrace();
            channel.basicNack(deliveryTag,false,true);
            System.out.println("Consumer#centerRequireMatch-----message-----failure");
        }

    }

}
