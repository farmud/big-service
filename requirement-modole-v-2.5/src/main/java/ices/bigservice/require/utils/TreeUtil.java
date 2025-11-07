package ices.bigservice.require.utils;

import ices.bigservice.require.domain.Require;

import java.util.LinkedList;
import java.util.Queue;

/**
 * 意图树操作工具类
 */
public interface TreeUtil {
    static Require interception(Require root, Require target) {
        Queue<Require> queue = new LinkedList<>();
        queue.offer(root);
        while (!queue.isEmpty()) {
            Require node = queue.poll();
            if (node.getGoal().getContent().equals(target.getGoal().getContent())) {
                return node;
            }
            for (Require child : node.getChildren()) {
                queue.offer(child);
            }
        }
        return null;
    }
}
