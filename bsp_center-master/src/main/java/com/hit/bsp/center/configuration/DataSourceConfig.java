package com.hit.bsp.center.configuration;


import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.boot.jdbc.DataSourceBuilder;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Primary;
import org.springframework.jdbc.core.JdbcTemplate;

import javax.sql.DataSource;

@Configuration
public class DataSourceConfig {

    @Bean(name = "primaryDataSource")
    @Primary
    @ConfigurationProperties(prefix="spring.datasource.primary")
    public DataSource primaryDataSource() {
        return DataSourceBuilder.create().build();
    }

    @Bean(name = "nodeDataSource")
    @ConfigurationProperties(prefix="spring.datasource.node")
    public DataSource nodeDataSource() {
        return DataSourceBuilder.create().build();
    }

    @Bean()
    public JdbcTemplate testJdbcTemplate (@Qualifier("primaryDataSource")  DataSource primaryDataSource) {
        return new JdbcTemplate(primaryDataSource);
    }
}
