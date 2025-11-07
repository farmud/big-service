from collections import defaultdict

from rp.gym_db import search_requirements, get_all_requirements, insert_rp
from graph import Edge, Graph
from rp.gym_handle_constraint import tree2rp
from gym_util import requirement2graph
from sub_graph.gspan import gSpan
from settings import RpSettings



'''
rp挖掘主程序
'''


def sub_graph(rp_settings, start, end, from_file, req_graph_file):

    requirements = get_all_requirements(rp_settings, start, end, from_file=from_file)
    # 将需求都转成图 按照./sub_graph/graph.py定义的图 例子可以参考a.txt  需要转成文本的话用util里的readjson
    graphs = requirement2graph(requirements)

    result = []
    # TODO 单个需求节点现在忽略了，需要添加上
    edge_id_map = defaultdict(set)  # 默认值是set类型的集合。这意味着，如果你查询一个不存在的键，它会返回一个新的set，而不是抛出一个错误
    gSpan([], graphs, rp_settings.graph_min_sup, result, edge_id_map)

    return remove_duplicate(result, rp_settings, edge_id_map)


# 删除挖掘出的频繁自图中的冗余部分
def remove_duplicate(graphs, rp_settings, edge_id_map):
    def get_sources(graph):
        source_set = None
        v_set = set()
        for e in graph:
            tmp = (min(e.from_, e.to), max(e.from_, e.to))
            v_set.add(e.from_)
            v_set.add(e.to)
            source_set = edge_id_map[tmp] if not source_set else source_set.intersection(edge_id_map[tmp])
        return source_set, v_set

    #去掉[],把所有边加进去  意图-’_‘-意图
    graph_sets = []
    for g in graphs:
        tmp = set()
        if len(g) == 0:
            continue
        for e in g:
            tmp.add(Edge(e[2], e[3], e[4]))
        graph_sets.append(tmp)

    subset = []

    for i, s1 in enumerate(graph_sets):
        s1_sources, s1_v_set = get_sources(s1)
        if len(s1_v_set) >= rp_settings.duplicate_num:
            continue
        for s2 in graph_sets:
            s2_sources, t = get_sources(s2)
            if s1.issubset(s2) and not s1.issuperset(s2) and s1_sources.issubset(s2_sources):
                subset.append(i)
                break
    result = []
    for i in range(len(graph_sets)):
        if i not in subset:
            result.append(Graph(graph_sets[i]))
    return result


# FROM_FILE = False
REQ_PATH = '../data/requirements.json'
REQ_GRAPH_PATH = '../data/requirements2graph.txt'


# 挖掘rp入口
def rp_miner(rp_settings, start='2000-01-01', end='3000-12-31'):
    sub_graphs = sub_graph(rp_settings, start, end, from_file=REQ_PATH, req_graph_file=REQ_GRAPH_PATH)
    # for g in sub_graphs:
    #     print(g)
    print("graph_num ", len(sub_graphs))
    num = 0
    result = []
    print(len(sub_graphs))
    for tree in sub_graphs:
        print(tree)
    for g in sub_graphs:
        # TODO 在抽取rp的同时记录是从哪些目标树中抽取出来的，如果存在两个rp来源集合完全相同则合并
        #搜索所有意图树，寻找频繁片段g所在的片段，包含意图和约束
        trees = search_requirements(g, start, end, rp_settings, from_file=REQ_PATH)

        # 相似片段聚类，形成需求模式
        rps = tree2rp(trees, rp_settings)

        for rp in rps:
            num += 1
            print(rp)
            insert_rp(rp_settings, rp)
            result.append(rp[0])
            print(rp[0])
            print(rp[1])
    print('------------')
    print('total:', num)
    return result


if __name__ == '__main__':
    rp_settings = RpSettings()
    # rp_settings.require_url = 'http://localhost:8080'
    rp_settings.graph_min_sup = 3 #gspan最小支持度 最少出现3次
    rp_settings.restrict_min_sup = 3 #用于处理约束，相似片段聚类
    rp_settings.duplicate_num = 5 #todo 如果节点》5不去重？
    rp_miner(rp_settings)
