package cn.edu.hit.ices.solution.component;

import cn.edu.hit.ices.solution.config.RabbitConfig;
import net.sf.json.JSONObject;
import org.springframework.amqp.core.Message;
import org.springframework.amqp.core.MessageProperties;
import org.springframework.amqp.rabbit.connection.CorrelationData;
import org.springframework.amqp.rabbit.core.RabbitTemplate;
import org.springframework.amqp.support.converter.Jackson2JsonMessageConverter;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import java.util.Date;

@Component
public class RabbitMQProducer{

    @Autowired
    private RabbitTemplate rabbitTemplate;


    final RabbitTemplate.ConfirmCallback confirmCallback= new RabbitTemplate.ConfirmCallback() {

        public void confirm(CorrelationData correlationData, boolean ack, String cause) {
            System.out.println("Producer------correlationData-----" + correlationData);
            System.out.println("Producer------ack-----" + ack);
            if(!ack){
                // TODO:重发消息
                System.out.println("Producer-----send------failure:    " + cause);
            }else{
                System.out.println("Producer-----send------success");
            }
        }

    };

    //发送消息方法调用: 构建Message消息
    public void sendServiceInfo(String message, String routeKey){
        //在生产环境中这里不用Message，而是使用 fastJson 等工具将对象转换为 json 格式发送
        rabbitTemplate.setConfirmCallback(confirmCallback);

        String iosID = "-100";

        //id + 时间戳 全局唯一
        CorrelationData correlationData = new CorrelationData(iosID + "#####produce message at"+new Date());
        // 直接将字符串转换为字节数组，不通过rabbimq的自动转换，可以避免字符串内中文乱码？
        rabbitTemplate.convertAndSend(RabbitConfig.EXCHANGE, routeKey, message.getBytes(), correlationData);

    }

}
