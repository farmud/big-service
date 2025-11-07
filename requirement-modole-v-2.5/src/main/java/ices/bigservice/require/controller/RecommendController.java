package ices.bigservice.require.controller;

import ices.bigservice.require.domain.Restrict;
import ices.bigservice.require.service.RecommendService;
import io.swagger.annotations.ApiImplicitParam;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Set;

@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@RequestMapping("/api")
public class RecommendController {
    @Autowired
    private RecommendService recommendService;

    @ApiOperation("根据父节点意图产生推荐")
    @ApiImplicitParam(name = "parentReq", value = "父节点意图内容", dataType = "String")
    @ApiResponse(code = 200, message = "处理成功", response = String.class, responseContainer = "Set")
    @GetMapping("/recommend-req-by-parent")
    public Set<String> recommendReqByParent(@RequestParam String parentReq) {
        return recommendService.reqRecommendByParent(parentReq);
    }

    @ApiOperation("根据输入产生推荐")
    @ApiImplicitParam(name = "input", value = "输入", dataType = "String")
    @ApiResponse(code = 200, message = "处理成功", response = String.class, responseContainer = "Set")
    @GetMapping("/recommend-req-by-input")
    public Set<String> recommendResByInput(@RequestParam String input) {
        return recommendService.reqRecommendByInput(input);
    }

    @ApiOperation("根据意图产生约束推荐")
    @ApiImplicitParam(name = "req", value = "意图", dataType = "String")
    @ApiResponse(code = 200, message = "处理成功", response = String.class, responseContainer = "Set")
    @GetMapping("/recommend-res")
    public ResponseEntity<Set<Restrict>> resRecommend(@RequestParam String req) {
        return ResponseEntity.ok(recommendService.resRecommend(req));
    }
}
