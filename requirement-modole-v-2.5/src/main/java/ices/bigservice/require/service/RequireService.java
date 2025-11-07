package ices.bigservice.require.service;

import ices.bigservice.require.bean.response.RequireResponse;
import ices.bigservice.require.dao.ContextDao;
import ices.bigservice.require.dao.RequireDao;
import ices.bigservice.require.domain.*;
import ices.bigservice.require.mapper.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;

@Service
@Transactional
public class RequireService {
    @Autowired
    private UserRequireMapper userRequireMapper;
    @Autowired
    private ContextDao contextDao;
    @Autowired
    private RequireDao requireDao;

    // 新增意图树
    public String insertGoalTree(List<Require> intentionTree,
                                 String userId,
                                 Map<String, String> contexts,
                                 String nodeId,
                                 boolean isTmpSave) {
        RequireInfo requireInfo = new RequireInfo(userId);
        if (isTmpSave) {
            requireInfo.setState(RequireState.TEMP_SAVE);
        }
        requireInfo.setNodeId(nodeId);
        userRequireMapper.insert(requireInfo);
        int requireId = requireInfo.getRequireId();
        requireDao.insertRequire(intentionTree, requireId, contexts, nodeId);
        return "" + requireId;
    }

    // 修改意图树，并将状态设置为确认
    public String updateRequire(List<Require> intentionTree,
                                Map<String, String> contexts,
                                int requireId,
                                String nodeId) {
        String res =  updateRequireWithoutState(intentionTree, contexts, requireId, nodeId);
        requireDao.saveConfirm(requireId, nodeId);
        return res;
    }

    // 修改意图树
    public String updateRequireWithoutState(List<Require> intentionTree,
                                            Map<String, String> contexts,
                                            int requireId,
                                            String nodeId) {
        try {
            requireDao.deleteRequire(requireId, nodeId);
            requireDao.tmpSaveState(requireId, nodeId);
            requireDao.insertRequire(intentionTree, requireId, contexts, nodeId);
            return "success";
        } catch (Exception e) {
            return "error";
        }
    }

    public String backUpRequires(List<RequireResponse> requireResponses) {
        Queue<Require> queue = new LinkedList<>();
        Require node;
        for (RequireResponse require : requireResponses) {
            if (userRequireMapper.exist(require.requireInfo) != 0) {
                continue;
            }
            queue.clear();
            userRequireMapper.backup(require.requireInfo);
            queue.offer(require);
            while (!queue.isEmpty()) {
                int size = queue.size();
                for (int i = 0; i < size; i++) {
                    node = queue.poll();
                    requireDao.backUpNode(node);
                    for (Require child : node.getChildren()) {
                        queue.offer(child);
                    }
                }
            }
        }
        return "success";
    }

    // 删除意图树
    public String deleteRequire(int requireId, String nodeId) {
        try {
            requireDao.deleteRequire(requireId, nodeId);
            userRequireMapper.deleteUserRequire(requireId, nodeId);
            return "success";
        } catch (Exception e) {
            return "error";
        }
    }

    // 获取用户的所有req
    public List<RequireResponse> getUserRequires(String userId) {
        List<RequireInfo> requireInfos = userRequireMapper.queryByUserId(userId);
        return getRequireByInfo(requireInfos);
    }

    // 获取所有req
    public List<RequireResponse> getAllRequires(Date start, Date end) {
        List<RequireInfo> requireInfos = userRequireMapper.getAll(start, end);
        return getRequireByInfo(requireInfos);

    }

    // 根据id获取意图树
    public RequireResponse getRequire(int requireId, String nodeId) {
        RequireResponse response = new RequireResponse(requireDao.findRequireById(requireId, nodeId));
        response.setRequireInfo(userRequireMapper.queryByRequireId(requireId, nodeId));
        response.setContexts(contextDao.getRequireContexts(requireId, nodeId));
        return response;
    }

    // 修改req状态
    public String modifyRequireState(int requireId, String url, String nodeId) {
        requireDao.updateState(requireId, url, nodeId);
        return "success";
    }

    // 根据信息获取意图树
    private List<RequireResponse> getRequireByInfo(List<RequireInfo> infos) {
        List<RequireResponse> requireResponses = new ArrayList<>();
        for (RequireInfo requireInfo : infos) {
            RequireResponse tmp = new RequireResponse(requireDao.findRequireById(requireInfo.getRequireId(),
                requireInfo.getNodeId()));
            tmp.setContexts(contextDao.getRequireContexts(requireInfo.getRequireId(), requireInfo.getNodeId()));
            tmp.setRequireInfo(userRequireMapper.queryByRequireId(requireInfo.getRequireId(), requireInfo.getNodeId()));
            requireResponses.add(tmp);
        }
        return requireResponses;
    }
}
