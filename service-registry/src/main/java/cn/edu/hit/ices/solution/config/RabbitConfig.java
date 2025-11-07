package cn.edu.hit.ices.solution.config;

import org.springframework.amqp.core.DirectExchange;
import org.springframework.amqp.core.Exchange;
import org.springframework.amqp.core.Queue;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;


@Configuration
public class RabbitConfig {

    public static final String EXCHANGE = "excute";

    public static final String QUEUE_SOLUTION = "solutionQueue";

    public static final String QUEUE_EXSERVICE = "exServiceQueue";

    public static final String QUEUE_SERVICE = "serviceQueue";

    public static final String QUEUE_FINISH_EXSERVICE = "exServiceFinishQueue";

    public static final String QUEUE_FINISH_SERVICE = "serviceFinishQueue";

    public static final String ROUTEKEY_SOLUTION = "solution";

    public static final String ROUTEKEY_EXSERVICE = "exService";

    public static final String ROUTEKEY_SERVICE = "service";

    public static final String ROUTEKEY_FINISH_EXSERVICE = "exServiceFinish";

    public static final String ROUTEKEY_FINISH_SERVICE = "serviceFinish";


    @Bean
    public Exchange waitExchange(){
        return new DirectExchange(RabbitConfig.EXCHANGE,true,false);
    }

    @Bean
    public Queue solutionQueue(){
        return new Queue(RabbitConfig.QUEUE_SOLUTION,true);
    }

    @Bean
    public Queue exServiceQueue(){
        return new Queue(RabbitConfig.QUEUE_EXSERVICE,true);
    }

    @Bean
    public Queue serviceQueue(){
        return new Queue(RabbitConfig.QUEUE_SERVICE,true);
    }

    @Bean
    public Queue exServiceFinishQueue(){
        return new Queue(RabbitConfig.QUEUE_FINISH_EXSERVICE,true);
    }

    @Bean
    public Queue serviceFinishQueue(){
        return new Queue(RabbitConfig.QUEUE_FINISH_SERVICE,true);
    }

}