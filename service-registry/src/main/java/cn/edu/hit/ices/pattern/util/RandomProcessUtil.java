package cn.edu.hit.ices.pattern.util;

import net.sf.json.JSONObject;

import java.util.*;
import java.util.stream.Collectors;

public class RandomProcessUtil {
    abstract static class TreeNode{
        int id;
        int weight;

        abstract JSONObject toJson(List<JSONObject> serviceArray);
    }
    static class LeafNode extends TreeNode{
//        int id;
//        int value;
//        int weight;

        @Override
        public String toString() {
            return "Task{" +
                    "" + id +
                    "} ";
        }

        @Override
        JSONObject toJson(List<JSONObject> serviceArray) {
            return serviceArray.get(id);
        }
    }
    static class InnerNode extends TreeNode{
        static int idIndex = 0;

        boolean isSequence;
        List<TreeNode> subNodes = new ArrayList<>();
        public InnerNode(){
            id = idIndex++;
        }

        @Override
        public String toString() {
            return (isSequence?"串行":"并行")+id+":" +
                     subNodes +
                    " ";
        }

        @Override
        JSONObject toJson(List<JSONObject> serviceArray) {
            JSONObject jsonObject = new JSONObject();
            jsonObject.put("type","flow");
            jsonObject.put("isSequence",isSequence);
            jsonObject.put("subNodes",subNodes.stream().map(x->x.toJson(serviceArray)).collect(Collectors.toList()));
            return jsonObject;
        }
    }
    public static void main(String[] args) {
        int n = 8;
        Random random = new Random();
        TreeNode root = generateTree(n, random);
        System.out.println(root);

        warpTree(root);
        System.out.println(root);
    }

    public static JSONObject makeSequence(List<JSONObject> serviceArray){
        Random random = new Random();
        TreeNode root = generateTree(serviceArray.size(), random);
        warpTree(root);
        return root.toJson(serviceArray);
    }

    private static void warpTree(TreeNode root){
//        System.out.println("visit "+ root.getClass().getSimpleName() +" "+root.id);
        if (root instanceof InnerNode){
            boolean seq = ((InnerNode) root).isSequence;
            ListIterator<TreeNode> it = ((InnerNode) root).subNodes.listIterator();
            while (it.hasNext()){
                TreeNode node = it.next();
//                System.out.println("super is "+root.id+", child is "+ node.getClass().getSimpleName() +" "+node.id );
                if (node instanceof InnerNode && ((InnerNode) node).isSequence==seq){
                    it.remove();
                    for (TreeNode subNode : ((InnerNode) node).subNodes) {
                        it.add(subNode);
                        it.previous();
                    }
                }
            }
            it = ((InnerNode) root).subNodes.listIterator();
            while (it.hasNext()){
                TreeNode node = it.next();
                warpTree(node);
            }
        }
    }

    private static TreeNode generateTree(int n, Random random) {
        List<TreeNode> pools = new ArrayList<>();

        //初始化
        for (int i = 0; i < n; i++) {
            LeafNode leafNode = new LeafNode();
            leafNode.id=i;
            leafNode.weight = random.nextInt(1000)+1;
            pools.add(leafNode);
        }

        for (int i = 0; i < n-1; i++) {
            TreeNode m1 = pools.stream().min(Comparator.comparing(t->t.weight)).get();
            pools.remove(m1);
            TreeNode m2 = pools.stream().min(Comparator.comparing(t->t.weight)).get();
            pools.remove(m2);
            InnerNode innerNode = new InnerNode();
            innerNode.isSequence = random.nextBoolean();
            innerNode.subNodes.add(m1);
            innerNode.subNodes.add(m2);
            innerNode.weight = m1.weight + m2.weight;
            pools.add(innerNode);
        }

        return pools.get(0);
    }
}
