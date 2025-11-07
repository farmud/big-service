package com.hit.bsp.center.configuration;

import org.springframework.amqp.core.DirectExchange;
import org.springframework.amqp.core.Exchange;
import org.springframework.amqp.core.Queue;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;


@Configuration
public class RabbitConfig {

    public static final String EXCHANGE = "require";

    public static final String QUEUE_MATCH= "matchQueue";

    public static final String ROUTEKEY_MATCH = "match";

    @Bean
    public Exchange waitExchange(){
        return new DirectExchange(RabbitConfig.EXCHANGE,true,false);
    }

    @Bean
    public Queue matchQueue(){
        return new Queue(RabbitConfig.QUEUE_MATCH,true);
    }

}