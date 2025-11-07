package ices.bigservice.require.controller;


import ices.bigservice.require.domain.RecordBasic;
import ices.bigservice.require.domain.RecordHealth;
import ices.bigservice.require.domain.RequirePatternRecordHealth;
import ices.bigservice.require.service.RecordService;
import io.swagger.annotations.ApiImplicitParam;
import io.swagger.annotations.ApiImplicitParams;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiResponse;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.text.SimpleDateFormat;

/**
 * 档案相关api
 *
 * @author gym
 * @version 1.0
 * @date 2024/5/5 0:30
 */

@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@RequestMapping("/api")
public class RecordController {
    public static final Logger logger = LoggerFactory.getLogger(RecordController.class);
    @Resource
    private RecordService recordService;

    @Resource
    private SimpleDateFormat sdf;

    /**
     * 新增或更新基础档案
     *
     * @param recordBasic
     */
    @PostMapping("/upload-record-basic")
    public void uploadRecordBasic(@RequestBody RecordBasic recordBasic) {
        recordService.insert(recordBasic);
    }

    /**
     * 新增或更新健康档案
     *
     * @param recordHealth
     */
    @PostMapping("/upload-record-health")
    public void uploadRecordHealth(@RequestBody RecordHealth recordHealth) {
        recordService.insert(recordHealth);
    }

    @ApiOperation("根据用户id获取基础档案")
    @ApiImplicitParams({@ApiImplicitParam(name = "userId", value = "用户id", dataType = "String")})
    @ApiResponse(code = 200, message = "查找成功", response = RecordBasic.class)
    @GetMapping("/get-record-basic")
    public ResponseEntity<RecordBasic> getRequireBasic(@RequestParam String userId) {
        RecordBasic basic = recordService.getRecordBasic(userId);
        if (basic == null) {
            return ResponseEntity.noContent().build();
        }
        return ResponseEntity.ok(recordService.getRecordBasic(userId));
    }

    @ApiOperation("根据用户id获取健康档案")
    @ApiImplicitParams({@ApiImplicitParam(name = "userId", value = "用户id", dataType = "String")})
    @ApiResponse(code = 200, message = "查找成功", response = RecordHealth.class)
    @GetMapping("/get-record-health")
    public ResponseEntity<RecordHealth> getRequireHealth(@RequestParam String userId) {
        RecordHealth rh = recordService.getRecordHealth(userId);
        if (rh == null) {
            return ResponseEntity.noContent().build();
        }
        return ResponseEntity.ok(rh);
    }

    /**
     * 新增或更新需求模式关联的健康信息
     *
     * @param rprh
     */
    @PostMapping("/upload-rp-rh")
    public void uploadRPRH(@RequestBody RequirePatternRecordHealth rprh) {
        recordService.insert(rprh);
    }

    @GetMapping("/get-rp-rh")
    public ResponseEntity<RequirePatternRecordHealth> getRequireHealth(@RequestParam int rpId) {
        RequirePatternRecordHealth rh = recordService.getRequirePatternRecordHealth(rpId);
        if (rh == null) {
            return ResponseEntity.noContent().build();
        }
        return ResponseEntity.ok(rh);
    }


}
