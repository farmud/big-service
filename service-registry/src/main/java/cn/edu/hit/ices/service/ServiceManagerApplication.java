package cn.edu.hit.ices.service;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cache.annotation.EnableCaching;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.web.client.RestTemplate;

@SpringBootApplication
@ComponentScan(basePackages = {"cn.edu.hit.ices"})
@EnableCaching
public class ServiceManagerApplication {

    @Bean
    public RestTemplate restTemplate() {
        return new RestTemplate();
    }

    public static void main(String[] args) {
        try {
            SpringApplication.run(ServiceManagerApplication.class, args);
    // 你的Spring AMQP代码
        } catch (Exception e) {
             e.printStackTrace(); // 打印详细的错误堆栈，以获取更多信息
            }
//        SpringApplication.run(ServiceManagerApplication.class, args);
    }

}
