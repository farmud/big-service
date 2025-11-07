import pymysql
import requests

from rp.graph import Edge, Tree, Restrict
from rp.settings import require_url, db
import json


GET_GOALS='/api/goals-require'
GET_ALL_REQUIREMENTS = '/api/all-requests'
SEARCH_GOAL = '/api/search-goal-all'
REQ_PATH = '../data/requirements.json'

'''
用于获取数据
'''
def get_goals(rp_settings,r_id):
    response = requests.get((rp_settings.require_url + GET_GOALS +
                             '?requireId={}'.format(r_id)).encode('utf-8'))
    goals = json.loads(response.content.decode('utf-8'))
    return goals

'''
从数据库中获取/从文件中获取需求
返回list列表
'''
def get_all_requirements(rp_settings, start, end, from_file):
    # print(from_file)
    # 获取所有需求
    if from_file:
        with open(from_file, 'r', encoding='utf-8') as f:
            requirements = json.load(f)
    else:
        # response = urllib.request.urlopen(local_url + SEARCH_GOAL + '?detail=0a0')
        response = requests.get((rp_settings.require_url + GET_ALL_REQUIREMENTS +
                                 '?start={}&end={}'.format(start, end)).encode('utf-8'))
        requirements = json.loads(response.content.decode('utf-8'))
        print(len(requirements))
        # 存到数据库里，不用每次都运行后端获取
        with open(REQ_PATH, "w") as outfile:
            json.dump(requirements, outfile)

        with open(REQ_PATH, 'r', encoding='utf-8') as f:
            requirements = json.load(f)
            print(len(requirements))

    return requirements


# 根据频繁子图在数据库中搜索对应的目标树
def search_requirements(graph, start, end, rp_settings, from_file=False):
    # 获取目标树中所有节点和边
    # TODO 将时序约束也放在边中
    def ergodic_require(require, id_map):
        edges = set()
        vertex = set()
        # print([['v', require['goal']['goalId'], require['goal']['content']]])
        vertex.add(require['goal']['content'])
        id_map[require['goal']['goalId']] = require['goal']['content']
        # print(map)
        if require['goal']['parentId'] != -1:
            # print(require['goal']['parentId'], require['goal']['goalId'], '_')
            edges.add(Edge(id_map[require['goal']['parentId']], id_map[require['goal']['goalId']], '_'))
        for child in require['children']:
            v, e = ergodic_require(child, id_map)
            vertex.update(v)
            edges.update(e)
        return vertex, edges

    # 从目标树中截取出频繁子图部分
    def intercept(require, tree, id_map=None, has_match=False):
        if id_map is None:
            id_map = {}
        id_map[require['goal']['goalId']] = require['goal']['content']
        content = require['goal']['content']
        if content in graph.vertex:
            tree.goal_id = require['goal']['goalId']
            tree.require_id = require['goal']['requireId']
            tree.content = content
            tree.parent_id = require['goal']['parentId']
            for re in require['goal']['restricts']:
                tree.restricts.append(Restrict(re))
            tree.restricts.sort(key=lambda x: x.key)  # 让约束的key排序，后面会用到
            has_match = True
        elif has_match:
            return None
        for child in require['children']:
            c = intercept(child, tree=Tree(), id_map=id_map, has_match=has_match)
            if c is not None:
                tree.children.append(c)
        tree.children.sort(key=lambda x: x.content)
        return None if tree.content == '' and len(tree.children) == 0 else tree

    if from_file:
        with open(from_file, 'r', encoding='utf-8') as f:
            req_trees = json.load(f)
    else:
        # TODO 从数据库中搜索
        tmp = set.copy(graph.vertex)
        response = requests.get((rp_settings.require_url + SEARCH_GOAL +
                                 '?detail={}&start={}&end={}'.format(tmp.pop(), start, end)).encode('utf-8'))
        req_trees = json.loads(response.content.decode('utf-8'))
    result = []
    for req_tree in req_trees:
        v, e = ergodic_require(req_tree, {})
        # result.append([tree, v, e])
        if graph.vertex.issubset(v) and graph.edges.issubset(e):
            tmp = intercept(req_tree, Tree())
            while tmp.content == '' and len(tmp.children) == 1:
                tmp = tmp.children[0]
            result.append(tmp)
    return result


def insert_rp(rp_settings, rp):
    fre = len(rp[1])
    headers = {'content-type': "application/json"}
    t = repr(list(rp[1]))
    t = t.replace('\'', '\"')
    response = requests.post(rp_settings.require_url + '/api/get-fresh', data=t, headers=headers)
    fresh = response.content.decode('utf-8').replace('"', '')
    data = {
        "info": {
            "name": rp[0].content,
            "description": rp[0].content + u" 新生成",
            "domain": "new",
            "frequency": fre,
            "support": fre,
            "fresh": fresh
        },
        "data": [rp[0]]
    }
    t = repr(data)
    t = t.replace('\'', '\"')
    print(t)
    rp_id = requests.get(rp_settings.require_url + '/api/search-same-rp?md5={}'.format(rp[0].hash_code()),
                         headers=headers)
    rp_id = int(rp_id.content)
    if rp_id != -1:
        update_data = {
            "rpId": rp_id,
            "support": fre,
            "fresh": fresh
        }
        update_data_t = repr(update_data).replace('\'', '\"')
        response = requests.post(rp_settings.require_url + '/api/update-rp-info',
                                 data=update_data_t.encode('utf-8'),
                                 headers=headers)
    else:
        response = requests.post(rp_settings.require_url + '/api/upload-require-pattern', data=t.encode('utf-8'),
                                 headers=headers)
    print(response.content)


def del_extra_req():
    conn = pymysql.connect(
        host=db['host'],
        port=db['port'],
        user=db['user'],
        password=db['passwd'],
        database=db['db'],
        charset='utf8')
    cursor = conn.cursor()
    del_cos = 'delete from goal_constraint where goal_id in ( select goal_id from goal where require_id in (select require_id from user_require where user_id = "test_rp"));'
    del_goal = 'delete from goal where require_id in (select require_id from user_require where user_id = "test_rp");'
    del_req = 'delete from user_require where user_id = "test_rp";'
    cursor.execute(del_cos)
    cursor.execute(del_goal)
    cursor.execute(del_req)
    conn.commit()
    cursor.close()
    conn.close()


if __name__ == '__main__':
    del_extra_req()
