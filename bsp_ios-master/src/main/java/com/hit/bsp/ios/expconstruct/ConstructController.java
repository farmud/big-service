package com.hit.bsp.ios.expconstruct;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
//import org.apache.zookeeper.server.quorum.ObserverRequestProcessor;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.*;

import java.util.concurrent.*;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

@RestController
@CrossOrigin(origins = "*", allowedHeaders = "*", methods = {RequestMethod.GET, RequestMethod.POST})
public class ConstructController {

    @Value("${ios.id}")
    public String iosId;

    @Value("${filepath}")
    public String filePath;

    @Qualifier(value = "firstJdbcTemplate")
    @Autowired
    JdbcTemplate firstJdbcTemplate;

    @Qualifier(value = "secondJdbcTemplate")
    @Autowired
    JdbcTemplate secondJdbcTemplate;

    @Value("${module.sp_algorithm.addr}")
    String spAlgorithmAddr;

    @Value("${module.require.addr}")
    String rpAddr;

    @Autowired
    RestTemplate restTemplate;

    public static final Logger logger = LoggerFactory.getLogger(ConstructController.class);
    static int threadNumPerPool = 10;


    static List<Integer> success = new CopyOnWriteArrayList<>();
    static List<Integer> fail = new CopyOnWriteArrayList<>();
    static ExecutorService executorPrepare = Executors.newFixedThreadPool(10);
    /**
     * 准备数据时的匹配逻辑
     */
    @ResponseBody
    @RequestMapping(value = "/exp/prepare", method = RequestMethod.GET)
    public String prepareExpData(){
        String sql = "select * from user_require where service_scheme_url is null";
        List<Map<String, Object>> rets = firstJdbcTemplate.queryForList(sql);

        System.out.println(rets.size());
        for(Map<String, Object> tmp : rets){
            System.out.println(tmp);
            Integer requireId = (Integer) tmp.get("require_id");
            System.out.println(requireId);

            executorPrepare.submit(new Runnable() {
                @Override
                public void run() {
                    ResponseEntity<JSONObject> goalTree = restTemplate.getForEntity(rpAddr + "/api/get-require?id={id}", JSONObject.class, requireId);
//                    System.out.println(goalTree.getBody());
                    ResponseEntity<JSONObject> ret = restTemplate.postForEntity(spAlgorithmAddr + "/api/prepareSemi", goalTree.getBody(), JSONObject.class);
                    JSONObject solution = ret.getBody();
                    if(solution.toJSONString().contains("没有合适")){
                        System.out.println(Thread.currentThread() + "----" + requireId + "Fail");
                        firstJdbcTemplate.update("update user_require set service_scheme_url = '2' where require_id = (?)", requireId);
                        fail.add(requireId);
                    }else{
                        System.out.println(Thread.currentThread() + "----" + requireId + "Success");
                        firstJdbcTemplate.update("update user_require set service_scheme_url = '1' where require_id = (?)", requireId);
                        success.add(requireId);
                    }
                }
            });
        }

        return "success";
    }

    @ResponseBody
    @RequestMapping(value = "/exp/prepare/finish", method = RequestMethod.GET)
    public String prepareFinish(){
        String sql = "select * from user_require where service_scheme_url = '1'";
        List<Map<String, Object>> rets = firstJdbcTemplate.queryForList(sql);
        System.out.println("成功数量:    " + rets.size());
        System.out.print("success:    ");
        System.out.print(success.size());
//        for(int i = 0; i < success.size(); i++){
//            System.out.print(success.get(i));
//            System.out.print(",");
//        }
        System.out.print("----");
        System.out.print("fail:    ");
        System.out.println(fail.size());
//        for(int i = 0; i < fail.size(); i++){
//            System.out.print(fail.get(i));
//            System.out.print(",");
//        }
        String ret = "成功数量:    " + rets.size() + "----" + "success:    " + success.size() + "----" + "fail:    " + fail.size();
        return ret;
    }

    /**
     * 获取服务方案，转存为文件
     */
    @ResponseBody
    @RequestMapping(value = "/save/solution", method = RequestMethod.GET)
    public String saveSolutionAsFile(@RequestParam("type") String type){
        String filePathAndName = filePath + "solution_" + type + ".txt";

        try {
            Path path = Paths.get(filePathAndName);
            BufferedWriter writer = Files.newBufferedWriter(path, StandardCharsets.UTF_8);

            writer.write("[");
            writer.newLine();
            writer.flush();
            String sql = "select * from solution where srpspname = (?)";
            List<Map<String, Object>> rets = secondJdbcTemplate.queryForList(sql, type);
            int flag = 0;
            for(Map<String, Object> ret : rets){
                LinkedHashMap<String, Object> tmpLinkedHashMap = new LinkedHashMap<>();
                tmpLinkedHashMap.put("savepath", " ");

                String srpsp = (String) ret.get("srpsp");
                LinkedHashMap<String, Object> srpspLinkdeHashMap = JSON.parseObject(srpsp, LinkedHashMap.class);
                srpspLinkdeHashMap.put("cons", JSONObject.parseArray((String) ret.get("cons")));
                srpspLinkdeHashMap.put("score", JSONObject.parseArray((String) ret.get("score")));
                List<LinkedHashMap<String, Object>> tmpList = new ArrayList<>();
                tmpList.add(srpspLinkdeHashMap);
                tmpLinkedHashMap.put("answer", tmpList);
                tmpLinkedHashMap.put("url", " ");
                tmpLinkedHashMap.put("error_num", 0);
                tmpLinkedHashMap.put("requireId", Integer.valueOf((String) ret.get("sid")));

                JSONObject retJSONObject = new JSONObject();
                retJSONObject.put("ret", tmpLinkedHashMap);
                writer.write(retJSONObject.getJSONObject("ret").toJSONString());

                flag++;
                if(flag < rets.size()){
                    writer.write(",");
                }
                writer.newLine();
                writer.flush();
            }
            writer.write("]");
            writer.newLine();
            writer.flush();
            writer.close();

        } catch (IOException e) {
            e.printStackTrace();
        }

        return "success";
    }


    static List<Integer> successRequire = new CopyOnWriteArrayList<>();
    static List<Integer> failRequire = new CopyOnWriteArrayList<>();
    static ExecutorService executorSaveRequireRet = Executors.newFixedThreadPool(10);
    /**
     * 获取需求模式匹配结果，转存为文件
     */
    @ResponseBody
    @RequestMapping(value = "/save/require/ret", method = RequestMethod.GET)
    public String saveRequireRetAsFile(@RequestParam("type") String type){

        String sql = "select * from user_require where service_scheme_url = '1'";
        List<Map<String, Object>> rets = firstJdbcTemplate.queryForList(sql);

        for(Map<String, Object> ret : rets){
            System.out.println(ret.get("require_id"));
            executorSaveRequireRet.submit(new Runnable() {
                @Override
                public void run() {
                    Map<String, Object> params = new HashMap<>();
                    params.put("requireId", ret.get("require_id"));
                    ResponseEntity<JSONObject> resultEntity = restTemplate.postForEntity(rpAddr + "/api/matching", params, JSONObject.class);
                    JSONObject result = resultEntity.getBody();
                    String filePathAndName = filePath + "require_" + ret.get("require_id")  + ".txt";
                    Path path = Paths.get(filePathAndName);
                    try {
                        BufferedWriter writer = Files.newBufferedWriter(path, StandardCharsets.UTF_8);
                        writer.write(result.toJSONString());
                        writer.newLine();
                        writer.flush();
                        writer.close();
                        if(result.getJSONArray("success").size() == 0){
                            failRequire.add((Integer) ret.get("require_id"));
                        }else{
                            successRequire.add((Integer) ret.get("require_id"));
                        }
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                }
            });
        }

        return "success";
    }

    @ResponseBody
    @RequestMapping(value = "/save/require/ret/finish", method = RequestMethod.GET)
    public String saveRequireRetAsFileFinish(){
        String sql = "select * from user_require where service_scheme_url = '1'";
        List<Map<String, Object>> rets = firstJdbcTemplate.queryForList(sql);
        String ret = "Finish：    " + String.valueOf(rets.size() == successRequire.size() + failRequire.size()) + "----" + "success:    " + successRequire.size() + "----" + "fail:    " + failRequire.size();
        return ret;
    }


    static ExecutorService executorExp = Executors.newFixedThreadPool(threadNumPerPool);

    @Value("${center.module.require.addr}")
    public String centerRpAddr;
    /**
     * 实验中匹配逻辑
     */
    @ResponseBody
    @RequestMapping(value = "/exp/start", method = RequestMethod.GET)
    public String expStart(){

        String sql = "select * from user_require where service_scheme_url is null";
        List<Map<String, Object>> rets = firstJdbcTemplate.queryForList(sql);
        List<Map<String, Object>> tmpRets = new ArrayList<>();

        for(int i = 0; i < 10; i++){
            tmpRets.add(rets.get(i));
        }
        System.out.println(tmpRets.size());

        for(Map<String, Object> tmp : tmpRets){

            if(!((Integer) tmp.get("require_id")).equals(802)){
                continue;
            }

            executorExp.submit(new Runnable() {
                @Override
                public void run() {
                    int requireId = (Integer) tmp.get("require_id");
                    Map<String, Object> rpMatchParams = new HashMap<>();
                    rpMatchParams.put("requireId", requireId);
                    ResponseEntity<JSONObject> rpMatchResultEntity = restTemplate.postForEntity(rpAddr + "/api/matching", rpMatchParams, JSONObject.class);
                    JSONObject rpMatchResult = rpMatchResultEntity.getBody();
                    rpMatchResult.put("requireId", requireId);
                    rpMatchResult.put("pos", 0);
                    System.out.println("firstMatchResult:" + rpMatchResult.toJSONString());

                    ResponseEntity<JSONObject> constructResultEntity = restTemplate.postForEntity( spAlgorithmAddr+ "/api/expsemi", rpMatchResult, JSONObject.class);
                    JSONObject constructResult = constructResultEntity.getBody();

                    if(constructResult.getString("msg").equals("success")){
                        System.out.println(requireId + " first success");
                        System.out.println(constructResult);
                    }else{
                        requireId = constructResult.getIntValue("requireId");
                        ResponseEntity<JSONObject> goalTreeEntity = restTemplate.getForEntity(rpAddr + "/api/get-require?id={id}", JSONObject.class, requireId);
                        JSONObject goalTree = goalTreeEntity.getBody();
                        ResponseEntity<JSONObject> rematchResultEntity = restTemplate.postForEntity(centerRpAddr + "/api/itree-matching", goalTree, JSONObject.class);
                        JSONObject rematchResult = rematchResultEntity.getBody();
                        rematchResult.put("pos", constructResult.getIntValue("pos") + 1);
                        System.out.println("secondMatchResult:" + rematchResult.toJSONString());
                        constructResultEntity = restTemplate.postForEntity( spAlgorithmAddr+ "/api/expsemi", rpMatchResult, JSONObject.class);
                        constructResult = constructResultEntity.getBody();

                        if(constructResult.getString("msg").equals("success")){
                            System.out.println(requireId + " second success");
                            System.out.println(constructResult);
                        }else{
                            requireId = constructResult.getIntValue("requireId");
                            goalTreeEntity = restTemplate.getForEntity(rpAddr + "/api/get-require?id={id}", JSONObject.class, requireId);
                            goalTree = goalTreeEntity.getBody();
                            rematchResultEntity = restTemplate.postForEntity(centerRpAddr + "/api/itree-matching", goalTree, JSONObject.class);
                            rematchResult = rematchResultEntity.getBody();
                            rematchResult.put("pos", constructResult.getIntValue("pos") + 1);
                            System.out.println("thirdMatchResult:" + rematchResult.toJSONString());
                            constructResultEntity = restTemplate.postForEntity( spAlgorithmAddr+ "/api/expsemi", rpMatchResult, JSONObject.class);
                            constructResult = constructResultEntity.getBody();
                            if(constructResult.getString("msg").equals("success")){
                                System.out.println(requireId + " third success");
                                System.out.println(constructResult);
                            }else{
                                System.out.println(requireId + " final fail");
                            }
                        }
                    }
                }
            });
        }

        return "success";
    }

    /**
     * 清空一个场景中的数据
     */
    @ResponseBody
    @RequestMapping(value = "/empty/prepare", method = RequestMethod.GET)
    public String emptyPrepare(){
        firstJdbcTemplate.execute("truncate table goal");
        firstJdbcTemplate.execute("truncate table goal_constraint");
        firstJdbcTemplate.execute("truncate table opt_target");
        firstJdbcTemplate.execute("truncate table require_contexts");
        firstJdbcTemplate.execute("truncate table require_pattern");
        firstJdbcTemplate.execute("truncate table require_pattern_detail");
        firstJdbcTemplate.execute("truncate table user_require");

        return "success";
    }

    /**
     * 清空一个场景中的数据
     */
    @ResponseBody
    @RequestMapping(value = "/empty", method = RequestMethod.GET)
    public String empty(){
        firstJdbcTemplate.execute("truncate table goal");
        firstJdbcTemplate.execute("truncate table goal_constraint");
        firstJdbcTemplate.execute("truncate table opt_target");
        firstJdbcTemplate.execute("truncate table require_contexts");
        firstJdbcTemplate.execute("truncate table require_pattern");
        firstJdbcTemplate.execute("truncate table require_pattern_detail");
        firstJdbcTemplate.execute("truncate table user_require");

        secondJdbcTemplate.execute("truncate table capacity");
        secondJdbcTemplate.execute("truncate table logs");
        secondJdbcTemplate.execute("truncate table mmmodel");
        secondJdbcTemplate.execute("truncate table rpsprecord");
        secondJdbcTemplate.execute("truncate table scon");
        secondJdbcTemplate.execute("truncate table service");
        secondJdbcTemplate.execute("truncate table solution");
        secondJdbcTemplate.execute("truncate table sp");
        secondJdbcTemplate.execute("truncate table sseq");

        File file = new File(filePath);
        File[] tempList = file.listFiles();
        for(int i = 0; i < tempList.length; i++){
            if(tempList[i].getName().contains("logback")){
                FileWriter fileWriter = null;
                try {
                    fileWriter = new FileWriter(tempList[i]);
                    fileWriter.write("");
                    fileWriter.flush();
                    fileWriter.close();
                } catch (Exception e){
                    e.printStackTrace();
                }finally {
                    try {
                        fileWriter.close();
                    }catch (Exception e){
                        e.printStackTrace();
                    }
                }
            }else{
                tempList[i].delete();
            }
        }
        return "success";
    }

    /**
     * 下载文件
     */
    @ResponseBody
    @RequestMapping(value = "/get/data", method = RequestMethod.GET)
    public String getLog(HttpServletRequest request, HttpServletResponse response){
        File file = new File(filePath);
        File[] tempList = file.listFiles();

        String zipFileName = filePath + "/total.zip";

        try {
            FileOutputStream fous = new FileOutputStream(new File(zipFileName));
            ZipOutputStream zipOut = new ZipOutputStream(fous);
            for(int i = 0; i < tempList.length; i++) {
                File inputFile = tempList[i];
                if(inputFile.exists()) {
                    if (inputFile.isFile()) {
                        FileInputStream IN = new FileInputStream(inputFile);
                        BufferedInputStream bins = new BufferedInputStream(IN, 512);
                        //org.apache.tools.zip.ZipEntry
                        ZipEntry entry = new ZipEntry(inputFile.getName());
                        zipOut.putNextEntry(entry);
                        // 向压缩文件中输出数据
                        int nNumber;
                        byte[] buffer = new byte[512];
                        while ((nNumber = bins.read(buffer)) != -1) {
                            zipOut.write(buffer, 0, nNumber);
                            zipOut.flush();
                        }
                        // 关闭创建的流对象
                        bins.close();
                        IN.close();

                    }
                }
            }
            zipOut.close();
            fous.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        File zipFile = new File(zipFileName);
        System.out.println(zipFileName);
        if (zipFile.exists()) {
            response.setContentType("application/force-download");// 设置强制下载不打开
            String downloadName = iosId + "-" + "total.zip";
            response.addHeader("Content-Disposition", "attachment;fileName=" + downloadName);// 设置文件名
            byte[] buffer = new byte[1024];
            FileInputStream fis = null;
            BufferedInputStream bis = null;
            FileWriter fileWriter = null;
            try {
                fis = new FileInputStream(zipFile);
                bis = new BufferedInputStream(fis);
                OutputStream os = response.getOutputStream();
                int i = bis.read(buffer);
                while (i != -1) {
                    os.write(buffer, 0, i);
                    i = bis.read(buffer);
                }
                System.out.println("下载成功");
//                fileWriter =new FileWriter(zipFile);
//                fileWriter.write("");
//                fileWriter.flush();
//                System.out.println("清空成功");
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                if (bis != null) {
                    try {
                        bis.close();
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                }
                if (fis != null) {
                    try {
                        fis.close();
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                }
                if(fileWriter != null){
                    try {
                        fileWriter.close();
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                }
            }
        }else{
            System.out.println("file is not exist");
        }

        return null;
    }
}
