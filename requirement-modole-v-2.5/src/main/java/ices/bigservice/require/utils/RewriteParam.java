package ices.bigservice.require.utils;

/**
 * 需求重写结果计算的相关参数
 */
public interface RewriteParam {
    // 下面的所有最大数量都包括等于
    // 最大替换目标（rp和req中goal类似）数 和对应的权重
    int REPLACE_GOAL_MAX_NUM = 1;
    float REPLACE_GOAL_POWER = 3;

    // 最大新增目标（rp中包含但req中没有）数 和对应的权重
    int ADD_GOAL_MAX_NUM = 1;
    float ADD_GOAL_POWER = 3;

    // 最大差异约束（表示约束key相同，但值不同的约束）数 和对应权重
    int DIFF_RES_MAX_NUM = 1;
    float DIFF_RES_POWER = 1;

    // 最大缺失约束（表示rp中没有但req中存在的约束）数 和对应的权重
    int LACK_RES_MAX_NUM = 1;
    float LACK_RES_POWER = 2;

    float RP_FRESH_POWER = 1f;
    float RP_FREQUENCY_POWER = 1f;

    // 最后重写结果包括两部分，重写需求差异和rp自身得分 require diff power 必须小于0
    float REQUIRE_DIFF_POWER = -1f;
    float RP_POPULAR_POWER = 1f;

    // 接受的最大差异分数
    public static final float MAX_DIFF_SCORE = 10f;

    static float sigmod(int n) {
        return (float) (2 / (1 + Math.pow(Math.E, -n/8.0)) - 1) * 40f;
    }
}
