package ices.bigservice.require.controller;

import ices.bigservice.require.bean.request.RequirePattern;
import ices.bigservice.require.bean.response.RequireResponse;
import ices.bigservice.require.service.SearchService;
import io.swagger.annotations.ApiImplicitParam;
import io.swagger.annotations.ApiImplicitParams;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiResponse;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@RequestMapping("/api")
// TODO 修改search-goal 为search-user-goal
public class SearchController {
    @Resource
    private SearchService searchService;

    @ApiOperation("搜索某用户的所有意图树")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "detail", value = "搜索内容", dataType = "String"),
        @ApiImplicitParam(name = "userId", value = "用户名", dataType = "String"),
        @ApiImplicitParam(name = "option", value = "选项：1-未生成方案；2-已经生成方案", dataType = "String"),
    })
    @ApiResponse(code = 200, message = "搜索结果", response = RequireResponse.class, responseContainer = "List")
    @GetMapping(value="search-goal", params = {"detail", "userId", "option"})
    public ResponseEntity<List<RequireResponse>> searchUserRequire(@RequestParam String detail,
                                                                   @RequestParam String userId,
                                                                   @RequestParam String option
    ) {
        return ResponseEntity.ok(searchService.searchUserGoals(detail, userId, option));
    }


    @ApiOperation("搜索ios节点的所有意图树")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "detail", value = "搜索内容", dataType = "String"),
        @ApiImplicitParam(name = "state", value = "状态", dataType = "int"),
    })
    @ApiResponse(code = 200, message = "搜索结果", response = RequireResponse.class, responseContainer = "List")
    @GetMapping(value="search-goal", params = {"detail", "state"})
    public ResponseEntity<List<RequireResponse>> searchNodeRequire(@RequestParam String detail,
                                                                   @RequestParam int state) {
        return ResponseEntity.ok(searchService.searchNodeGoal(detail, state));
    }
    @ApiOperation("在某个时间段内搜索所有用户的意图树")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "detail", value = "搜索内容", dataType = "String"),
        @ApiImplicitParam(name = "start", value = "开始时间(yyyy-MM-dd)", dataType = "String"),
        @ApiImplicitParam(name = "end", value = "截止时间(yyyy-MM-dd)", dataType = "String")
    })
    @ApiResponse(code = 200, message = "搜索成功", response = RequireResponse.class, responseContainer = "List")
    @GetMapping("search-goal-all")
    public ResponseEntity<List<RequireResponse>> searchRequire(@RequestParam String detail,
                                                               @RequestParam String start,
                                                               @RequestParam String end) throws ParseException {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Date startDate = sdf.parse(start);
        Date endDate = sdf.parse(end);
        return ResponseEntity.ok(searchService.searchAllRequires(detail, startDate, endDate));
    }

    @ApiOperation("搜索模式")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "detail", value = "搜索内容", dataType = "String")
    })
    @ApiResponse(code = 200, message = "搜索成功", response = RequirePattern.class, responseContainer = "List")
    @GetMapping("search-rp")
    public ResponseEntity<List<RequirePattern>> searchRp(@RequestParam String detail) {
        return ResponseEntity.ok(searchService.searchRP(detail));
    }

    // TODO 这里不能只用id去区分意图树了
    @ApiOperation("获取一组意图树的新鲜度（时间戳中位数）")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "requireIds", value = "意图树列表", dataType = "int", allowMultiple = true)
    })
    @ApiResponse(code = 200, message = "", response = Date.class)
    @PostMapping("get-fresh")
    public ResponseEntity<Date> getFresh(@RequestBody List<Integer> requireIds) {
        return ResponseEntity.ok(searchService.getFresh(requireIds));
    }
}
