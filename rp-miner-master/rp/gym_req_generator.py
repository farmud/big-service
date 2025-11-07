import json
import random
import string
import requests
import time
from graph import Tree, Restrict
from rp.gym_db import get_all_requirements
from settings import graph_min_sup, require_url, RpSettings

# 修改的地方
# 原来生成代码有bug
# 约束的key让它不能重复
p_gen_depth = 0.8
p_gen_cons = 0.5
p_gen_brother = 0.5
p_be_rp = 0.7
rp_max_depth = 3
req_max_depth = 5
from enum import Enum


class ConsRegion(Enum):
    ConsRegion_1 = 1
    ConsRegion_2 = 2
    ConsRegion_3 = 3


class ConsEnum(Enum):
    cons_enum_1 = 1
    cons_enum_2 = 2
    cons_enum_3 = 3


class ServiceProvider(Enum):
    PROVIDER_1 = 1
    PROVIDER_2 = 2
    PROVIDER_3 = 3
    # add more providers as needed


def random_str(length=3):
    return ''.join(random.sample(string.ascii_letters + string.digits, length))


def cons_generator(brother=None):
    if brother is None:
        brother = []
    cons = Restrict()
    tmp = random.randint(0, 2)
    while tmp == 3 and len(brother) == 0:
        tmp = random.randint(0, 3)
    if tmp == 0:
        cons.value_type = 'service-provider'
        # cons.key = 's-p ' + random_str()
        # cons.value = '' + random_str(5)
        cons.key = 's-p'
        cons.value = random.choice(list(ServiceProvider)).name
    elif tmp == 1:
        cons.value_type = 'enum'
        # cons.key = 'enum-k ' + random_str()
        # cons.value = 'val ' + random_str()
        cons.key = random.choice(list(ConsEnum)).name
        cons.value = 'val ' + random_str(1)
    elif tmp == 2:
        cons.value_type = 'region'
        # cons.key = 'reg-k ' + random_str()
        # cons.unit = 'u ' + random_str()
        cons.key = random.choice(list(ConsRegion)).name

        cons.unit = 'u'
        cons.min_value = random.randint(100, 500)
        cons.max_value = random.randint(cons.min_value + 1, cons.min_value + 500)
    else:
        cons.value_type = 'after'
        if len(brother) == 1:
            cons.value = brother[0]
        else:
            cons.value = brother[random.randint(0, len(brother) - 1)]
    return cons


def rps_generator(rp_num=5, max_depth=rp_max_depth, max_cons=3, max_brother=2):
    def rp_generator(index='a', depth=1, brother_num=0, brother_content=None,service_type_set=None ):
        print(service_type_set)
        if brother_content is None:
            brother_content = []

        def index_increase():
            return chr(ord(index) + 1)

        req = Tree()
        if service_type_set:
            s_type = random.choice(list(service_type_set))
            # 从集合中删除这个数
            service_type_set.remove(s_type)
            req.content = "s-type" + str(s_type)
        else:
            req.content = "s-type" + str(random.randint(1, 47))+"-"+str(rp_index) + index + str(brother_num)
        cons_num = random.randint(0, max_cons)
        cons_key_set = set()
        for cons_index in range(cons_num):
            cons = cons_generator(brother_content)
            if cons.key in cons_key_set:
                continue
            cons_key_set.add(cons.key)
            req.restricts.append(cons)
        child_num = random.randint(1 if depth == 1 else 0, max_brother)
        if depth < max_depth:
            for child_index in range(child_num):
                tmp = rp_generator(index_increase(), depth + 1, child_index, brother_content,service_type_set=service_type_set)
                brother_content.append(tmp.content)
                req.children.append(tmp)
        return req


    rps = []
    for rp_index in range(rp_num):
        service_type_set = set()
        # 使用 range 函数填充 set
        for i in range(1, 48):
            service_type_set.add(i)
        rp = rp_generator(service_type_set=service_type_set)
        # print(rp)
        rps.append(rp)

    return rps


def reqs_generator(rps, req_num=50, max_depth=req_max_depth, max_cons=3, max_brother=2):
    def rp_generator(rp=None, form_rp=False, depth=1, brother_content=None,service_type_set=None):
        if brother_content is None:
            brother_content = []

        tmp = random.random()
        if not flag[0] and form_rp:
            if depth < req_max_depth and tmp < p_be_rp:  # 0.7的概率使用模式作为子节点
                # print(depth, "", tmp)
                flag[0] = True
                return rp
        req = Tree()
        # req.content = random_str(8)
        if service_type_set:
            s_type = random.choice(list(service_type_set))
            # 从集合中删除这个数
            service_type_set.remove(s_type)
            req.content = "s-type" + str(s_type)
        else:
            req.content = "s-type" + str(random.randint(1, 47))+"-"+random_str(2)

        cons_num = 0
        while cons_num == 0 and not flag[0]:
            cons_num = random.randint(0, max_cons)
        cons_key_set = set()
        for cons_index in range(cons_num):
            cons = cons_generator(brother_content)
            if cons.key in cons_key_set:
                continue
            cons_key_set.add(cons.key)
            req.restricts.append(cons)
        child_num = 0
        while child_num == 0 and not flag[0]:
            child_num = random.randint(0, max_brother)
        if depth < max_depth:
            for child_index in range(child_num):
                tmp = rp_generator(rp=rp, form_rp=form_rp, depth=depth + 1, brother_content=brother_content,service_type_set=service_type_set)
                brother_content.append(tmp.content)
                req.children.append(tmp)
        return req


    max_rp_num = (req_num / len(rps)) // 2
    # print("max_rp_num:",max_rp_num)
    reqs = []
    for rp in rps:
        # print("-----------------------------------------")
        # print(rp)
        source_tree_num = random.randint(graph_min_sup * 2, max_rp_num)
        # print("source_tree_num:" , source_tree_num)
        for index in range(source_tree_num):
            flag = [False]
            service_type_set = set()
            # 使用 range 函数填充 set
            for i in range(1, 48):
                service_type_set.add(i)
            t = rp_generator(rp=rp, form_rp=True,service_type_set=service_type_set)
            reqs.append(t)
            # print(t)
        # print("-----------------------------------------")
    # print(len(reqs)) #20-25之间
    # 上面是先构造一些需求模式，然后根据模式构造需求树，一共有reqs_len个
    # 下面是再随机生成一些需求树，使需求树总数为req_num个
    reqs_len = len(reqs)

    for i in range(reqs_len, req_num):
        flag = [False]
        service_type_set = set()
        # 使用 range 函数填充 set
        for i in range(1, 48):
            service_type_set.add(i)
        req = rp_generator(service_type_set=service_type_set)
        # print(req)
        reqs.append(req)
        # print(rp_generator())
    # print("-----------------------------------------")
    return reqs


def data_gen(rp_write_file=False):
    rps = rps_generator()
    # print(rps)
    # dateTime_p = datetime.datetime.now()
    if rp_write_file:
        # print(write_file)
        target_file = './data/rp-{}.txt'.format(time.strftime("%Y-%m-%d %H-%M-%S", time.localtime(time.time())))
        with open(target_file, 'w') as f:
            for rp in rps:
                # print(rp)
                f.write(str(rp) + '\n')
    reqs = reqs_generator(rps)

    # for req in reqs:
    #     print(req)
    print(len(reqs))
    headers = {'content-type': "application/json"}
    for req in reqs:

        sss = {
            "user": "test_rp",
            "data": [req]
        }
        t = repr(sss)
        t = t.replace('\'', '\"')

        res = requests.post(require_url + '/api/upload-goal-tree', data=t, headers=headers)




    return rps

REQ_PATH = '../data/requirements.json'
if __name__ == '__main__':
    tmp = data_gen()
    t = repr(tmp).replace('\'', '\"')
    t = json.loads(t)
