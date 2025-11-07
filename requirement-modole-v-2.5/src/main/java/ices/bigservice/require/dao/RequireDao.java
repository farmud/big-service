package ices.bigservice.require.dao;

import ices.bigservice.require.component.GenerateKG;
import ices.bigservice.require.domain.OptTarget;
import ices.bigservice.require.domain.Require;
import ices.bigservice.require.domain.Restrict;
import ices.bigservice.require.mapper.RequireContextsMapper;
import ices.bigservice.require.component.RequireKG;
import ices.bigservice.require.utils.TreeParam;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.*;

/**
 * 读写需求
 */
@Repository
public class RequireDao extends GoalBaseDao {
    public static final Logger logger = LoggerFactory.getLogger(RequireDao.class);

    @Autowired
    private RequireKG requireKG;

    @Autowired
    private GenerateKG generateKG;

    @Autowired
    private RequireContextsMapper requireContextsMapper;

    /**
     * 根据id查找意图树
     *
     * @param requireId id
     * @return 意图树
     */
    public Require findRequireById(int requireId) {
        return getGoalByRequireIdRpId(requireId, TreeParam.RP_REQUIRE_ID, nodeId).get(0);
    }

    // 备份节点
    public void backUpNode(Require node) {
        goalMapper.backup(node.goal);
        for (Restrict restrict : node.goal.restricts) {
            restrictMapper.insert(restrict);
        }
        for (OptTarget optTarget : node.goal.getOptTargets()) {
            targetMapper.insert(optTarget);
        }
    }

    // 临时提交确认
    public void saveConfirm(int requireId, String nodeId) {
        goalMapper.saveConfirmState(requireId, nodeId);
    }

    // 设置临时保存状态
    public void tmpSaveState(int requireId, String nodeId) {
        goalMapper.tmpSaveState(requireId, nodeId);
    }

    /**
     * 根据id查找意图树
     *
     * @param requireId id
     * @param nodeId 节点id
     * @return 意图树
     */
    public Require findRequireById(int requireId, String nodeId) {
        return getGoalByRequireIdRpId(requireId, TreeParam.RP_REQUIRE_ID, nodeId).get(0);
    }

    /**
     * 插入需求
     *
     * @param intentionTree 意图树
     * @param requireId     意图id
     * @param contexts      上下文
     * @return 根节点goalId列表
     */
    public List<Integer> insertRequire(List<Require> intentionTree,
                                       int requireId,
                                       Map<String, String> contexts,
                                       String nodeId) {
        if (contexts != null) {
            for (Map.Entry<String, String> entry : contexts.entrySet()) {
                if (entry.getValue() != null && !entry.getValue().equals("")) {
                    requireContextsMapper.insert(requireId, entry.getKey(), entry.getValue(), nodeId);
                }
            }
        }
//        try {
//            String cookie = requireKG.login();
//            updateKG(cookie, intentionTree.get(0));
//        } catch (Exception e) {
//            logger.error("insert requireKG error");
//        }
        return insertGoal(new HashMap<>(),
            intentionTree,
            TreeParam.ROOT_NODE_PARENT_ID,
            requireId,
            TreeParam.RP_REQUIRE_ID,
            nodeId);
    }

    // 删除意图树
    public void deleteRequire(int requireId, String nodeId) {
        Set<Integer> goalIds = goalMapper.getGoalIdsByRequireId(requireId, nodeId);
        restrictMapper.deleteRestrictsByIds(goalIds, nodeId);
        targetMapper.deleteTargetsByIds(goalIds, nodeId);
        goalMapper.deleteRequireById(requireId, nodeId);
    }

    // 修改需求状态
    public void updateState(int requireId, String url, String nodeId) {
        goalMapper.updateState(requireId, url, nodeId);
    }

    /**
     * 新增意图树时同时更新req KG
     *
     * @param cookie  登录态 cookie
     * @param require 意图树
     */
    private void updateKG(String cookie, Require require) {
//        TODO 这里的会重复插入知识图谱
        Queue<Require> requireQueue = new LinkedList<>();
        requireQueue.offer(require);
        while (requireQueue.size() > 0) {
            Require req = requireQueue.poll();
            Map<String, String> data = getIntentionUri(req.getGoal().getContent());
            req.getChildren().forEach(reqChild -> {
                data.put("children", reqChild.getGoal().getContent());
                updateRequireKg(cookie, req.getGoal().getContent(), data);
                data.remove("children");
                requireQueue.offer(reqChild);
            });
            if (req.getChildren().size() == 0) {
                updateRequireKg(cookie, req.getGoal().getContent(), data);
            }
        }

    }

    // 根据context生成 post数据的uri部分
    private Map<String, String> getIntentionUri(String content) {
        List<String> keyWords = generateKG.getKeyWord(content, 2);
        Map<String, String> data = new HashMap<>();
        String uri = null;
        for (String keyWord : keyWords) {
            uri = generateKG.getKeywordUri(keyWord);
            if (generateKG.isUri(uri)) {
                data.put("_uri", uri);
            }
        }
        return data;
    }

    /**
     * 向需求图谱中插入
     *
     * @param cookie 登录态cookie
     * @param name   当前req name
     * @param data   req的child 以及 uri信息
     */
    private void updateRequireKg(String cookie, String name, Map<String, String> data) {
//        for (String child : children) {
//            map.put("children", child);
//        }
        data.put("label", "goal");
        data.put("name", name);
        requireKG.insert(new Map[]{data}, cookie);
    }

}
