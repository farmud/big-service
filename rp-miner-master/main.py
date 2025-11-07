from collections import defaultdict

from db import search_requirements, get_all_requirements, insert_rp
from rp.graph import Edge, Graph
from handle_constraint import tree2rp
from util import requirement2graph
from rp.sub_graph import gSpan
from rp.settings import RpSettings

'''
rp挖掘主程序
'''


def sub_graph(rp_settings, start, end, from_file=False):
    requirements = get_all_requirements(rp_settings, start, end, from_file=from_file)
    graphs = requirement2graph(requirements)
    result = []
    # TODO 单个需求节点现在忽略了，需要添加上
    edge_id_map = defaultdict(set)
    gSpan([], graphs, rp_settings.graph_min_sup, result, edge_id_map)
    # print(edge_id_map)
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


FROM_FILE = False


# 挖掘rp入口
def rp_miner(rp_settings, start='2000-01-01', end='3000-12-31'):
    graph = sub_graph(rp_settings, start, end, from_file=FROM_FILE)
    # for g in graph:
    #     print(g)
    print("graph_num ", len(graph))
    num = 0
    result = []
    for g in graph:
        # TODO 在抽取rp的同时记录是从哪些目标树中抽取出来的，如果存在两个rp来源集合完全相同则合并
        trees = search_requirements(g, start, end, rp_settings, from_file=FROM_FILE)
        rps = tree2rp(trees, rp_settings)
        # print(rps)
        for rp in rps:
            num += 1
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
    rp_settings.graph_min_sup = 3
    rp_settings.restrict_min_sup = 3
    rp_settings.duplicate_num = 5


