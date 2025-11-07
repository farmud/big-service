package ices.bigservice.require.controller;


import ices.bigservice.require.domain.Goal;
import ices.bigservice.require.domain.Require;
import ices.bigservice.require.domain.Restrict;
import ices.bigservice.require.service.RewriteService;
import io.swagger.annotations.ApiImplicitParam;
import io.swagger.annotations.ApiImplicitParams;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@RequestMapping("/api")
public class RewriteController {
    @Autowired
    private RewriteService rewriteService;

    @ApiOperation("需求重写")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "require", value = "意图树", dataType = "Require"),
    })
    @ApiResponse(code = 200, message = "重写结果", response = Require.class, responseContainer = "List")
    @PostMapping("/rewrite")
    @ResponseBody
    public ResponseEntity<List<Require>> rewrite(@RequestBody Require require) {
        return ResponseEntity.ok(rewriteService.rewrite(require));
    }

    @ApiOperation("需求重写-意图（根据约束补全意图）")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "restricts", value = "约束", dataType = "Restrict", allowMultiple = true),
    })
    @ApiResponse(code = 200, message = "重写结果", response = String.class)
    @PostMapping("/rewrite-content")
    @ResponseBody
    public ResponseEntity<String> rewriteContent(@RequestBody List<Restrict> restricts) {
        return ResponseEntity.ok(rewriteService.intentionRewrite(restricts));
    }
}
