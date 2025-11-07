package ices.bigservice.require.controller;

import ices.bigservice.require.bean.request.RequireRequest;
import ices.bigservice.require.bean.response.RequireResponse;
import ices.bigservice.require.domain.Goal;
import ices.bigservice.require.mapper.GoalMapper;
import ices.bigservice.require.service.RequireService;
import io.swagger.annotations.ApiImplicitParam;
import io.swagger.annotations.ApiImplicitParams;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiResponse;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.expression.spel.ast.NullLiteral;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import javax.validation.constraints.Null;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

// TODO API的名字与论文想匹配

/**
 * 需求相关api
 */
@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@RequestMapping("/api")
public class RequireController {
    public static final Logger logger = LoggerFactory.getLogger(RequireController.class);
    @Resource
    private RequireService requireService;

    @Autowired
    private SimpleDateFormat sdf;


    @Value("${ios.id}")
    private String nodeId;
    @Resource
    private GoalMapper goalMapper;
    public RequireController() {
    }

    @ApiOperation("测试接口")
    @ApiResponse(code = 200, message = "处理成功", response = String.class)
    @GetMapping("/hello")
    public String HelloWorld() {
        return "Hello World";
    }

    // 新增意图树
    @ApiOperation("新增意图树")
    @ApiImplicitParam(name = "requireForest", value = "意图树相关信息", dataType = "RequireRequest")
    @ApiResponse(code = 200, message = "增加成功，返回意图树Id或error", response = String.class)
    @PostMapping("/upload-goal-tree")
    public String requireTree(@RequestBody RequireRequest requireForest) {
        try {
            return requireService.insertGoalTree(requireForest.getData(),
                requireForest.getUser(),
                requireForest.getContexts(),
                nodeId,
                false);
        } catch (Exception e) {
            e.printStackTrace();
            logger.error("insert iTree error");
            return "error";
        }
    }


    @ApiOperation("临时存储意图树")
    @ApiImplicitParam(name = "requireForest", value = "意图树本体", dataType = "RequireRequest")
    @ApiResponse(code = 200, message = "成功返回Id", response = String.class)
    @PostMapping("/temp-save-itree")
    public String tempSaveITree(@RequestBody RequireRequest require, @RequestParam int requireId) {
        try {
            if (requireId == -1) {
                return requireService.insertGoalTree(require.getData(),
                    require.getUser(),
                    require.getContexts(),
                    nodeId,
                    true);
            } else {
                return requireService.updateRequireWithoutState(require.getData(),
                    require.getContexts(),
                    requireId,
                    nodeId);
            }
        } catch (Exception e) {
            e.printStackTrace();
            logger.error("insert iTree error");
            return "error";
        }
    }

    //    TODO 更改API名字为/user-requirements
    // 获取用户所有意图树的api
    @ApiOperation("获取某用户的所有意图树")
    @ApiImplicitParam(name = "userId", value = "用户名", dataType = "String")
    @ApiResponse(code = 200, message = "查找成功", response = RequireResponse.class, responseContainer = "List")
    @GetMapping("/get-all-requests")
    public ResponseEntity<List<RequireResponse>> getUserRequest(@RequestParam String userId) {
        return ResponseEntity.ok(requireService.getUserRequires(userId));
    }

    // 获取start-end时间段内的所有用户的意图树
    @ApiOperation("获取某个时间段内的所有用户的所有意图树")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "start", value = "开始时间(yyyy-MM-dd)", dataType = "String"),
        @ApiImplicitParam(name = "end", value = "截止时间(yyyy-MM-dd)", dataType = "String")
    })
    @ApiResponse(code = 200, message = "查找成功", response = RequireResponse.class, responseContainer = "List")
    @GetMapping(value = "/all-requests", params = {"start", "end"})
    public ResponseEntity<List<RequireResponse>> getAllRequirement(@RequestParam String start,
                                                                   @RequestParam String end) throws ParseException {
        Date startDate = sdf.parse(start);
        Date endDate = sdf.parse(end);
        return ResponseEntity.ok(requireService.getAllRequires(startDate, endDate));
    }

    @ApiOperation("获取该节点所有意图树")
    @ApiResponse(code = 200, message = "查找成功", response = RequireResponse.class, responseContainer = "List")
    @GetMapping("/all-requests")
    public ResponseEntity<List<RequireResponse>> getAllRequirement() throws ParseException {
        Date startDate = sdf.parse("2000-01-01");
        Date endDate = sdf.parse("2099-12-12");
        return ResponseEntity.ok(requireService.getAllRequires(startDate, endDate));
    }

    @ApiOperation("存储所有意图树（用于向中心节点备份意图树）")
    @ApiImplicitParam(name = "requires", value = "意图树", dataType = "RequireResponse", allowMultiple = true)
    @ApiResponse(code = 200, message = "成功")
    @PostMapping("/back-up-requires")
    public void updateRequires(@RequestBody List<RequireResponse> requires) {
        requireService.backUpRequires(requires);
    }

    // 获取id获取意图树
    @ApiOperation("根据id获取意图树")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "id", value = "需求id", dataType = "int")
    })
    @ApiResponse(code = 200, message = "查找成功", response = RequireResponse.class)
    @GetMapping("/get-require")
    public ResponseEntity<RequireResponse> getRequire(@RequestParam int id) {
        return ResponseEntity.ok(requireService.getRequire(id, nodeId));
    }


    // 修改意图树状态
    @ApiOperation("修改意图树状态")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "requireId", value = "意图树Id", dataType = "int"),
        @ApiImplicitParam(name = "url", value = "服务方案url", dataType = "String")
    })
    @ApiResponse(code = 200, message = "成功", response = String.class)
    @PostMapping(value = "/modify-state", params = {"requireId", "url"})
    @ResponseBody
    public String modifyRequireState(@RequestParam("requireId") int requireId, @RequestParam("url") String url) {
        requireService.modifyRequireState(requireId, url, nodeId);
        return "success";
    }

    // 修改意图树状态
    @ApiOperation("修改意图树状态")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "requireId", value = "意图树Id", dataType = "int"),
        @ApiImplicitParam(name = "url", value = "服务方案url", dataType = "String")
    })
    @ApiResponse(code = 200, message = "成功", response = String.class)
    @PostMapping(value = "/modify-state", params = {"requireId", "url", "nodeId"})
    @ResponseBody
    public String modifyRequireState(@RequestParam("requireId") int requireId,
                                     @RequestParam("url") String url,
                                     @RequestParam("nodeId") String nodeId) {
        requireService.modifyRequireState(requireId, url, nodeId);
        return "success";
    }

    // 删除意图树
    @ApiOperation("删除意图树")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "requireId", value = "意图树Id", dataType = "int")
    })
    @ApiResponse(code = 200, message = "删除成功", response = String.class)
    @GetMapping(value = "/delete-require", params = {"requireId"})
    public String deleteRequire(@RequestParam("requireId") int requireId) {
        return requireService.deleteRequire(requireId, nodeId);
    }

    @ApiOperation("删除意图树")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "requireId", value = "意图树Id", dataType = "int"),
        @ApiImplicitParam(name = "nodeId", value = "节点Id", dataType = "String")
    })
    @ApiResponse(code = 200, message = "删除成功", response = String.class)
    @GetMapping(value = "/delete-require", params = {"requireId", "nodeId"})
    public String deleteRequire(@RequestParam("requireId") int requireId, @RequestParam("nodeId") String nodeId) {
        return requireService.deleteRequire(requireId, nodeId);
    }

    @ApiOperation("修改意图树")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "requireId", value = "意图树Id", dataType = "int"),
        @ApiImplicitParam(name = "require", value = "意图树数据", dataType = "RequireRequest")
    })
    @ApiResponse(code = 200, message = "修改成功，返回success或error", response = String.class)
    @PostMapping(value = "/modify-require", params = {"requireId"})
    public String modifyRequire(@RequestBody RequireRequest require, @RequestParam int requireId) {
        return requireService.updateRequire(require.getData(), require.getContexts(), requireId, nodeId);
    }

    @ApiOperation("修改意图树")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "requireId", value = "意图树Id", dataType = "int"),
        @ApiImplicitParam(name = "nodeId", value = "节点Id", dataType = "String"),
        @ApiImplicitParam(name = "require", value = "意图树数据", dataType = "RequireRequest")
    })
    @ApiResponse(code = 200, message = "修改成功，返回success或error", response = String.class)
    @PostMapping(value = "/modify-require", params = {"requireId", "nodeId"})
    public String modifyRequire(@RequestBody RequireRequest require,
                                @RequestParam int requireId,
                                @RequestParam String nodeId) {
        return requireService.updateRequire(require.getData(), require.getContexts(), requireId, nodeId);
    }

    @ApiOperation("根据意图树id获得所有goal")
    @ApiImplicitParams({
            @ApiImplicitParam(name = "requireId", value = "意图树Id", dataType = "int"),
    })
    @ApiResponse(code = 200, message = "成功", response = String.class)
    @GetMapping(value = "/goals-require", params = {"requireId"})
    public List<Goal> getGoalsByRequireIdRpId(@RequestParam int requireId ){

        return  goalMapper.getGoalsByRequireId(requireId);
    }

}
