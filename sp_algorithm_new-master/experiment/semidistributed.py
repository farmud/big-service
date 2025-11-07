import math

from django.shortcuts import render
from django.views.decorators.http import require_http_methods
from django.http import JsonResponse

from project import settings
from welcome import matching
import json
import time
import re
import requests
import collections
import numpy as np

url = [{  # 本地偶对表，本地服务
    "selectscon": settings.spurl + "selectscon",
    "rpsprecord": settings.spurl + "findtimesandp",
    "selectservice": settings.spurl + "selectservice",
    "searchsseq": settings.spurl + "searchsseq",
    "selectsp": settings.spurl + "selectsp?spid=",
    "insertsolution": settings.spurl + "insertsolution"
}, {  # 中心偶对表，本地服务
    "selectscon": settings.spurl + "selectscon",
    "rpsprecord": settings.spurl_center_exp + "findtimesandp",
    "selectservice": settings.spurl + "selectservice",
    "searchsseq": settings.spurl_center_exp + "searchsseq",
    "selectsp": settings.spurl_center_exp + "selectsp?spid=",
    "insertsolution": settings.spurl + "insertsolution"
}, {  # 中心偶对表，中心服务
    "selectscon": settings.spurl_center_exp + "selectscon",
    "rpsprecord": settings.spurl_center_exp + "findtimesandp",
    "selectservice": settings.spurl_center_exp + "selectservice",
    "searchsseq": settings.spurl_center_exp + "searchsseq",
    "selectsp": settings.spurl_center_exp + "selectsp?spid=",
    "insertsolution": settings.spurl + "insertsolution"
}]


class ABC:
    def __init__(self, sp_list, cons, spconstraint, score_weights, score_calc_method, sequence, rplist, splist, mdlist,
                 constraint_list, pos=0):
        self.SN = 50  # 雇佣蜂的数量
        self.MEN = 50  # 循环次数
        self.limit = 50  # 侦查蜂的产生
        self.sol = []  # 优化结果
        self.sol_answer = []  # 方案
        self.sol_answer_arg = []
        self.sol_rec = []  # 推荐优化结果
        self.sol_answer_rec = []  # 方案
        self.sol_answer_arg_rec = []
        self.n = 100
        self.diminsion = len(sp_list[0])
        # 约束条件
        self.cons = cons
        print(cons)
        self.spconstraint = spconstraint

        # for i in range(self.diminsion):
        #     sp_list.append([])
        #     for j in range(self.n):
        #         sp_list[-1].append(np.random.rand())
        # print("sp_list: ", sp_list)
        # print("spconstraint: ", spconstraint)
        # print("cons: ", cons)
        self.sp_list = np.array(sp_list)
        self.score_weights = score_weights
        self.leader = []  # 雇佣蜂
        self.leader_arg = []

        self.sequence = sequence
        self.rplist = rplist
        self.splist = splist
        self.mdlist = mdlist
        self.constraint_list = constraint_list  # 第i个位置的目标ID为constraint_list[i]
        self.score_calc_method = score_calc_method
        self.goalID2arg = dict()  # 目标ID对应constraint_list的第几个值
        for i in range(len(self.constraint_list)):
            self.goalID2arg[str(self.constraint_list[i])] = i
        self.pos = pos
        # print(self.goalID2arg)
        # print(score_calc_method)

    def constraint_judge(self, x):
        sum = 0
        if len(self.spconstraint) == 0:
            return sum

        for i in range(len(self.cons)):
            y = []
            for j in range(len(x)):
                # 第i个约束名称，第j个需求模式对应的第x[j]个服务模式的值
                y.append(self.spconstraint[i][j][x[j]])

            for constraint in self.cons[i]:
                a = np.dot(y, constraint[:self.diminsion])
                # 这边改过了
                if ((constraint[-2] == 0) and (a < constraint[-1])) or ((constraint[-2] == 1) and (a > constraint[-1])):
                    if constraint[-1] == 0:
                        sum += abs(a - constraint[-1])
                    else:
                        sum += abs(a - constraint[-1]) / constraint[-1]
        return sum

    def fitness_calc(self, x, x_arg, axis=0):  # TODO 计算优化目标值
        if axis == 1:
            _Sum = []
            for i in range(len(x)):
                y, sequence, matched_answer, md_answer = make_sequence(self.rplist, self.splist, self.mdlist,
                                                                       self.constraint_list,
                                                                       self.sequence, x_arg[i], self.pos)
                sequence_with_x_arg = collections.OrderedDict()
                for key, values in sequence.items():
                    sequence_with_x_arg[key] = []
                    for value in values:
                        sequence_with_x_arg[key].append(self.goalID2arg[value[0]])

                # print(sequence_with_x_arg)
                # [[6.5e+03 4.8e+00]
                #  [1.0e+03 4.0e+00]]
                # print(x[i])
                _sum = []
                for j in range(len(x[i][0])):
                    _sum.append(0)
                    for key, values in sequence_with_x_arg.items():
                        __sum = 0
                        for value in values:
                            if self.score_calc_method[j][1] == "+":
                                __sum += x[i][value][j]
                        if self.score_calc_method[j][0] == "+":
                            _sum[j] += __sum
                    # print(_sum[j])
                    if self.score_calc_method[j][0] == "+":
                        _sum[j] = _sum[j] / len(x[i]) * self.score_weights[j]
                    # print(self.score_weights)
                    # print(_sum[j])
                # 以前的
                # _sum = np.sum(x[i], axis=0)
                # for j in range(len(_sum)):
                #     _sum[j] = _sum[j] * self.score_weights[j]
                _Sum.append(np.sum(_sum))  # TODO 改这里
            return np.array(_Sum)
        else:
            y, sequence, matched_answer, md_answer = make_sequence(self.rplist, self.splist, self.mdlist,
                                                                   self.constraint_list,
                                                                   self.sequence, x_arg, self.pos)
            sequence_with_x_arg = collections.OrderedDict()
            for key, values in sequence.items():
                sequence_with_x_arg[key] = []
                for value in values:
                    sequence_with_x_arg[key].append(self.goalID2arg[value[0]])

            # print(sequence_with_x_arg)
            # [[6.5e+03 4.8e+00]
            #  [1.0e+03 4.0e+00]]
            # print(x)
            _sum = []
            for j in range(len(x[0])):
                _sum.append(0)
                for key, values in sequence_with_x_arg.items():
                    __sum = 0
                    for value in values:
                        if self.score_calc_method[j][1] == "+":
                            __sum += x[value][j]
                    if self.score_calc_method[j][0] == "+":
                        _sum[j] += __sum
                # print(_sum[j])
                if self.score_calc_method[j][0] == "+":
                    _sum[j] = _sum[j] / len(x) * self.score_weights[j]
                # print(self.score_weights)
                # print(_sum[j])
            return np.sum(_sum)

    def compare(self, x, y, x_arg, y_arg):
        x_fitness = self.fitness_calc(x, x_arg, 0)
        y_fitness = self.fitness_calc(y, y_arg, 0)
        x_constraint = self.constraint_judge(x_arg)
        y_constraint = self.constraint_judge(y_arg)
        if x_constraint > y_constraint:
            return False
        if x_constraint < y_constraint:
            return True
        if x_fitness > y_fitness:
            return True
        else:
            return False

    def start(self):
        success = False
        for _ in range(self.SN):
            self.leader.append([])
            self.leader_arg.append([])
            for j in range(self.diminsion):
                self.leader[-1].append([])
                rand = np.random.randint(0, len(self.sp_list[0][j]))
                for k in range(len(self.sp_list)):
                    self.leader[-1][-1].append(self.sp_list[k][j][rand])
                self.leader_arg[-1].append(rand)
        leader = np.array(self.leader)
        leader_arg = np.array(self.leader_arg)
        fitness = self.fitness_calc(leader, leader_arg, 1)
        sol_limit = np.array([0 for _ in range(self.SN)])
        cycle = 1

        while cycle < self.MEN:
            sol_limit += 1
            # 雇佣蜂
            for i in range(self.SN):
                j = np.random.randint(0, len(self.sp_list[0]))
                new = np.array(leader[i])
                rand = np.random.randint(0, len(self.sp_list[0][j]))
                for k in range(len(self.sp_list)):
                    new[j][k] = self.sp_list[k][j][rand]
                    # 第i个雇佣蜂的第j个需求模式对应的服务模式
                    # 变为第j个需求模式对应的第rand个服务模式的第k个目标值
                new_arg = np.array(leader_arg[i])
                new_arg[j] = rand
                if self.compare(new, leader[i], new_arg, leader_arg[i]):
                    leader[i] = new
                    leader_arg[i] = new_arg
                    fitness[i] = self.fitness_calc(leader[i], leader_arg[i], 0)
                    sol_limit[i] = 0
            # 跟随蜂 轮盘赌 TODO fitness是否可能为负 这个改了
            p = np.array([np.exp(fitness[i]) / np.sum(np.exp(fitness)) for i in range(self.SN)])
            follower_p = np.random.uniform(-1, 1, self.SN)
            for i in range(self.SN):
                if follower_p[i] > p[i]:
                    j = np.random.randint(0, len(self.sp_list[0]))
                    new = np.array(leader[i])
                    rand = np.random.randint(0, len(self.sp_list[0][j]))
                    for k in range(len(self.sp_list)):
                        new[j][k] = self.sp_list[k][j][rand]
                        # 第i个雇佣蜂的第j个需求模式对应的服务模式
                        # 变为第j个需求模式对应的第rand个服务模式的第k个目标值
                    new_arg = np.array(leader_arg[i])
                    new_arg[j] = rand
                    if self.compare(new, leader[i], new_arg, leader_arg[i]):
                        leader[i] = new
                        leader_arg[i] = new_arg
                        fitness[i] = self.fitness_calc(leader[i], leader_arg[i], 0)
                        sol_limit[i] = 0

            follower = np.array(leader)
            follower_arg = np.array(leader_arg)

            if len(follower) != 0:
                follower_fitness = self.fitness_calc(follower, follower_arg, 1)
                success = True

            # 侦查蜂
            for i in range(self.SN):
                if sol_limit[i] >= self.limit:
                    for j in range(len(self.sp_list[0])):
                        rand = np.random.randint(0, len(self.sp_list[0][j]))
                        for k in range(len(self.sp_list)):
                            leader[i][j][k] = self.sp_list[k][j][rand]
                        leader_arg[i][j] = rand  # 这里修改过
                    sol_limit[i] = 0

            # 匹配失败的代码还没写
            ok = []
            ok_arg = []
            ok_fitness = []

            for i, j, k in zip(follower, follower_arg, follower_fitness):
                if not self.constraint_judge(j):
                    ok.append(i)
                    ok_arg.append(j)
                    ok_fitness.append(k)

            try:
                ok = np.array(ok)
                ok_arg = np.array(ok_arg)
                ok_fitness = np.array(ok_fitness)
                self.sol.append(np.max(ok_fitness))
                self.sol_answer.append(ok[np.argmax(ok_fitness)])
                self.sol_answer_arg.append(ok_arg[np.argmax(ok_fitness)])

            except:
                pass

            self.sol_rec.append(np.max(follower_fitness))  # 推荐方案 if len() == 0: 用这三个生成推荐的
            self.sol_answer_rec.append(follower[np.argmax(follower_fitness)])
            self.sol_answer_arg_rec.append(follower_arg[np.argmax(follower_fitness)])

            cycle = cycle + 1

        sol_new = list(set(self.sol))
        sol_new.sort(reverse=True)
        sol_arg_new = []
        for i in sol_new:
            sol_arg_new.append(self.sol_answer_arg[self.sol.index(i)])

        sol_new = []
        for arg_new in sol_arg_new:  # 将原目标计算出来
            sol_new.append([])
            for k in range(len(self.sp_list)):
                pri = np.array([self.sp_list[k][j][int(arg_new[j])] for j in range(len(arg_new))])
                sol_new[-1].append(np.sum(pri))

        if success:
            return sol_new, sol_arg_new
        else:
            return False, False


class Analy:
    def __init__(self, context, strategy, pos=0):
        # 解析后的json
        self.context = context
        self.strategy = strategy
        self.data_analy = dict()
        self.name = 0
        # 约束里面的id对应的json中的位置
        self.constraint_dict = dict()
        self.constraint_rp = 0
        # goalid对应的rpid
        self.goalid_rpid = dict()
        self.goal2name = dict()
        # 该目标属于哪个需求模式
        self.goal2rp = dict()
        self.extra2goal = dict()
        self.pos = pos

    def search(self, i, unit, sequence, gateway):
        # 一个需求在几个需求之后执行 还没有写
        rplist = []
        for rp in sequence[i]:
            if rp[2] == unit:
                rplist.append(rp)
        if len(rplist) > 1:
            self.data_analy["rp" + str(self.name)] = "parallelGateway_" + str(gateway)
            self.name += 1
        for i in range(len(rplist)):
            if len(rplist) > 1:
                if i > 0:
                    self.data_analy["rp" + str(self.name)] = "parallelGateway_" + str(gateway) + "_next"
                    self.name += 1
                self.data_analy["rp" + str(self.name)] = rplist[i][1]
                self.name += 1
                self.constraint_dict[rplist[i][0]] = "rp" + str(self.constraint_rp)
                self.constraint_rp += 1
                if i + 1 in sequence:
                    self.search(i + 1, rplist[i][0], sequence, gateway + 1)
            else:
                self.data_analy["rp" + str(self.name)] = rplist[i][1]
                self.name += 1
                self.constraint_dict[rplist[i][0]] = "rp" + str(self.constraint_rp)
                self.constraint_rp += 1

                if i + 1 in sequence:
                    self.search(i + 1, rplist[i][0], sequence, gateway)
        if len(rplist) > 1:
            self.data_analy["rp" + str(self.name)] = "parallelGateway_" + str(gateway) + "_end"
            self.name += 1

    def getgoalname(self, tree):
        goal = tree["goal"]
        goalId = goal["goalId"]
        content = goal["content"]
        self.goal2name[goalId] = content
        children = tree["children"]
        for child in children:
            self.getgoalname(child)

    def searchgoalid(self, rpid, tree):
        goal = tree["goal"]
        goalId = goal["goalId"]
        self.goal2rp[goalId] = rpid
        children = tree["children"]
        for child in children:
            self.searchgoalid(rpid, child)

    def getgoal2rp(self, success):
        for suc in success:
            rpid = suc["rps"]["info"]["rpId"]
            goals = suc["goals"]
            for goal in goals:
                self.searchgoalid(rpid, goal)

    def searchextraid(self, extraId, ext):
        goalId = ext["goal"]["goalId"]
        children = ext["children"]
        self.extra2goal[extraId].append(goalId)
        for child in children:
            self.searchextraid(extraId, child)

    def getextra2goal(self, extra):
        for ext in extra:
            goalId = ext["goal"]["goalId"]
            children = ext["children"]
            self.extra2goal[goalId] = []
            for child in children:
                self.searchextraid(goalId, child)

    def analy(self, webdata, service=0):
        success = webdata["success"]
        extra = webdata["extra"]
        constraint_list = []
        sequence = collections.OrderedDict()
        sequence[0] = []
        tree = webdata["targetTree"]
        # after = dict()
        for rp in success:
            rps = rp["rps"]
            # goals
            goals = rp["goals"]
            rps_info = rps["info"]
            rp_id = rps_info["rpId"]
            r = find_md(rp_id, self.context, self.strategy, self.pos)

            if len(r) == 0:
                for goal in goals:
                    extra.append(goal)
            else:
                goalId = rp["goals"][0]["goal"]["goalId"]  # TODO 还没处理森林的情况
                print(goalId)
                constraint_list.append(goalId)
                self.goalid_rpid[str(goalId)] = str(rp_id)
                rps_data = rps["data"]
                after = False
                # rps里面的约束
                for data in rps_data:
                    goal = data["goal"]
                    restricts = goal["restricts"]
                    for restrict in restricts:
                        if restrict["valueType"] == "after":
                            if int(restrict["minValue"]) in sequence:
                                sequence[int(restrict["minValue"])].append(
                                    [str(goalId), str(rp_id), restrict["unit"], False])
                            else:
                                sequence[int(restrict["minValue"])] = [
                                    [str(goalId), str(rp_id), restrict["unit"], False]]
                            after = True
                    # if not after:
                    #     sequence[0].append([str(goalId), str(rp_id), 0, False])
                # goal里面的约束
                for _goal in goals:
                    goal = _goal["goal"]
                    goalId = goal["goalId"]
                    print("-----")
                    print(goalId)
                    restricts = goal["restricts"]
                    for restrict in restricts:
                        if restrict["valueType"] == "after":
                            if int(restrict["minValue"]) in sequence:
                                sequence[int(restrict["minValue"])].append(
                                    [str(goalId), str(rp_id), restrict["unit"], False])
                            else:
                                sequence[int(restrict["minValue"])] = [
                                    [str(goalId), str(rp_id), restrict["unit"], False]]
                            after = True
                print(sequence)
                if not after:
                    sequence[0].append([str(goalId), str(rp_id), 0, False])

        self.getgoalname(tree)
        self.getgoal2rp(success)
        self.getextra2goal(extra)

        for r in extra:
            goalId = r["goal"]["goalId"]
            constraint_list.append(goalId)
            restricts = r["goal"]["restricts"]
            content = r["goal"]["content"]
            node = ""
            if service:
                sn, con = selectservicename(content, pos=0)
                if len(sn) == 0:
                    node = "center"
                else:
                    node = "local"
                if self.pos == 2:
                    node = "center"
            after = False
            for restrict in restricts:
                if restrict["valueType"] == "after":
                    if int(restrict["minValue"]) in sequence:
                        sequence[int(restrict["minValue"])].append(
                            [str(goalId), "extra%s:" % node + content, restrict["unit"], False])
                    else:
                        sequence[int(restrict["minValue"])] = [
                            [str(goalId), "extra%s:" % node + content, restrict["unit"], False]]
                    after = True
            if not after:
                sequence[0].append([str(goalId), "extra%s:" % node + content, 0, False])
        # goaldict goal对应rplist中第几个需求模式（额外部分）
        rplist, goaldict, rpdict, i = [], dict(), dict(), 0
        for seq in sequence:

            for s in sequence[seq]:
                rplist.append(s[1])
                goaldict[s[0]] = i
                if int(s[0]) in self.extra2goal:  # TODO 目前额外部分是直接找最大的意图，而不是找叶子节点
                    for goal in self.extra2goal[int(s[0])]:
                        goaldict[str(goal)] = i
                rpdict[s[1]] = i
                i += 1
        print("goaldict: ", goaldict)
        print("rpdict: ", rpdict)
        # self.search(0, 0, sequence, 0)
        # 下面处理约束
        cons = collections.OrderedDict()
        consname = collections.OrderedDict()
        units = collections.OrderedDict()
        restricts = webdata["restricts"]
        enumlist = []  # 存储枚举型约束
        for restrict in restricts:
            ress = restrict["restricts"]
            goalId = restrict["goalId"]
            for res in ress:
                key = res["key"]
                unit = res["unit"]
                valuetype = res["valueType"]
                if valuetype == "region":
                    # if (valuetype == "region") and (not re.search("数量", key)):  # test
                    goalids = restrict["restrictedGoalIds"]
                    flag = False
                    for goalid in goalids:
                        if str(goalid) in goaldict:
                            flag = True
                            break
                    if flag:
                        if key not in cons:
                            units[key] = unit
                            cons[key] = [[0 for _ in range(len(rplist) + 2)], [0 for _ in range(len(rplist) + 2)]]
                            consname[key] = [self.goal2name[goalId], self.goal2name[goalId]]
                        else:  # TODO sigma(x) > n  x个值 1个符号位 n是数值 现在只有加法
                            cons[key].append([0 for _ in range(len(rplist) + 2)])
                            cons[key].append([0 for _ in range(len(rplist) + 2)])
                            consname[key].append(self.goal2name[goalId])
                            consname[key].append(self.goal2name[goalId])
                        for goalid in goalids:
                            if str(goalid) in goaldict:
                                cons[key][-2][int(goaldict[str(goalid)])] = 1
                                cons[key][-1][int(goaldict[str(goalid)])] = 1
                        cons[key][-2][-1] = res["minValue"]  # test
                        cons[key][-2][-2] = 0
                        cons[key][-1][-1] = res["maxValue"]
                        cons[key][-1][-2] = 1
                    else:  # TODO 这里和上面重复了，需要改一下
                        rpid = self.goal2rp[goalids[0]]
                        if key not in cons:
                            units[key] = unit
                            cons[key] = [[0 for _ in range(len(rplist) + 2)], [0 for _ in range(len(rplist) + 2)]]
                            consname[key] = [self.goal2name[goalId], self.goal2name[goalId]]
                        else:
                            cons[key].append([0 for _ in range(len(rplist) + 2)])
                            cons[key].append([0 for _ in range(len(rplist) + 2)])
                            consname[key].append(self.goal2name[goalId])
                            consname[key].append(self.goal2name[goalId])
                        cons[key][-2][int(rpdict[str(rpid)])] = 1
                        cons[key][-1][int(rpdict[str(rpid)])] = 1
                        cons[key][-2][-1] = res["minValue"]  # test
                        cons[key][-2][-2] = 0
                        cons[key][-1][-1] = res["maxValue"]
                        cons[key][-1][-2] = 1
                elif valuetype == "enum":  # TODO 处理枚举型
                    goalids = restrict["restrictedGoalIds"]
                    l = [0 for _ in range(len(rplist))]
                    flag = False
                    for goalid in goalids:
                        if str(goalid) in goaldict:
                            l[int(goaldict[str(goalid)])] = 1
                            flag = True
                    if not flag:
                        rpid = self.goal2rp[goalids[0]]
                        l[int(rpdict[str(rpid)])] = 1
                    enumlist.append({
                        "goalname": self.goal2name[goalId],
                        "constraintname": key,
                        "value": res["value"],
                        "rpid": l
                    })
        # print("consname: ", consname)
        # print("goal2name: ", self.goal2name)
        # print("units: ", units)
        # print("enumlist: ", enumlist)
        # return self.data_analy, self.constraint_dict, self.goalid_rpid, sequence
        return constraint_list, self.goalid_rpid, sequence, rplist, list(cons.values()), list(cons.keys()), \
               list(consname.values()), self.goal2name, units, enumlist


def find_md(rp, context, strategy, pos=0):
    mmurl = url[pos]["rpsprecord"]  # TODO url

    postdata = json.dumps({
        "rpId": rp,
        "context": str(context)
    })
    # if pos == 0:  # 查偶对表
    r = requests.post(mmurl, data=postdata,
                      headers={"content-type": "application/json"})
    # else:
    #     r = requests.get(mmurl + "?rpid=" + str(rp) + "&context=" + str(context))
    r = json.loads(r.text)
    print(r)
    for mm in r:
        if "rpId" not in mm:
            mm["rpId"] = mm["rp_id"]
            mm["spId"] = mm["sp_id"]
    r.sort(key=lambda x: x["p"])
    topk = strategy["topk"]
    threshold = strategy["threshold"]
    r_topk = [i for i in r if i["p"] > float(threshold)]
    if len(r_topk) == 0:
        r_topk = r
    if topk > len(r_topk):
        return r_topk
    else:
        return r_topk[:topk]


def selectservicename(name, pos, service=0):
    p = {
        "field": name
    }
    p = json.dumps(p)

    names, conss = selectservice(p, pos, service=service)
    return names, conss


def selectservice(p, pos, service=0):
    ssurl = url[pos]["selectservice"]
    r = requests.post(ssurl, data=p,
                      headers={"content-type": "application/json", 'Connection': 'close'})

    names = []
    conss = []

    x = str(r.text).replace("'", '"')
    x = x.replace('YUAN"', "YUAN'")
    x = x.replace('Let"', "Let'")
    x = json.loads(x)
    if len(x) == 0 and service == 1:
        r = requests.post(url[2]["selectservice"], data=p,
                          headers={"content-type": "application/json", 'Connection': 'close'})
        x = str(r.text).replace("'", '"')
        x = x.replace('YUAN"', "YUAN'")
        x = x.replace('Let"', "Let'")
        x = json.loads(x)

    for data in x:
        names.append(data["sname"])
        conss.append(json.loads(data["cons"], strict=False))
    return names, conss


def make_sequence(rplist, splist, mdlist, constraint_list, sequence, mapped_splist, pos=0):
    sp_list = []
    md_list = []
    splist_used = dict()  # 使用次数
    for i in range(len(mapped_splist)):
        # 匹配结束后找到对应服务模式ID
        if not re.search("extra", rplist[i]):
            if splist[i][mapped_splist[i]] in splist_used:
                splist_used[splist[i][mapped_splist[i]]] += 1
            else:
                splist_used[splist[i][mapped_splist[i]]] = 1
            if splist_used[splist[i][mapped_splist[i]]] <= 9:
                sp_list.append(splist[i][mapped_splist[i]] + "0" + str(splist_used[splist[i][mapped_splist[i]]]))
                md_list.append(mdlist[i][mapped_splist[i]])
            else:
                sp_list.append(splist[i][mapped_splist[i]] + str(splist_used[splist[i][mapped_splist[i]]]))
                md_list.append(mdlist[i][mapped_splist[i]])
        else:
            sp_list.append(splist[i][mapped_splist[i]])
            md_list.append(mdlist[i][mapped_splist[i]])

    # 生成匹配结果
    matched_answer = dict()
    md_answer = dict()  # 匹配度结果
    s = 0
    for i in range(len(rplist)):
        if not re.search("extra", rplist[i]):
            matched_answer[str(constraint_list[i])] = sp_list[i]
            md_answer[str(constraint_list[i])] = md_list[i]
        else:
            name = rplist[i].split(":")[1]
            id = splist[i][mapped_splist[i]]
            # id = rplist[i].split(":")[2]
            if s <= 9:
                matched_answer[str(constraint_list[i])] = "service" + "-" + name + "-" + id + "-0" + str(s)
            else:
                matched_answer[str(constraint_list[i])] = "service" + "-" + name + "-" + id + "-" + str(s)
            md_answer[str(constraint_list[i])] = md_list[i]
            s += 1

    # 这里确定流程 使用sequence 建一张顺序表
    seq_dict = collections.OrderedDict()
    # 顺序表中索引对应的sp
    seq_index2sp_list = []
    for seq in sequence:
        for s in sequence[seq]:
            if not re.search("service", matched_answer[s[0]]):
                spid = matched_answer[s[0]][:-2]
                postdata = {
                    "spid": spid
                }

            else:
                # 查询服务先后顺序
                spid = matched_answer[s[0]].split("-")[2]
                postdata = {
                    "spid": spid
                }
            seq_index2sp_list.append(matched_answer[s[0]])
            searchssequrl = url[pos]["searchsseq"]
            # if pos == 0:
            #     r = requests.post(searchssequrl, data=json.dumps(postdata),
            #                       headers={"content-type": "application/json"})
            # else:
            #     r = requests.post(searchssequrl, data=json.dumps(postdata),
            #                       headers={"content-type": "application/json"})
            # print(r.text)

            # seq_dict[matched_answer[s[0]]] = json.loads(r.text)
            seq_dict[matched_answer[s[0]]] = json.loads(str([]))

    x, sequence = matching.partial_order(seq_dict, seq_index2sp_list, matched_answer, sequence)

    return x, sequence, matched_answer, md_answer


def trys(webdata, pos, service=0):
    if "strategy" not in webdata:
        strategy = {
            "topk": 10,
            "threshold": 0.1,
            "optimization": "人工蜂群算法",
            "k": 10
        }
    else:
        strategy = webdata["strategy"]
    if "contexts" not in webdata:
        webdata["contexts"] = dict()
    i = 0
    context = str(webdata["contexts"])

    x = Analy(context, strategy, pos)
    constraint_list, goalid_rpid, sequence, rplist, cons, constraint_name, consname, goal2name, \
    units, enumlist = x.analy(webdata, service=service)
    # print("constraint_list: ", constraint_list)
    # print("goalid_rpid: ", goalid_rpid)
    # print("sequence: ", sequence)
    score = webdata["targetTree"]["goal"]["optTargets"]
    if len(score) == 0:
        score = [{
            "name": "用户评分",
            "weight": 1
        }]
    score.sort(key=lambda x: (x["weight"]))
    score_maxormin = {
        "用户评分": [1, "", "+", "+"],
        "好评率": [1, "", "+", "+"],
        "价格": [-1, "元", "+", "+"],
        "执行时间": [-1, "秒", "+", "max"],
        "最长响应时间": [-1, "秒", "+", "max"],
        "可靠度": [1, "", "*", "min"]
    }

    score_names = [i["name"] for i in score]
    score_calc_method = [[score_maxormin[i["name"]][2], score_maxormin[i["name"]][3]] for i in score]  # 计算方式
    # 权重 TODO 权重归一化方式可能还有问题 处理办法：加法 算上几个就除几个，然后再乘权值 乘法 乘完再乘权值
    # score_weights = [score_maxormin[i["name"]][0] * i["weight"] for i in score]
    score_weights = [score_maxormin[i["name"]][0] * math.pow(100, -i["weight"] + 1) for i in score]

    # 寻找与需求模式相对应的服务模式 并查询指标
    # for i in range(len(constraint_name)):
    #     if constraint_name[i] == "门票" or constraint_name[i] == "人均消费":
    #         constraint_name[i] = "价格"
    splist = []
    mdlist = []  # 匹配度
    values = [[] for _ in range(len(score_names))]
    spconstraint = [[] for _ in range(len(constraint_name))]
    splist_quality = [[] for _ in range(len(score_names))]

    # print(rplist)

    def add_cons(isSP=False):
        for sn, cons in zip(sns, conss):
            flag = False
            for enum in enumlist:
                if enum["rpid"][j] == 1:
                    if enum["constraintname"] == "源领域":
                        continue
                    if enum["constraintname"] not in cons:
                        flag = True
                        break
                    elif isinstance(cons[enum["constraintname"]], list):
                        if enum["value"] not in cons[enum["constraintname"]]:
                            flag = True
                            break
                    else:
                        if enum["value"] != cons[enum["constraintname"]]:
                            flag = True
                            break
            if not flag:
                if not isSP:
                    splist[-1].append(sn)
                    mdlist[-1].append(0)
                for i in range(len(constraint_name)):
                    if (constraint_name[i] in cons) and (cons[constraint_name[i]] is not None):
                        if re.search("-", str(cons[constraint_name[i]])):
                            x = cons[constraint_name[i]].split("-")[1]
                            if re.search("小时", x):
                                x = float(x.split("小时")[0])
                            else:
                                x = float(x.split("天")[0]) * 24
                        else:
                            x = cons[constraint_name[i]]
                            if re.search("小时", str(x)):
                                x = float(x.split("小时")[0])
                            elif re.search("天", str(x)):
                                x = float(x.split("天")[0]) * 24
                            x = float(x)
                        spconstraint[i][-1].append(x)
                    else:
                        spconstraint[i][-1].append(0.0)

                for i in range(len(score_names)):
                    hehe = False
                    if score_names[i] == "价格":
                        names = ["人均消费", "价格", "门票"]
                    else:
                        names = ["评分"]
                    for name in names:
                        if (name in cons) and (cons[name] is not None):
                            x = float(cons[name])
                            splist_quality[i][-1].append(x)
                            values[i].append(x)
                            hehe = True
                            break
                    if not hehe:
                        splist_quality[i][-1].append(0.0)
                        values[i].append(0.0)

    tim = time.time()
    for j in range(len(rplist)):  # TODO 这里加单个服务 目前已经有了
        if not re.search('extra', rplist[j]) and not re.search('Gateway', rplist[j]):

            splist.append([])
            mdlist.append([])

            r = find_md(rplist[j], context, strategy, pos)
            sns = []
            conss = []
            for dic in r:
                splist[-1].append(dic["spId"])
                mdlist[-1].append(dic["p"])
                if pos == 1:  # pos1将中心偶对表和本地服务分开
                    pos1 = 2  # 读中心service库
                else:
                    pos1 = pos
                p = {
                    "sname": str(dic["spId"])
                }
                p = json.dumps(p)
                sn, con = selectservice(p, pos1, service)  # 查询指标（服务模式/服务都可以查
                sns.append(sn[0])
                conss.append(con[0])

            for i in range(len(constraint_name)):
                spconstraint[i].append([])
            for i in range(len(score_names)):
                splist_quality[i].append([])
            add_cons(True)
        else:
            splist.append([])
            mdlist.append([])
            for i in range(len(constraint_name)):
                spconstraint[i].append([])
            for i in range(len(score_names)):
                splist_quality[i].append([])
            if (rplist[j].split(":")[1] == "地铁") or (rplist[j].split(":")[1] == "出租"):
                splist[-1].append(rplist[j].split(":")[1])
                mdlist[-1].append(0)
                for i in range(len(constraint_name)):
                    spconstraint[i][-1].append(0.0)
                for i in range(len(score_names)):
                    splist_quality[i][-1].append(0.0)
                    values[i].append(0.0)
            else:
                sns, conss = selectservicename(rplist[j].split(":")[1], pos, service)
                add_cons()

    # print(splist)
    diminsion = len(splist_quality[0])
    if service == 1:
        for i in range(len(splist)):
            if len(splist[i]) == 0:
                return webdata["extra"][i], [], score_maxormin, score_names, score, strategy, rplist, splist, mdlist, constraint_list, diminsion, enumlist, cons, consname, spconstraint, units, constraint_name, goal2name, sequence

    for i in range(len(score_names)):
        max_value = max(values[i])
        if max_value != 0:
            score_weights[i] = score_weights[i] / max_value
    print("splist: ", splist)
    print("splist_quality: ", splist_quality)
    print(spconstraint)
    # 匹配算法
    x = ABC(splist_quality, cons, spconstraint, score_weights, score_calc_method, sequence, rplist, splist, mdlist,
            constraint_list, pos)


    # 取得是splist中的哪一个sp
    mapped_scores, mapped_splists = x.start()

    print("mapped_scores: ", mapped_scores)
    print("mapped_splists: ", mapped_splists)

    return mapped_scores, mapped_splists, score_maxormin, score_names, score, strategy, rplist, splist, mdlist, constraint_list, diminsion, enumlist, cons, consname, spconstraint, units, constraint_name, goal2name, sequence


@require_http_methods(["POST"])
def expSemi(request):
    """
    :param request: pos=0: 本地偶对表，本地服务
                    pos=1: 中心偶对表，本地服务
                    pos=2: 中心偶对表，中心服务
    :return:
    """
    webdata = request.body
    webdata = json.loads(webdata.decode())
    print(webdata)

    requireId = webdata["requireId"]
    solutionId = webdata["requireId"]
    pos = webdata["pos"]
    if "requireRootName" not in webdata:
        requireRootName = "健康养老"
    else:
        requireRootName = webdata["requireRootName"]
    if len(webdata["success"]) == 0:
        goal = webdata["targetTree"]
        restricts = []
        extra = []
        success = []
        for child in goal["children"]:
            goal_id = child["goal"]["goalId"]
            restricts.append({
                "restricts": child["goal"]["restricts"],
                "goalId": goal_id,
                "restrictedRpIds": [],
                "restrictedGoalIds": [goal_id]
            })
            extra.append(child)

        postdata = {
            "restricts": restricts,
            "success": success,
            "extra": extra,
            "contexts": dict(),
            "targetTree": goal,
            "requireRootName": goal["goal"]["content"],
            "solutionId": requireId,
            "requireId": requireId
        }
        webdata = postdata

    response = dict()
    # mapped_scores, mapped_splists, score_maxormin, score_names, score, strategy, rplist, splist, mdlist, \
    # constraint_list, diminsion, enumlist, cons, consname, spconstraint, units, constraint_name, goal2name, \
    # sequence = trys(webdata, pos)
    try:
        mapped_scores, mapped_splists, score_maxormin, score_names, score, strategy, rplist, splist, mdlist, \
        constraint_list, diminsion, enumlist, cons, consname, spconstraint, units, constraint_name, goal2name, \
        sequence = trys(webdata, pos)

        selectsp = url[pos]["selectsp"]     # 查服务模式

    except Exception as e:
        response['msg'] = "没有合适的服务方案"
        response['requireId'] = requireId
        response['solutionId'] = solutionId
        response['pos'] = pos
        return JsonResponse(response)

    if not mapped_scores:
        response['msg'] = "没有合适的服务方案"
        response['requireId'] = requireId
        response['solutionId'] = solutionId
        response['pos'] = pos
        return JsonResponse(response)

    # TODO k个方案排序
    data = [(splist, score) for splist, score in zip(mapped_splists, mapped_scores)]
    print("data: ", data)
    data.sort(key=lambda x: ([score_maxormin[score[i]["name"]][0] * x[1][i] for i in range(len(x[1]))]), reverse=True)
    mapped_scores = [score for splist, score in data]
    mapped_splists = [splist for splist, score in data]

    # print("mapped_scores: ", mapped_scores)
    # print("mapped_splists: ", mapped_splists)
    # 生成k个方案
    if "k" in strategy:
        k = strategy["k"]
    else:
        k = 5

    if len(mapped_splists) > k:
        mapped_splists = mapped_splists[:k]
        mapped_scores = mapped_scores[:k]

    save = str(time.time())
    num = ord('a')
    matched_answers = []
    for l in range(len(mapped_splists)):
        mapped_splist = mapped_splists[l]

        mapped_score = [{
            "name": score_names[i],
            "score": format(mapped_scores[l][i], ".2f") + score_maxormin[score_names[i]][1]
        } for i in range(len(score_names))]

        # print("cons: ", cons)
        # print("spconstraint_name: ", constraint_name)
        # print("spconstraint: ", spconstraint)
        # print("mapped_splist: ", mapped_splist)
        # print("consname", consname)

        save_path = save + chr(num)
        x, sequence, matched_answer, md_answer = make_sequence(rplist, splist, mdlist, constraint_list,
                                                               sequence, mapped_splist, pos)

        def constraint_judge(cons, x):
            a = []
            if len(spconstraint) == 0:
                return a
            for i in range(len(cons)):
                a.append([])
                y = []
                for j in range(len(x)):
                    # 第i个约束名称，第j个需求模式对应的第x[j]个服务模式的值
                    y.append(spconstraint[i][j][x[j]])
                for constraint in cons[i]:
                    a[-1].append(np.dot(y, constraint[:diminsion]))
            return a

        answer_cons_list = []  # 记录匹配结果中的list数据
        dicset = set()  # 去重
        for dic in enumlist:
            rpid = dic["rpid"]
            constarintname = dic["constraintname"]
            for i in range(len(rpid)):
                if rpid[i] == 1:
                    selectscon = url[pos]["selectscon"]  # 查指标
                    postdata = json.dumps({
                        "sid": splist[i][mapped_splist[i]],
                        "name": constarintname
                    })
                    r = requests.post(selectscon, data=postdata,
                                      headers={"content-type": "application/json"})
                    if len(r.text) > 0:
                        r = json.loads(r.text)
                        print("target: ", r["target"])
                        if int(r["target"]) == 0:
                            r["target"] = "奔驰"
                        else:
                            r["target"] = "宝马"
                        dic["value"] = r["target"]
                    if str(dic) not in dicset:
                        dicset.add(str(dic))
                        answer_cons_list.append(dic)

        # 范围数据加入dicset
        a = constraint_judge(cons, mapped_splist)
        for i in range(len(a)):
            for j in range(len(a[i])):
                if a[i][j] == int(a[i][j]):
                    a[i][j] = int(a[i][j])
                dic = {
                    "goalname": consname[i][j],
                    "constraintname": constraint_name[i],
                    "value": str(a[i][j]) + units[constraint_name[i]],
                }
                if str(dic) not in dicset:
                    dicset.add(str(dic))
                    answer_cons_list.append(dic)
        print("answer_cons_list: ", answer_cons_list)

        # 保存匹配详情
        goal2spname = []
        for key, value in matched_answer.items():
            if not re.search("service", value):
                r = requests.get(selectsp + value[:-2])
                r = json.loads(r.text)
                if "spName" not in r:
                    r["spName"] = r["sp_name"]
                dic = {
                    "goalname": goal2name[int(key)],
                    "spname": r["spName"],
                    "md": md_answer[key]
                }
                matched_answer[key] = r["spName"]
            else:
                dic = {
                    "goalname": goal2name[int(key)],
                    "spname": value.split("-")[1],
                    "md": 0
                }
            goal2spname.append(dic)

        print("goal2spname: ", goal2spname)
        postdata = {
            "sid": requireId,
            "srpsp": str(matched_answer),
            "srpspname": str(goal2spname),
            "cons": str(answer_cons_list),
            "score": str(mapped_score)
        }
        print("insertsolution", postdata)
        r = requests.post(url[pos]["insertsolution"], data=json.dumps(postdata),
                          headers={"content-type": "application/json"})
        print("insertsolution", r.text)

        response['msg'] = "success"
        matched_answer["cons"] = answer_cons_list
        matched_answer["score"] = mapped_score
        matched_answers.append(matched_answer)
        num += 1

    response['savepath'] = save
    response['answer'] = matched_answers
    response['pos'] = pos
    response['error_num'] = 0
    print(response)

    return JsonResponse(response)


def getrequest(webdata, pos):

    requireId = webdata["requireId"]
    solutionId = webdata["solutionId"]

    response = dict()

    try:
        mapped_scores, mapped_splists, score_maxormin, score_names, score, strategy, rplist, splist, mdlist, \
        constraint_list, diminsion, enumlist, cons, consname, spconstraint, units, constraint_name, goal2name, \
        sequence = trys(webdata, pos, service=1)

        selectscon = url[pos]["selectscon"]  # 查指标
        selectsp = url[pos]["selectsp"]  # 查服务模式

    except Exception as e:
        response['msg'] = "没有合适的服务方案"
        response['requireId'] = requireId
        response['solutionId'] = solutionId
        return response, [], []

    if not mapped_splists:
        response['msg'] = mapped_scores
        response["Msg"] = "没有合适的服务方案"
        response['requireId'] = requireId
        response['solutionId'] = solutionId
        return response, [], []

    # TODO k个方案排序
    data = [(splist, score) for splist, score in zip(mapped_splists, mapped_scores)]
    print("data: ", data)
    data.sort(key=lambda x: ([score_maxormin[score[i]["name"]][0] * x[1][i] for i in range(len(x[1]))]), reverse=True)
    mapped_scores = [score for splist, score in data]
    mapped_splists = [splist for splist, score in data]

    print("mapped_scores: ", mapped_scores)
    print("mapped_splists: ", mapped_splists)
    # 生成k个方案
    if "k" in strategy:
        k = strategy["k"]
    else:
        k = 5

    if len(mapped_splists) > k:
        mapped_splists = mapped_splists[:k]
        mapped_scores = mapped_scores[:k]

    save = str(time.time())
    num = ord('a')
    matched_answers = []
    for l in range(len(mapped_splists)):
        mapped_splist = mapped_splists[l]

        mapped_score = [{
            "name": score_names[i],
            "score": format(mapped_scores[l][i], ".2f") + score_maxormin[score_names[i]][1]
        } for i in range(len(score_names))]

        save_path = save + chr(num)
        x, sequence, matched_answer, md_answer = make_sequence(rplist, splist, mdlist, constraint_list,
                                                               sequence, mapped_splist, pos)

        def constraint_judge(cons, x):
            a = []
            if len(spconstraint) == 0:
                return a
            for i in range(len(cons)):
                a.append([])
                y = []
                for j in range(len(x)):
                    # 第i个约束名称，第j个需求模式对应的第x[j]个服务模式的值
                    y.append(spconstraint[i][j][x[j]])
                for constraint in cons[i]:
                    a[-1].append(np.dot(y, constraint[:diminsion]))
            return a

        answer_cons_list = []  # 记录匹配结果中的list数据
        dicset = set()  # 去重
        for dic in enumlist:
            rpid = dic["rpid"]
            constarintname = dic["constraintname"]
            for i in range(len(rpid)):
                if rpid[i] == 1:
                    postdata = json.dumps({
                        "sid": splist[i][mapped_splist[i]],
                        "name": constarintname
                    })
                    r = requests.post(selectscon, data=postdata,
                                      headers={"content-type": "application/json"})
                    if len(r.text) > 0:
                        r = json.loads(r.text)
                        print("target: ", r["target"])
                        if int(r["target"]) == 0:
                            r["target"] = "奔驰"
                        else:
                            r["target"] = "宝马"
                        dic["value"] = r["target"]
                    if str(dic) not in dicset:
                        dicset.add(str(dic))
                        answer_cons_list.append(dic)

        # 范围数据加入dicset
        a = constraint_judge(cons, mapped_splist)
        for i in range(len(a)):
            for j in range(len(a[i])):
                if a[i][j] == int(a[i][j]):
                    a[i][j] = int(a[i][j])
                dic = {
                    "goalname": consname[i][j],
                    "constraintname": constraint_name[i],
                    "value": str(a[i][j]) + units[constraint_name[i]],
                }
                if str(dic) not in dicset:
                    dicset.add(str(dic))
                    answer_cons_list.append(dic)
        print("answer_cons_list: ", answer_cons_list)

        # 保存匹配详情
        goal2spname = []
        for key, value in matched_answer.items():
            if not re.search("service", value):
                r = requests.get(selectsp + value[:-2])
                r = json.loads(r.text)
                if "spName" not in r:
                    r["spName"] = r["sp_name"]
                dic = {
                    "goalname": goal2name[int(key)],
                    "spname": r["spName"],
                    "md": md_answer[key]
                }
            else:
                dic = {
                    "goalname": goal2name[int(key)],
                    "spname": value.split("-")[1],
                    "md": 0
                }
            goal2spname.append(dic)

        print("goal2spname: ", goal2spname)
        postdata = {
            "sid": requireId,
            "srpsp": str(matched_answer),
            # "srpspname": str(goal2spname),
            "cons": str(answer_cons_list),
            "score": str(mapped_score),
            "srpspname": "1"
        }
        print("insertsolution", postdata)
        r = requests.post(url[pos]["insertsolution"], data=json.dumps(postdata),
                          headers={"content-type": "application/json"})
        print("insertsolution", r.text)

        response['msg'] = str(r.text)
        matched_answer["cons"] = answer_cons_list
        matched_answer["score"] = mapped_score
        matched_answers.append(matched_answer)
        num += 1

    response['savepath'] = save
    response['answer'] = matched_answers
    response['error_num'] = 0
    return response, mapped_scores, mapped_splists


@require_http_methods(["POST"])
def prepareSemi(request):
    webdata = request.body
    webdata = json.loads(webdata.decode())
    print(webdata)
    goal = webdata
    restricts = []
    success = []
    extra = []

    for child in goal["children"]:
        goal_id = child["goal"]["goalId"]
        restricts.append({
            "restricts": child["goal"]["restricts"],
            "goalId": goal_id,
            "restrictedRpIds": [],
            "restrictedGoalIds": [goal_id]
        })
        extra.append(child)

    postdata = {
        "restricts": restricts,
        "success": success,
        "extra": extra,
        "contexts": goal["contexts"],
        "targetTree": goal,
        "requireRootName": goal["goal"]["content"],
        "solutionId": 0,
        "requireId": goal["goal"]["requireId"],
        "strategy": {
            "threshold": 0.1,
            "topk": 10,
            "k": 1,
            "optimization": "人工蜂群算法"
        }
    }
    response = dict()
    solution, mapped_score, mapped_splist = getrequest(postdata, 0)
    if len(mapped_score) == 0:
        solution, mapped_score, mapped_splist = getrequest(postdata, 2)
    # try:
    response['answer'] = solution
    response['error_num'] = 0
    # except Exception as e:
    #     print(e)
    #     solution = {
    #         "answer": str(e)
    #     }
    solution["requireId"] = goal["goal"]["requireId"]
    print(response)
    return JsonResponse(response)
