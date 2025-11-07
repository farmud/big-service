package ices.bigservice.require;

//import io.github.swagger2markup.Swagger2MarkupConfig;
//import io.github.swagger2markup.Swagger2MarkupConverter;
//import io.github.swagger2markup.builder.Swagger2MarkupConfigBuilder;
//import io.github.swagger2markup.markup.builder.MarkupLanguage;
import org.junit.Before;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.junit4.SpringRunner;

import java.net.URL;
import java.nio.file.Paths;

@RunWith(SpringRunner.class)
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.DEFINED_PORT)
public class SwaggerDocGenerator {

    // 文档生成器，运行之前需要先关闭服务
//    @Before
//    public void generateAsciiDocs() throws Exception {
//        //    输出Ascii格式
//        Swagger2MarkupConfig config = new Swagger2MarkupConfigBuilder()
//            .withMarkupLanguage(MarkupLanguage.ASCIIDOC)
//            .build();
//
//        Swagger2MarkupConverter.from(new URL("http://localhost:8080/v2/api-docs"))
//            .withConfig(config)
//            .build()
//            .toFolder(Paths.get("./docs/ascii/"));
//    }
//    @Test
//    public void generateMarkDownDocs() throws Exception {
//        //    输出Ascii格式
//        Swagger2MarkupConfig config = new Swagger2MarkupConfigBuilder()
//            .withMarkupLanguage(MarkupLanguage.MARKDOWN)
//            .build();
//
//        Swagger2MarkupConverter.from(new URL("http://localhost:8080/v2/api-docs"))
//            .withConfig(config)
//            .build()
//            .toFolder(Paths.get("./docs/markdown/"));
//    }
}