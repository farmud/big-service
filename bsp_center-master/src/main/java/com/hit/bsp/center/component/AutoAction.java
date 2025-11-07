package com.hit.bsp.center.component;

import com.hit.bsp.center.service.NodeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.core.annotation.Order;
import org.springframework.stereotype.Component;

@Component
@Order(value = 1)
public class AutoAction implements ApplicationRunner {

    @Autowired
    NodeService nodeService;

    @Override
    public void run(ApplicationArguments args) throws Exception {
        nodeService.autoRegistry();
    }
}
