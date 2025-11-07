import json
from sub_graph import graph

'''
把需求的json文件转成图的文件
'''
def read_json(filename, target):
    def ergodic_require(require):
        edges = []
        if require['goal']['parentId'] != -1:
            edges.append(['e', require['goal']['parentId'], require['goal']['goalId'], '_'])
        vertex = [['v', require['goal']['goalId'], require['goal']['content']]]
        for child in require['children']:
            v, e = ergodic_require(child)
            vertex.extend(v)
            edges.extend(e)
        return vertex, edges

    with open(filename, 'r', encoding='utf-8') as f:
        requires = json.load(f)
    data = []
    for require in requires:
        data.append(['t', '#', require['goal']['requireId']])
        v, e = ergodic_require(require)
        data.extend(v)
        data.extend(e)

    with open(target, 'w', encoding='utf-8') as f:
        for r in data:
            if r[0] != 'e':
                f.write('{} {} {}\n'.format(r[0], r[1], r[2]))
            else:
                f.write('{} {} {} {}\n'.format(r[0], r[1], r[2], r[3]))
    return data


# def graph_reader(filename):
#     D = []
#     count = 0
#     # data = read_json(filename)
#     with open(filename, 'r', encoding='utf-8  ') as f:
#         for line in f:
#             if line.startswith("t"):
#                 if count > 0:
#                     D.append(g)
#                 _, g_id = [e for e in line.split()[1:]]
#                 g = graph.Graph(int(g_id))
#                 count += 1
#
#             elif line.startswith("v"):  # assumes v will always come after a t
#                 v_id, v_label = [e for e in line.split()[1:]]
#                 g.add_vertex(int(v_id), v_label)
#
#             elif line.startswith("e"):
#                 v1_id, v2_id, e_label = [e for e in line.split()[1:]]
#                 g.add_connection(int(v1_id), int(v2_id), e_label)
#         D.append(g)
#     return D

#TODO 将时序约束也放入图的边中
def requirement2graph(requires):
    results = []

    def ergodic_require(require):
        edges = []
        if require['goal']['parentId'] != -1:
            edges.append([require['goal']['parentId'], require['goal']['goalId'], '_'])
        vertex = [[require['goal']['goalId'], require['goal']['content']]]
        for child in require['children']:
            v, e = ergodic_require(child)
            vertex.extend(v)
            edges.extend(e)
        return vertex, edges

    for require in requires:
        vs, es = ergodic_require(require)
        g = graph.Graph(int(require['goal']['goalId']))
        for v in vs:
            g.add_vertex(v[0], v[1])
        for e in es:
            g.add_connection(e[0], e[1], e[2])
        results.append(g)

    return results


class GetHashCode:

    def convert_n_bytes(self, n, b):
        bits = b * 8
        return (n + 2 ** (bits - 1)) % 2 ** bits - 2 ** (bits - 1)

    def convert_4_bytes(self, n):
        return self.convert_n_bytes(n, 4)

    @classmethod
    def hash_code(cls, s):
        h = 0
        n = len(s)
        for i, c in enumerate(s):
            h = h + ord(c) * 31 ** (n - 1 - i)
        return cls().convert_4_bytes(h)


def str_hash_code(s):
    return GetHashCode.hash_code(s)


if __name__ == '__main__':
    read_json('../data/requirements.json', './data/requirements2graph.txt')
