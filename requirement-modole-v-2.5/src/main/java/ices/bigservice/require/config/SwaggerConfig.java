package ices.bigservice.require.config;


import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import springfox.documentation.builders.ApiInfoBuilder;
import springfox.documentation.builders.PathSelectors;
import springfox.documentation.builders.RequestHandlerSelectors;
import springfox.documentation.service.ApiInfo;
import springfox.documentation.service.Contact;
import springfox.documentation.spi.DocumentationType;
import springfox.documentation.spring.web.plugins.Docket;
import springfox.documentation.swagger2.annotations.EnableSwagger2;

/**
 * swagger配置
 */
@Configuration
@EnableSwagger2
public class SwaggerConfig {
    @Bean
    public Docket createRestApi() {
        // 构建文档
        Docket docket = new Docket(DocumentationType.SWAGGER_2);
        // 文档信息
        return docket.apiInfo(apiInfo())
            // 查询
            .select()
            // 注解包的路径
            .apis(RequestHandlerSelectors.basePackage("ices.bigservice.require.controller"))
            // 任何路径
//            .paths(PathSelectors.any())
            .build();

    }

    /* *
     * @Author lsc
     * <p> 文档信息</p>
     * @Param []
     * @Return springfox.documentation.service.ApiInfo
     */
    private ApiInfo apiInfo() {
        // 文档对象构建器
        ApiInfoBuilder apiInfoBuilder = new ApiInfoBuilder();
        // 文档标题

        return apiInfoBuilder.title("大服务平台需求模块API文档")
            // 描述信息
            .description("基于意图树的需求、需求模式操作")
            // 版本号
            .version("v2")
            // 联系人
            .contact(new Contact("李楠", "http://10.11.1.104:12345/linan", "li_nann@outlook.com"))
            .build();

    }
}
