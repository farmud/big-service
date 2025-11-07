package ices.bigservice.require.service;

import com.alibaba.fastjson.JSONObject;
import ices.bigservice.require.component.GenerateKG;
import ices.bigservice.require.component.RequireKG;
import ices.bigservice.require.domain.Restrict;
import ices.bigservice.require.mapper.GoalMapper;
import ices.bigservice.require.mapper.RestrictMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.*;

@Service
public class RecommendService {
    public static final Logger logger = LoggerFactory.getLogger(RecommendService.class);

    @Autowired
    private GenerateKG generateKG;

    @Autowired
    private RequireKG requireKg;

    @Resource
    private GoalMapper goalMapper;

    @Resource
    private RestrictMapper restrictMapper;

    @Value("${ios.id}")
    private String nodeId;

    // 获取儿子节点的cypher
    private static final String GET_CHILD_BY_URI_CYPHER = "MATCH (p:goal)-[r:children]->(c:goal) where p._uri in {param} RETURN c";
    // 查询意图的子意图cypher
    private static final String GET_CHILD_BY_GOAL_CYPHER = "MATCH (p:goal)-[r:children]->(c:goal) where p.name = {param} RETURN c";

    // 获取当前节点的cypher
    private static final String GET_GOAL_CYPHER = "MATCH (p:goal) where p._uri in {param} RETURN p";

    // 查询相关uri层数
    public static final int RELATED_LEVEL = 2;
    // 获取关键字的最大个数
    public static final int KEYWORDS_NUM = 10;

    /**
     * 根据父节点的意图信息推荐意图
     *
     * @param parentReq 父节点意图
     * @return 推荐意图列表
     */
    public Set<String> reqRecommendByParent(String parentReq) {
        Set<String> candidate = new HashSet<>();
        List<String> keywords = generateKG.getKeyWord(parentReq, RecommendService.KEYWORDS_NUM);
        for (String keyword : keywords) {
            String uri = generateKG.getKeywordUri(keyword);
            if (!generateKG.isUri(uri)) {
                continue;
            }
            Set<String> relatedUris = getRelatedUris(uri);
            candidate.addAll(getCandidateGoal(relatedUris, RecommendService.GET_CHILD_BY_URI_CYPHER));
            candidate.addAll(getCandidateGoal(parentReq, RecommendService.GET_CHILD_BY_GOAL_CYPHER));
            break;
        }
        return candidate;
    }

    /**
     * 根据当前输入推荐意图
     *
     * @param input 当前输入
     * @return 推荐意图列表
     */
    public Set<String> reqRecommendByInput(String input) {
        Set<String> candidate = new HashSet<>();
        List<String> keywords = generateKG.getKeyWord(input, RecommendService.KEYWORDS_NUM);
        for (String keyword : keywords) {
            String uri = generateKG.getKeywordUri(keyword);
            if (!generateKG.isUri(uri)) {
                continue;
            }
            Set<String> relatedUris = getRelatedUris(uri);
            candidate.addAll(getCandidateGoal(relatedUris, RecommendService.GET_GOAL_CYPHER));
            break;
        }
        return candidate;
    }

    /**
     * 约束推荐
     *
     * @param req 意图
     * @return 推荐意图
     */
    public Set<Restrict> resRecommend(String req) {
        try {
            Set<String> candidateGoals = reqRecommendByInput(req);
            candidateGoals.add(req);
            Set<Integer> candidateGoalIds = goalMapper.getGoalIdByContents(candidateGoals);
            return restrictMapper.getRestrictByIds(candidateGoalIds, nodeId);
        } catch (Exception e) {
//            e.printStackTrace();
            return new HashSet<>();
        }
    }


    /**
     * 根据uri获取其所有相关uri
     *
     * @param uri
     * @return
     */
    private Set<String> getRelatedUris(String uri) {
        Set<String> uris = new HashSet<>();
        uris.add(uri);
        for (int i = 0; i < RecommendService.RELATED_LEVEL; i++) {
            List<String> uriArr = new ArrayList<>(uris);
            for (String uri_ : uriArr) {
                uris.addAll(generateKG.getConnUri(uri_));
            }
        }
        return uris;
    }


    /**
     * 根据uri在需求图谱中搜索候选意图
     *
     * @param param  参数
     * @param cypher cypher语句
     * @return 候选意图
     */
    private List<String> getCandidateGoal(Object param, String cypher) {
        List<String> candidateGoal = new ArrayList<>();
        try {
            JSONObject body = genPostBody(param, cypher);
            JSONObject json = requireKg.postCypher(body);
            ArrayList data = (ArrayList) ((LinkedHashMap) json.get("data")).get("data");
            for (Object d : data) {
                LinkedHashMap tmp = (LinkedHashMap) ((ArrayList) d).get(0);
                String t = (String) ((LinkedHashMap) tmp.get("data")).get("name");
                candidateGoal.add(t);
            }
        } catch (Exception e) {
            logger.error("get candidateGoal Error");
        }
        return candidateGoal;
    }

    /**
     * 生成需求图谱查询的request body
     *
     * @param param  参数
     * @param cypher cypher语句
     * @return body
     */
    private JSONObject genPostBody(Object param, String cypher) {
        JSONObject uri_ = new JSONObject();
        uri_.put("param", param);
        JSONObject data = new JSONObject();
        data.put("query", cypher);
        data.put("params", uri_);
        JSONObject body = new JSONObject();
        body.put("gid", 11);
        body.put("data", data);
        return body;
    }


}
