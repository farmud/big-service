from graph import Restrict, Tree
from settings import restrict_min_sup

'''
从目标树片段集合中收取rp
'''


# 抽取rp主函数，接受一个目标树List
def tree2rp(trees, rp_settings):
    rps = []
    processed = []  # 用户记录已经挖掘出rp的组合
    for i_out, t_out in enumerate(trees):

        tmp_set = set()  # 用于记录可以与t_out约束相似的所有id
        tmp_list = []  # 用于记录可以与t_out约束相似的所有目标树（节点）
        tmp_set.add(t_out.require_id)
        tmp_list.append(t_out)
        for i_in, t_in in enumerate(trees):
            # 去除重复节点,原来这好像写错了
            # if i_in in tmp_set:
            #     continue
            if t_in.require_id in tmp_set:
                continue
            if cons_equal(t_out.restricts, t_in.restricts):
                tmp_set.add(t_in.require_id)
                tmp_list.append(t_in)
        if len(tmp_set) >= rp_settings.restrict_min_sup:
            def is_duplicate():
                for s in processed:
                    if tmp_set.issubset(s):
                        return True
                return False
            # 去重
            if is_duplicate():
                continue
            processed.append(tmp_set)

            res = get_new_cons([x.restricts for x in tmp_list])  # 所有节点的约束列表构成的列表
            # 处理子节点
            children_rp = []  # 所有子节点的详细节点集合
            # 抽出目标树相同位置的子节点构成列表，为这个列表抽取rp
            for i in range(len(t_out.children)):
                # child_list=[t.children[i] for t in t_out.children]
                child_list = [t.children[i] for t in tmp_list]
                child_rp = tree2rp(child_list, rp_settings)
                children_rp.append(child_rp)
            if len(children_rp) > 0:
                # 对于一个子节点可能有多个相似集合，不同子节点的不同相似集合交集后数量大于阈值的是子节点的rp组合，这个组合可能有多个
                children_rp = merge_children(children_rp, rp_settings)
                for rp in children_rp:
                    t = Tree()
                    t.content = t_out.content
                    t.restricts.extend(res)
                    t.children.extend(rp)
                    rps.append([t, tmp_set])
            else:
                # 没有子节点处理自身
                t = Tree()
                t.content = t_out.content
                t.restricts.extend(res)
                rps.append([t, tmp_set])

    return rps


# 一个节点子节点的所有相似集合，找出能够抽取出需求模式的所有组合
def merge_children(children_rps, rp_settings, depth=0, param=None):
    if param is None:
        param = []
    merged = []
    if depth == len(children_rps) - 1:
        for rp in children_rps[depth]:
            tmp_set = rp[1]
            for s in param:
                tmp_set = tmp_set.intersection(s)
            if len(tmp_set) >= rp_settings.restrict_min_sup:
                merged.append([rp[0]])
    else:
        for rp in children_rps[depth]:
            res = merge_children(children_rps, rp_settings, depth + 1, param.append(rp))
            if len(res) != 0:
                tmp = [rp[0]]
                for re in res:
                    tmp.extend(re)
                    merged.append(tmp)
            param.pop()
    return merged


# 判断rp是否相等
# 这里默认用户在一个子目标的约束中没有重复的key
# 重叠的约束中有一个不相似就判断为 不相似
def cons_equal(cons1, cons2):
    key1 = {x.key for x in cons1}
    key2 = {x.key for x in cons2}
    key = key1.intersection(key2)
    i = 0
    j = 0
    #因为前面对约束排序了，才能这么做
    while i < len(cons1) and j < len(cons2):
        while cons1[i].key not in key and i < len(cons1) - 1:
            i += 1
        while cons2[j].key not in key and j < len(cons2) - 1:
            j += 1
        if not cons1[i].similar(cons2[j]):
            return False
        i += 1
        j += 1
    return True


# 根据旧的约束列表获取新的约束列表
# 这里默认用户在一个子目标的约束中没有重复的key
def get_new_cons(cons):
    # 约束合并
    def merge_cons(cs):
        if cs[0].value_type == 'region':
            res = Restrict()
            res.key = cs[0].key
            res.value_type = 'region'
            res.unit = cs[0].unit
            res.value = cs[0].value
            tmp = [x.min_value for x in cs]
            tmp.extend([x.max_value for x in cs])
            tmp.sort()
            res.min_value = tmp[0]
            res.max_value = tmp[-1]
            return res
        else:
            res = Restrict()
            c0 = cs[0]
            res.key = c0.key
            res.value_type = c0.value_type
            res.min_value = c0.min_value
            res.max_value = c0.max_value
            res.unit = c0.unit
            res.value = c0.value
            return res

    if len(cons) == 0 or len(cons[0]) == 0:
        return []
    c_tmp = []
    key = None
    index = []
    cur_index = []
    # 去重所有约束的交集
    for con in cons:
        key_tmp = {x.key for x in con}
        key = key_tmp if key is None else key.intersection(key_tmp)
        index.append(len(con))
        cur_index.append(0)
    i = 0
    # 获得所有key相同的约束并合并
    while i < len(key):
        same_key_cos = []
        for c in range(len(cons)):
            while cons[c][cur_index[c]].key not in key and cur_index[c] < len(cons[c]) - 1:
                cur_index[c] += 1
            same_key_cos.append(cons[c][cur_index[c]])
            cur_index[c] += 1
        c_tmp.append(merge_cons(same_key_cos))
        i += 1
    return c_tmp
