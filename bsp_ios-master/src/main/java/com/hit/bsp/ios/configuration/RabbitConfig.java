//package com.hit.bsp.ios.configuration;
//
//import org.springframework.amqp.core.DirectExchange;
//import org.springframework.amqp.core.Exchange;
//import org.springframework.amqp.core.Queue;
//import org.springframework.beans.factory.annotation.Value;
//import org.springframework.context.annotation.Bean;
//import org.springframework.context.annotation.Configuration;
//
//
//@Configuration
//public class RabbitConfig {
//
//    public static final String EXCHANGE = "wait";
//
//    public static final String QUEUE_SOLUTION = "solutionQueue";
//
//    public static final String QUEUE_EXSERVICE = "exServiceQueue";
//
//    public static final String ROUTEKEY_SOLUTION = "solution";
//
//    public static final String ROUTEKEY_EXSERVICE = "exService";
//
//
//    @Bean
//    public Exchange waitExchange(){
//        return new DirectExchange(RabbitConfig.EXCHANGE,true,false);
//    }
//
//    @Bean
//    public Queue solutionQueue(){
//        return new Queue(RabbitConfig.QUEUE_SOLUTION,true);
//    }
//
//    @Bean
//    public Queue exServiceQueue(){
//        return new Queue(RabbitConfig.QUEUE_EXSERVICE,true);
//    }
//
//}