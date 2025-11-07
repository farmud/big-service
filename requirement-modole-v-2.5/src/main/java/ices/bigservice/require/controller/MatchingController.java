package ices.bigservice.require.controller;

import com.alibaba.fastjson.JSON;
import ices.bigservice.require.bean.request.MatchRequest;
import ices.bigservice.require.bean.response.RequireResponse;
import ices.bigservice.require.bean.response.matched.MatchedResult;
import ices.bigservice.require.domain.Require;
import ices.bigservice.require.service.MatchingService;
import io.swagger.annotations.ApiImplicitParam;
import io.swagger.annotations.ApiImplicitParams;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@RequestMapping("/api")
public class MatchingController {
    @Autowired
    private MatchingService matchingService;

    // TODO 改成get
    @ApiOperation("根据意图树id匹配需求模式")
    @ApiImplicitParam(name = "request", value = "仅需填写需求id即可", dataType = "MatchRequest")
    @ApiResponse(code = 200, message = "匹配结果", response = MatchedResult.class)
    @PostMapping("/matching")
    @ResponseBody
    public ResponseEntity<MatchedResult> matching(@RequestBody MatchRequest request) {
//        int requireId = Integer.parseInt(jsonObject.get("requireId").toString());
        return ResponseEntity.ok(matchingService.goalMatching(request.getRequireId()));
    }

    @ApiOperation("根据意图树匹配需求模式")
    @ApiImplicitParam(name = "require", value = "意图树相关信息", dataType = "RequireResponse")
    @ApiResponse(code = 200, message = "匹配结果", response = MatchedResult.class)
    @PostMapping("/itree-matching")
    @ResponseBody
    public ResponseEntity<MatchedResult> itreeMatching(@RequestBody RequireResponse require) {
        return ResponseEntity.ok(matchingService.goalMatching(new Require(require), require.getContexts()));
    }

    @ApiOperation("获取匹配结果")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "requireId", value = "需求Id", dataType = "int")
    })
    @GetMapping("/match-result")
    public ResponseEntity<MatchedResult> getMatchResult(@RequestParam("requireId") int requireId) {
        return ResponseEntity.ok(matchingService.getMatchResult(requireId));
    }

    @ApiOperation("设置匹配结果")
    @ApiImplicitParam(name = "request", value = "需求id与匹配结果", dataType = "MatchRequest")
    @PostMapping("/match-result")
    @ResponseBody
    public String setMatchResult(@RequestBody MatchRequest request) {
        matchingService.updateMatchResult(request.getRequireId(), JSON.toJSONString(request.getResult()));
        return "success";
    }
}
