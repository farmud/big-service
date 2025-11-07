package ices.bigservice.require.controller;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import ices.bigservice.require.bean.request.RequirePattern;
import ices.bigservice.require.dao.RequireDao;
import ices.bigservice.require.domain.RequirePatternInfo;
import ices.bigservice.require.service.RequirePatternService;
import io.swagger.annotations.ApiImplicitParam;
import io.swagger.annotations.ApiImplicitParams;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiResponse;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@RequestMapping("/api")
public class RequirePatternController {
    public static final Logger logger = LoggerFactory.getLogger(RequirePatternController.class);
    @Autowired
    private RequirePatternService requirePatternService;

    @Autowired
    private SimpleDateFormat sdf;

    @ApiOperation("根据hash查找是否有相同的rp")
    @ApiImplicitParam(name = "md5", value = "模式hash", dataType = "String")
    @ApiResponse(code = 200, message = "返回rpId，没有相同则为-1", response = Integer.class)
    @GetMapping("/search-same-rp")
    public int searchSameRP(@RequestParam String md5) {
        return requirePatternService.searchSameRP(md5);
    }

    @ApiOperation("更新RP相关信息")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "rpId", value = "模式Id", dataType = "int"),
        @ApiImplicitParam(name = "support", value = "模式支持度", dataType = "int"),
        @ApiImplicitParam(name = "fresh", value = "模式新鲜度(yyyy-MM-dd)", dataType = "String")
    })
    @ApiResponse(code = 200, message = "", response = String.class)
    @PostMapping("/update-rp-info")
    public String updateRPInfo(@RequestBody JSONObject jsonObject) {
        int rpId = Integer.parseInt(jsonObject.get("rpId").toString());
        int support = Integer.parseInt(jsonObject.get("support").toString());
        RequirePatternInfo info = new RequirePatternInfo();
        info.setRpId(rpId);
        info.setSupport(support);
        try {
            String fresh = jsonObject.get("fresh").toString();
            Date freshDate = sdf.parse(fresh);
            info.setFresh(freshDate);
        } catch (ParseException e) {
            Date fresh = (Date) JSON.parse(jsonObject.get("fresh").toString());
            info.setFresh(fresh);
        }
        return requirePatternService.updateRPInfo(info);
    }

    @ApiOperation("新增模式")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "requirePattern", value = "需求模式", dataType = "RequirePattern"),
    })
    @ApiResponse(code = 200, message = "", response = String.class)
    @PostMapping("/upload-require-pattern")
    public Integer uploadRequirePattern(@RequestBody RequirePattern requirePattern) {
        try {
            return requirePatternService.insertRP(requirePattern);
        } catch (Exception e) {
            e.printStackTrace();
            logger.error("insert rp error");
            return 0;
        }
    }

    @ApiOperation("获取所有模式")
    @ApiResponse(code = 200, message = "", response = RequirePattern.class, responseContainer = "List")
    @GetMapping("/get-all-rps")
    public ResponseEntity<List<RequirePattern>> getAllRp() {
        return ResponseEntity.ok(requirePatternService.getAllRps());
    }

    @ApiOperation("修改模式")
    @ApiImplicitParams({
        @ApiImplicitParam(name = "requirePattern", value = "需求模式", dataType = "RequirePattern"),
        @ApiImplicitParam(name = "rpId", value = "需求Id", dataType = "int")
    })
    @ApiResponse(code = 200, message = "", response = String.class)
    @PostMapping("/modify-rp")
    public String modifyRp(@RequestBody RequirePattern requirePattern, @RequestParam int rpId) {
        try {
            requirePatternService.updateRp(requirePattern, rpId);
            return "success";
        } catch (Exception e) {
            e.printStackTrace();
            logger.error("modify rp error");
            return "error";
        }
    }
}
