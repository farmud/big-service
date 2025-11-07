package ices.bigservice.require.dao;

import ices.bigservice.require.domain.RequireContext;
import ices.bigservice.require.mapper.RequireContextsMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Repository
public class ContextDao {
    @Autowired
    private RequireContextsMapper requireContextsMapper;

    public Map<String, String> getRequireContexts(int requireId, String nodeId) {
        Map<String, String> contexts = new HashMap<>();
        List<RequireContext> cons = requireContextsMapper.getContextById(requireId, nodeId);
        for (RequireContext c : cons) {
            contexts.put(c.getKey(), c.getValue());
        }
        return contexts;
    }
}
