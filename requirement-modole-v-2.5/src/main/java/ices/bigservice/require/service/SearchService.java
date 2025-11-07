package ices.bigservice.require.service;

import ices.bigservice.require.bean.request.RequirePattern;
import ices.bigservice.require.bean.response.RequireResponse;
import ices.bigservice.require.dao.ContextDao;
import ices.bigservice.require.dao.RequireDao;
import ices.bigservice.require.dao.RequirePatternDao;
import ices.bigservice.require.domain.*;
import ices.bigservice.require.mapper.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.util.*;

@Service
public class SearchService {
    @Autowired
    private GoalMapper goalMapper;

    @Autowired
    private UserRequireMapper userRequireMapper;

    @Autowired
    private RequireDao requireDao;

    @Autowired
    private RequirePatternDao requirePatternDao;

    @Value("${ios.id}")
    private String nodeId;

    private static final String UNSOLUTION = "0";
    private static final String DONESOLUTION = "1";
    /**
     * 搜索用户的意图
     *
     * @param detail 搜索内容
     * @param userId 用户名
     * @param option 搜索选项，0-未生成方案；1-已经生成方案
     * @return 搜索到的意图树
     */
    public List<RequireResponse> searchUserGoals(String detail, String userId, String option) {
        List<RequireResponse> requireResponses = new ArrayList<>();
        Set<Integer> requireIds = new HashSet<>();
        if ("".equals(detail)){
            if (UNSOLUTION.equals(option)) {
                requireIds.addAll(userRequireMapper.findUserRequireIdsByDetail2("%" +userId + "%",0));
            }
            else if (DONESOLUTION.equals(option)) {
                requireIds.addAll(userRequireMapper.findUserRequireIdsByDetail2("%" +userId + "%",1));
            }
            else if ("".equals(option)) {
                requireIds.addAll(userRequireMapper.findUserRequireIdsByDetail("%" +userId + "%"));
            }
        } else {
            if (UNSOLUTION.equals(option)) {
                requireIds.addAll(goalMapper.findUserRequireIdsByDetail2("%" +userId + "%", "%" + detail + "%", 0));
            }
            else if (DONESOLUTION.equals(option)) {
                requireIds.addAll(goalMapper.findUserRequireIdsByDetail2("%" +userId + "%", "%" + detail + "%", 1));
            }
            else if ("".equals(option)) {
                requireIds.addAll(goalMapper.findUserRequireIdsByDetail("%" +userId + "%", "%" + detail + "%"));
            }
        }
        for (int requireId : requireIds) {
            RequireResponse tmp = new RequireResponse(requireDao.findRequireById(requireId));
            tmp.setRequireInfo(userRequireMapper.queryByRequireId(requireId, nodeId));
            requireResponses.add(tmp);
        }
        return requireResponses;
    }


    /**
     * 根据状态以及detail搜索节点的所有需求
     *
     * @param detail 搜索内容
     * @param state  需求状态
     * @return 所有意图树
     */
    public List<RequireResponse> searchNodeGoal(String detail, int state) {
        List<RequireResponse> requireResponses = new ArrayList<>();
        Set<Integer> requireIds = new HashSet<>();
        requireIds.addAll(goalMapper.findRequireIds('%' + detail + '%', state));
        for (int requireId : requireIds) {
            RequireResponse tmp = new RequireResponse(requireDao.findRequireById(requireId));
            tmp.setRequireInfo(userRequireMapper.queryByRequireId(requireId, nodeId));
            requireResponses.add(tmp);
        }
        return requireResponses;
    }

    /**
     * 搜索所有的需求，模式挖掘时使用
     */
    public List<RequireResponse> searchAllRequires(String detail, Date start, Date end) {
        List<RequireInfo> infos = goalMapper.findRequireIdsByDetail(detail, start, end);
        System.out.println(infos.size());
        List<RequireResponse> requireResponses = new ArrayList<>();
        for (RequireInfo requireInfo : infos) {
            RequireResponse tmp = new RequireResponse(requireDao.findRequireById(requireInfo.getRequireId(),
                requireInfo.getNodeId()));
            tmp.setRequireInfo(userRequireMapper.queryByRequireId(requireInfo.getRequireId(), requireInfo.getNodeId()));
            requireResponses.add(tmp);
        }
        return requireResponses;
    }

    // 搜索模式
    public List<RequirePattern> searchRP(String detail) {
        return requirePatternDao.searchRpByContext(detail);
    }

    // 获取一组意图树的日期中位数：新鲜度
    public Date getFresh(List<Integer> requireIds) {
        List<Date> dates = userRequireMapper.getDatesByRequireIds(requireIds);

        return dates.get(dates.size() / 2);
    }
}