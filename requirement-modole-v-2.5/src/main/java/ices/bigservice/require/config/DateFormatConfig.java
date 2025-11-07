package ices.bigservice.require.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.text.SimpleDateFormat;

/**
 * 日期解析配置
 */
@Configuration
public class DateFormatConfig {
    @Bean
    public SimpleDateFormat setDateFormat() {
        return new SimpleDateFormat("yyyy-MM-dd");
    }
}
