import time
from django.shortcuts import render
from django.views.decorators.http import require_http_methods
from django.http import JsonResponse
from django.http import HttpResponse
from xml.dom.minidom import parseString
import json
import os
import html
import requests
import re
import numpy as np
import collections
from operator import itemgetter
import random
import math
from itertools import groupby

# from PIL import Image

from . import database
from .models import PageView
from . import matchingmatrix, matching, nouse
from . import optimization
from project import settings


# Create your views here.


class Analy:
    def __init__(self, context, strategy, pos="node"):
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
        """
        为意图树的所有节点生成goalId-content映射
        :param tree: 意图树
        :return:
        """
        goal = tree["goal"]
        goalId = goal["goalId"]
        content = goal["content"]
        self.goal2name[goalId] = content
        children = tree["children"]
        for child in children:
            self.getgoalname(child)

    def searchgoalid(self, rpid, tree):
        """
        为一个rp的意图树所有节点做goalId-rpId映射
        :param rpid: rp的id
        :param tree: rp的意图树
        :return:
        """
        goal = tree["goal"]
        goalId = goal["goalId"]
        self.goal2rp[goalId] = rpid
        children = tree["children"]
        for child in children:
            self.searchgoalid(rpid, child)

    def getgoal2rp(self, success_matched):
        for suc in success_matched:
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
        """
        ？
        :param extra: 没匹配到sp的部分
        :return:
        """
        for ext in extra:
            goalId = ext["goal"]["goalId"]
            children = ext["children"]
            self.extra2goal[goalId] = []
            for child in children:
                self.searchextraid(goalId, child)

    def analy(self, webdata):
        """
        解析传进来的意图树匹配rp信息，每个需求模式从关联矩阵中获取对应情境下的信息
        :param webdata:
        :return:
        """
        success_matched = webdata["success"]  # 匹配成功的部分 是个列表 每个元素包含一个rp和对应的goals（List<Require>虽然是意图森林，但是一般是树，包含一个）
        extra = webdata["extra"]  # 未匹配到的部分 List<Require>
        constraint_list = []
        sequence = collections.OrderedDict()
        sequence[0] = []
        tree = webdata["targetTree"]  # 原始意图树
        # after = dict()
        for matched_goal in success_matched:
            rp = matched_goal["rps"]
            # goals
            goals = matched_goal["goals"]
            rp_info = rp["info"]
            rp_id = rp_info["rpId"]
            rpsp_list = matchingmatrix.find_md(rp_id, self.context, self.strategy, self.pos)

            if len(rpsp_list) == 0:  # 没有对应服务模式的情况 TODO 将需求模式打散变成单个意图 已经实现完了 还没有测试
                for goal in goals:
                    extra.append(goal)
            else:  # 处理after约束 todo gym；sequence里面填的什么没看到
                goalId = matched_goal["goals"][0]["goal"]["goalId"]  # 需求模式的root goal id TODO 还没处理森林的情况
                print(goalId)
                constraint_list.append(goalId)
                self.goalid_rpid[str(goalId)] = str(rp_id)
                rp_data = rp["data"]
                after = False
                # rp里面的约束 todo gym：处理after约束还没测试 也没看
                for data in rp_data:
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
                # 和需求模式匹配成功的意图树部分 goal里面的约束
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
        self.getgoal2rp(success_matched)
        self.getextra2goal(extra)

        for extra_goal in extra:
            goalId = extra_goal["goal"]["goalId"]
            constraint_list.append(goalId)
            restricts = extra_goal["goal"]["restricts"]
            content = extra_goal["goal"]["content"]
            # TODO 这里查询对应服务
            after = False
            for restrict in restricts:
                if restrict["valueType"] == "after":
                    if int(restrict["minValue"]) in sequence:
                        sequence[int(restrict["minValue"])].append(
                            [str(goalId), "extra:" + extra_goal["goal"]["content"], restrict["unit"], False])
                    else:
                        sequence[int(restrict["minValue"])] = [
                            [str(goalId), "extra:" + extra_goal["goal"]["content"], restrict["unit"], False]]
                    after = True
            if not after:
                sequence[0].append([str(goalId), "extra:" + extra_goal["goal"]["content"], 0, False])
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
        # 下面处理约束 todo gym：还没看
        cons = collections.OrderedDict()# 存储范围型约束，每个key对应两个数组，rp数量（存对应哪个rp）+两位，前面数组倒数第二位0表示是minvalue、最后一位表示最小值数，后面数组倒数第二位1表示是maxvalue、最后一位表示最大值数。例如OrderedDict([('花费', [[0, 1, 0, 0, 0, 0], [0, 1, 0, 0, 1, 2000]])])
        consname = collections.OrderedDict()# 例如 OrderedDict([('花费', ['护工服务', '护工服务'])])
        units = collections.OrderedDict() # 例如 OrderedDict([('花费', '元')])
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
                        if str(goalid) in goaldict: # 约束在某个和rp匹配的根上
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
                        if str(goalid) in goaldict: # 约束在某个和rp匹配的根上
                            l[int(goaldict[str(goalid)])] = 1
                            flag = True
                    if not flag:
                        rpid = self.goal2rp[goalids[0]]  # 不在rp根上，但是也让约束在rp上
                        l[int(rpdict[str(rpid)])] = 1
                    enumlist.append({
                        "goalname": self.goal2name[goalId],
                        "constraintname": key,
                        "value": res["value"],
                        "rpid": l
                    })
        print("consname: ", consname)
        print("goal2name: ", self.goal2name)
        print("units: ", units)
        print("enumlist: ", enumlist)
        # return self.data_analy, self.constraint_dict, self.goalid_rpid, sequence
        return constraint_list, self.goalid_rpid, sequence, rplist, list(cons.values()), list(cons.keys()), \
               list(consname.values()), self.goal2name, units, enumlist


def index(request):
    hostname = os.getenv('HOSTNAME', 'unknown')
    PageView.objects.create(hostname=hostname)

    return render(request, 'welcome/index.html', {
        'hostname': hostname,
        'database': database.info(),
        'count': PageView.objects.count()
    })


class ABC:
    def __init__(self, sp_list, cons, spconstraint, score_weights, score_calc_method, sequence, rplist, splist, mdlist,
                 constraint_list, pos="node"):
        self.SN = 2  # 雇佣蜂的数量
        self.MEN = 5  # 循环次数
        self.limit = 2  # 侦查蜂的产生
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
                y, sequence, matched_answer, md_answer = nouse.make_sequence(self.rplist, self.splist, self.mdlist,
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
            y, sequence, matched_answer, md_answer = nouse.make_sequence(self.rplist, self.splist, self.mdlist,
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


def union1(sp_list):
    sum_gateway = 1
    x = 100
    y = 50
    height_max = 0
    y1 = 0
    y2 = 0
    y_max = 0
    # 服务模式文件的显示大小，x，y，width
    dic = dict()
    # 服务模式文件中的最后一个节点
    end = dict()
    # 每个服务模式的第一个节点和最后一个节点
    sp_first_node = dict()
    sp_end_node = dict()
    # 当前的服务模式属于的Gateway的名字
    stack_gateway = []
    # 编号为i的Gateway每个分支的最后一个节点
    gateway_end = [[] for _ in range(sum_gateway)]
    gateway_end_set = set()
    # 保存前面分支的sequence
    sequences_list = []
    # 保存服务模式bpmn
    save_path = dict()
    i = 0
    branch = False
    branch_start = None
    first_sp = True
    # 确定第一个节点
    first_node = sp_list[0]
    # 避免冲突，修改name
    name = -1
    while i < len(sp_list):
        if sp_list[i].isdigit() or re.search('service', sp_list[i]):
            name += 1
            if not re.search('service', sp_list[i]):
                load_path = requests.get(settings.activiti + "find_model_source?id=" + sp_list[i][:-2])
            else:
                load_path = requests.get(settings.activiti + "find_model_source?id=" + sp_list[i].split('-')[0])
            load_path = load_path.text
            y_min = 1000000
            x_min = 1000000
            height = 0
            width = 0
            doc = parseString(load_path)
            root = doc.documentElement
            processes = root.getElementsByTagName('process')
            diagrams = root.getElementsByTagName('bpmndi:BPMNDiagram')
            plane = diagrams[0].getElementsByTagName('bpmndi:BPMNPlane')
            # 留出空位
            if first_sp:
                x = x + i * 70
            # 将流程转化为子流程
            for process in processes:
                subProcess = doc.createElement('subProcess')
                subProcess.setAttribute('id', sp_list[i])
                subProcess.setAttribute('name', sp_list[i])

                # 找到服务模式的第一个节点与最后一个节点
                startevent = process.getElementsByTagName("startEvent")[0]
                start_id = str(startevent.getAttribute('id'))
                endevent = process.getElementsByTagName("endEvent")[0]
                end_id = str(endevent.getAttribute('id'))
                sequences = process.getElementsByTagName("sequenceFlow")
                for sequence in sequences:
                    if str(sequence.getAttribute("sourceRef")) == start_id:
                        sp_first_node[sp_list[i]] = str(sequence.getAttribute("targetRef")) + sp_list[i][-2:]
                        process.removeChild(sequence)
                        process.removeChild(startevent)
                        break
                for sequence in sequences:
                    if str(sequence.getAttribute("targetRef")) == end_id:
                        sp_end_node[sp_list[i]] = str(sequence.getAttribute("sourceRef")) + sp_list[i][-2:]
                        process.removeChild(sequence)
                        process.removeChild(endevent)
                        break
                # 修改服务name
                servicetasks = process.getElementsByTagName("serviceTask")
                for servicetask in servicetasks:
                    servicetask.setAttribute("name", servicetask.getAttribute("name") + "_" + str(name))
                    # if re.search("service", sp_list[i]):
                    #     extra_name = sp_list[i].split(":")[1]
                    #     extra_id = sp_list[i].split(":")[2]
                    #     servicetask.setAttribute("flowable:formKey", extra_id)
                    #     servicetask.setAttribute("name", extra_name)
                    fields = servicetask.getElementsByTagName('flowable:field')
                    for field in fields:
                        flowable_string = field.getElementsByTagName('flowable:string')[0]
                        task_name = str(flowable_string.firstChild.data)
                        if task_name != "#External":
                            task_name = str(flowable_string.firstChild.data) + "_" + str(name)
                        flowable_string.firstChild.data = task_name
                usertasks = process.getElementsByTagName("userTask")
                for usertask in usertasks:
                    usertask.setAttribute("name", usertask.getAttribute("name") + "_" + str(name))
                    if re.search("service", sp_list[i]):
                        # 这里把servicetask改成usertask了
                        extra_name = sp_list[i].split("-")[1]
                        extra_id = sp_list[i].split("-")[2]
                        usertask.setAttribute("flowable:formKey", extra_id)
                        usertask.setAttribute("name", extra_name)
                    tasklisteners = usertask.getElementsByTagName('flowable:taskListener')
                    for tasklistener in tasklisteners:
                        fields = tasklistener.getElementsByTagName('flowable:field')
                        for field in fields:
                            flowable_string = field.getElementsByTagName('flowable:string')[0]
                            task_name = str(flowable_string.firstChild.data)
                            if task_name != "#External":
                                task_name = str(flowable_string.firstChild.data) + "_" + str(name)
                            flowable_string.firstChild.data = task_name

                # 修改服务id 如果有重复服务模式，不产生冲突
                while process.hasChildNodes():
                    if process.firstChild.nodeType != 3:
                        process.firstChild.setAttribute('id',
                                                        process.firstChild.getAttribute('id') + sp_list[i][-2:])

                        if process.firstChild.hasAttribute('sourceRef'):
                            process.firstChild.setAttribute('sourceRef',
                                                            process.firstChild.getAttribute('sourceRef')
                                                            + sp_list[i][-2:])
                            process.firstChild.setAttribute('targetRef',
                                                            process.firstChild.getAttribute('targetRef')
                                                            + sp_list[i][-2:])
                    subProcess.appendChild(process.firstChild)
                process.appendChild(subProcess)
            shapes = plane[0].getElementsByTagName('bpmndi:BPMNShape')
            edges = plane[0].getElementsByTagName('bpmndi:BPMNEdge')
            for shape in shapes:
                shape.setAttribute('id', shape.getAttribute('id') + sp_list[i][-2:])
                shape.setAttribute('bpmnElement', shape.getAttribute('bpmnElement') + sp_list[i][-2:])
            for edge in edges:
                edge.setAttribute('id', edge.getAttribute('id') + sp_list[i][-2:])
                edge.setAttribute('bpmnElement', edge.getAttribute('bpmnElement') + sp_list[i][-2:])

            # 不同分支间服务模式之间x轴对齐
            if re.search('_next', sp_list[i - 1]):
                x = x - 30

            for shape in shapes:
                bound = shape.getElementsByTagName('omgdc:Bounds')[0]
                y_min = min(y_min, float(bound.getAttribute('y')))
                x_min = min(x_min, float(bound.getAttribute('x')))
            for shape in shapes:
                bound = shape.getElementsByTagName('omgdc:Bounds')[0]
                width = max(width, float(bound.getAttribute('x')) + float(bound.getAttribute('width')))
            if width >= 1100:
                # 如果超出边界 未测试
                x = 10
                y = y_max + 30
                height_max = 0
            width = 0
            for shape in shapes:
                bound = shape.getElementsByTagName('omgdc:Bounds')[0]
                bound.setAttribute('y', str(float(bound.getAttribute('y')) - y_min + y + 10))
                bound.setAttribute('x', str(float(bound.getAttribute('x')) - x_min + x + 10))
            for shape in shapes:
                bound = shape.getElementsByTagName('omgdc:Bounds')[0]
                height = max(height, float(bound.getAttribute('y')) + float(bound.getAttribute('height')))
                width = max(width, float(bound.getAttribute('x')) + float(bound.getAttribute('width')))

            height = height - y + 10
            width = width - x + 10
            if first_sp:
                y1 = height / 2 + y - 15
            height_max = max(height_max, height)
            subProcess_shape = doc.createElement('bpmndi:BPMNShape')
            subProcess_shape.setAttribute('bpmnElement', sp_list[i])
            subProcess_shape.setAttribute('id', 'BPMNShape_' + sp_list[i])
            bound = doc.createElement('omgdc:Bounds')
            bound.setAttribute('height', str(height))
            bound.setAttribute('width', str(width))
            bound.setAttribute('y', str(y))
            print(sp_list[i], x)
            bound.setAttribute('x', str(x))
            subProcess_shape.appendChild(bound)
            plane[0].appendChild(subProcess_shape)
            dic[sp_list[i] + '_x'] = str(x)
            dic[sp_list[i] + '_y'] = str(y + height / 2)
            dic[sp_list[i] + '_width'] = str(x + width)
            x = x + width

            # 设置分支过后的服务模式与节点的sequence
            if branch:
                gateway = branch
                if not branch_start:
                    branch_start = sp_list[i]

                # 设置sequence
                node = doc.createElement('sequenceFlow')
                node.setAttribute('id', gateway + '_to_' + branch_start)
                node.setAttribute('sourceRef', gateway)
                if branch_start.isdigit() or re.search('service', branch_start):
                    node.setAttribute('targetRef', sp_first_node[branch_start])
                else:
                    node.setAttribute('targetRef', branch_start)

                processes[0].appendChild(node)
                plane[0].appendChild(add_sequence(doc, gateway + '_to_' + branch_start,
                                                  dic[gateway + '_width'], dic[gateway + '_y'],
                                                  dic[branch_start + '_x'], dic[branch_start + '_y']))
                branch_start = None
                branch = None

            y_max = max(y_max, y + height)
            # 第一个服务模式前有分支节点
            if first_sp:
                x_ = 70.0
                y_ = float(dic[sp_list[i] + '_y']) - 20.0
                for j in range(i):
                    gateway = sp_list[j][::-1].split('_', 1)[-1][::-1]
                    node = doc.createElement(gateway)
                    node.setAttribute('id', sp_list[j])
                    processes[0].appendChild(node)
                    x_ = x_ + 30
                    node = doc.createElement('bpmndi:BPMNShape')
                    node.setAttribute('bpmnElement', sp_list[j])
                    node.setAttribute('id', 'BPMNShape_' + sp_list[j])
                    bound = doc.createElement('omgdc:Bounds')
                    bound.setAttribute('height', '40.0')
                    bound.setAttribute('width', '40.0')
                    bound.setAttribute('y', str(y_))
                    bound.setAttribute('x', str(x_))
                    node.appendChild(bound)
                    plane[0].appendChild(node)
                    x_ = x_ + 40
                    stack_gateway.append(sp_list[j])
                    # 设置sequence
                    node = doc.createElement('sequenceFlow')
                    if j == i - 1:
                        # 连接到first_node
                        node.setAttribute('id', sp_list[j] + '_to_' + sp_list[j + 1])
                        node.setAttribute('sourceRef', sp_list[j])
                        node.setAttribute('targetRef', sp_first_node[sp_list[j + 1]])
                        processes[0].appendChild(node)
                        plane[0].appendChild(add_sequence(doc, sp_list[j] + '_to_' + sp_list[j + 1],
                                                          str(x_), str(y_),
                                                          str(x_ + 30), str(y_)))
                    else:
                        node.setAttribute('id', sp_list[j] + '_to_' + sp_list[j + 1])
                        node.setAttribute('sourceRef', sp_list[j])
                        node.setAttribute('targetRef', sp_list[j + 1])
                        processes[0].appendChild(node)
                        plane[0].appendChild(add_sequence(doc, sp_list[j] + '_to_' + sp_list[j + 1],
                                                          str(x_), str(y_),
                                                          str(x_ + 30), str(y_)))
                    # 位置有问题
                    dic[sp_list[j] + '_x'] = str(x_)
                    dic[sp_list[j] + '_y'] = str(y_)
                    dic[sp_list[j] + '_width'] = str(x_ + 30)

            sp = sp_list[i]
            # 设置分支/合并节点的位置
            while (i + 1 < len(sp_list)) and (not sp_list[i + 1].isdigit()) \
                    and (not re.search('service', sp_list[i + 1])):
                i += 1
                if not re.search('_next', sp_list[i]) and not re.search('inclusiveGateway', sp_list[i]) \
                        and not re.search('_end', sp_list[i]):
                    # 如果上一个信息是分支信息
                    if re.search('_next', sp_list[i - 1]):
                        branch_start = sp_list[i]
                    # 分支节点设置
                    gateway = sp_list[i][::-1].split('_', 1)[-1][::-1]
                    node = doc.createElement(gateway)
                    node.setAttribute('id', sp_list[i])
                    processes[0].appendChild(node)
                    # 不同分支间第一个服务模式与节点的x轴对齐
                    if not re.search('_next', sp_list[i - 1]):
                        x = x + 30
                    node = doc.createElement('bpmndi:BPMNShape')
                    node.setAttribute('bpmnElement', sp_list[i])
                    node.setAttribute('id', 'BPMNShape_' + sp_list[i])
                    bound = doc.createElement('omgdc:Bounds')
                    bound.setAttribute('height', '40.0')
                    bound.setAttribute('width', '40.0')
                    if branch:
                        bound.setAttribute('y', str(y))
                    else:
                        bound.setAttribute('y', str(y + height / 2 - 20))
                    bound.setAttribute('x', str(x))
                    node.appendChild(bound)
                    plane[0].appendChild(node)
                    x = x + 40
                    stack_gateway.append(sp_list[i])
                    # 设置sequence
                    node = doc.createElement('sequenceFlow')
                    node.setAttribute('id', sp_list[i - 1] + '_to_' + sp_list[i])
                    if sp_list[i - 1].isdigit() or re.search('service', sp_list[i - 1]):
                        node.setAttribute('sourceRef', sp_end_node[sp_list[i - 1]])
                    else:
                        node.setAttribute('sourceRef', sp_list[i - 1])
                    node.setAttribute('targetRef', sp_list[i])
                    processes[0].getElementsByTagName("subProcess")[0].appendChild(node)
                    plane[0].appendChild(add_sequence(doc, sp_list[i - 1] + '_to_' + sp_list[i],
                                                      dic[sp + '_width'], dic[sp + '_y'],
                                                      str(float(dic[sp + '_width']) + 30), dic[sp + '_y']))

                    dic[sp + '_width'] = str(float(dic[sp + '_width']) + 30)
                    dic[sp_list[i] + '_x'] = str(float(dic[sp + '_width']) + 30)
                    dic[sp_list[i] + '_y'] = dic[sp + '_y']
                    dic[sp_list[i] + '_width'] = str(float(dic[sp + '_width']) + 70)

                elif re.search('_next', sp_list[i]):
                    # 分支设置
                    x = float(dic[stack_gateway[-1] + '_width'])
                    y = y_max + 30
                    # ss：分支节点编号
                    ss = int(sp_list[i][sp_list[i].find('_') + 1: sp_list[i].rfind('_')]) - 1
                    gateway_end[ss].append(sp_list[i - 1])
                    branch = stack_gateway[-1]

                elif re.search('inclusiveGateway', sp_list[i]) or re.search('_end', sp_list[i]):
                    # 合并节点设置
                    if re.search('inclusiveGateway', sp_list[i]):
                        gateway = sp_list[i][::-1].split('_', 1)[-1][::-1]
                    else:
                        gateway = sp_list[i][::-1].split('_', 2)[-1][::-1]
                    print(gateway)
                    node = doc.createElement(gateway)
                    node.setAttribute('id', sp_list[i])
                    processes[0].appendChild(node)
                    x = x + 30

                    node = doc.createElement('bpmndi:BPMNShape')
                    node.setAttribute('bpmnElement', sp_list[i])
                    node.setAttribute('id', 'BPMNShape_' + sp_list[i])
                    bound = doc.createElement('omgdc:Bounds')
                    bound.setAttribute('height', '40.0')
                    bound.setAttribute('width', '40.0')
                    bound.setAttribute('y', str(y + height / 2 - 20))
                    bound.setAttribute('x', str(x))
                    node.appendChild(bound)
                    plane[0].appendChild(node)
                    x = x + 40
                    stack_gateway.pop()
                    # 最后一个分支的sequence
                    node = doc.createElement('sequenceFlow')
                    node.setAttribute('id', sp_list[i - 1] + '_to_' + sp_list[i])
                    if sp_list[i - 1].isdigit() or re.search('service', sp_list[i - 1]):
                        node.setAttribute('sourceRef', sp_end_node[sp_list[i - 1]])
                    else:
                        node.setAttribute('sourceRef', sp_list[i - 1])
                    node.setAttribute('targetRef', sp_list[i])
                    processes[0].getElementsByTagName("subProcess")[0].appendChild(node)
                    plane[0].appendChild(add_sequence(doc, sp_list[i - 1] + '_to_' + sp_list[i],
                                                      dic[sp + '_width'], dic[sp + '_y'],
                                                      str(float(dic[sp + '_width']) + 30), dic[sp + '_y']))

                    if re.search('inclusiveGateway', sp_list[i]):
                        ss = int(sp_list[i][sp_list[i].find('_') + 1:]) - 1
                    else:
                        a = sp_list[i].find('_') + 1
                        b = len(sp_list[i]) - sp_list[i][::-1].find('_') - 1
                        ss = int(sp_list[i][a: b]) - 1
                    # 前面分支的sequence，用list保存起来，后面再加
                    for j in range(len(gateway_end[ss])):
                        if gateway_end[ss][j] not in gateway_end_set:
                            gateway_end_set.add(gateway_end[ss][j])
                            node = doc.createElement('sequenceFlow')
                            node.setAttribute('id', gateway_end[ss][j] + '_to_' + sp_list[i])
                            if gateway_end[ss][j].isdigit() or re.search('service', gateway_end[ss][j]):
                                node.setAttribute('sourceRef', sp_end_node[gateway_end[ss][j]])
                            else:
                                node.setAttribute('sourceRef', gateway_end[ss][j])
                            node.setAttribute('targetRef', sp_list[i])
                            sequences_list.append([gateway_end[ss][j], node])
                            plane[0].appendChild(add_sequence(doc, gateway_end[ss][j] + '_to_' + sp_list[i],
                                                              dic[gateway_end[ss][j] + '_width'],
                                                              dic[gateway_end[ss][j] + '_y'],
                                                              str(float(dic[sp + '_width']) + 30), dic[sp + '_y']))

                    dic[sp + '_width'] = str(float(dic[sp + '_width']) + 30)

            if i == len(sp_list) - 1:
                y2 = height / 2 + y - 15
                x += 20
            x = x + 30
            end[sp] = sp_list[i]

            tranform = str(html.unescape(doc.toxml()))
            save_path[sp] = tranform

            first_sp = False
        i += 1

    old_sp_list = list(sp_list)
    sp_list = []
    for sp in old_sp_list:
        if not re.search('Gateway', sp):
            sp_list.append(sp)
    print(sp_list)
    # 组合成流程
    load_path = save_path[sp_list[0]]
    doc0 = parseString(load_path)
    root0 = doc0.documentElement
    processes0 = root0.getElementsByTagName('process')
    diagrams0 = root0.getElementsByTagName('bpmndi:BPMNDiagram')
    plane0 = diagrams0[0].getElementsByTagName('bpmndi:BPMNPlane')
    # 将服务模式文件组合成一个文件
    for i in range(1, len(sp_list)):
        load_path = save_path[sp_list[i]]
        doc = parseString(load_path)
        root = doc.documentElement
        processes = root.getElementsByTagName('process')
        diagrams = root.getElementsByTagName('bpmndi:BPMNDiagram')
        plane = diagrams[0].getElementsByTagName('bpmndi:BPMNPlane')
        while processes[0].hasChildNodes():
            processes0[0].appendChild(processes[0].firstChild)
        while plane[0].hasChildNodes():
            plane0[0].appendChild(plane[0].firstChild)
        # 增加sequenceFlow
        node = doc0.createElement('sequenceFlow')
        node.setAttribute('id', end[sp_list[i - 1]] + '_to_' + sp_list[i])
        if end[sp_list[i - 1]].isdigit() or re.search('service', end[sp_list[i - 1]]):
            node.setAttribute('sourceRef', sp_end_node[end[sp_list[i - 1]]])
            if sp_list[i].isdigit() or re.search('service', sp_list[i]):
                node.setAttribute('targetRef', sp_first_node[sp_list[i]])
            else:
                node.setAttribute('targetRef', sp_list[i])
            subpros = processes0[0].getElementsByTagName("subProcess")
            for subpro in subpros:
                if subpro.getAttribute("id") == end[sp_list[i - 1]]:
                    subpro.appendChild(node)
                    break
        else:
            node.setAttribute('sourceRef', end[sp_list[i - 1]])
            if sp_list[i].isdigit() or re.search('service', sp_list[i]):
                node.setAttribute('targetRef', sp_first_node[sp_list[i]])
            else:
                node.setAttribute('targetRef', sp_list[i])
            processes0[0].appendChild(node)
        plane0[0].appendChild(add_sequence(doc0, end[sp_list[i - 1]] + '_to_' + sp_list[i],
                                           dic[sp_list[i - 1] + '_width'], dic[sp_list[i - 1] + '_y'],
                                           dic[sp_list[i] + '_x'], dic[sp_list[i] + '_y']))
    print(dic)
    print(x, y)
    # 加入sequences_list里面的sequence
    for sequence in sequences_list:
        if sequence[0].isdigit() or re.search('service', sequence[0]):
            subpros = processes0[0].getElementsByTagName("subProcess")
            for subpro in subpros:
                if subpro.getAttribute("id") == sequence[0]:
                    subpro.appendChild(sequence[1])
                    break
        else:
            processes0[0].appendChild(sequence[1])

    # 加入起点终点与sequenceFlow
    node = doc0.createElement('startEvent')
    node.setAttribute('id', 'start')
    processes0[0].appendChild(node)
    node = doc0.createElement('endEvent')
    node.setAttribute('id', 'end')
    processes0[0].appendChild(node)
    node = doc0.createElement('sequenceFlow')
    node.setAttribute('id', 'start_sequenceFlow')
    node.setAttribute('sourceRef', 'start')
    if first_node.isdigit() or re.search('service', first_node):
        node.setAttribute('targetRef', sp_first_node[first_node])
    else:
        node.setAttribute('targetRef', first_node)
    processes0[0].appendChild(node)
    node = doc0.createElement('sequenceFlow')
    node.setAttribute('id', 'end_sequenceFlow')
    if end[sp_list[-1]].isdigit() or re.search('service', end[sp_list[-1]]):
        node.setAttribute('sourceRef', sp_end_node[end[sp_list[-1]]])
        node.setAttribute('targetRef', 'end')
        # 放到框里面去
        subpros = processes0[0].getElementsByTagName("subProcess")
        for subpro in subpros:
            if subpro.getAttribute("id") == end[sp_list[-1]]:
                subpro.appendChild(node)
                break
    else:
        node.setAttribute('sourceRef', end[sp_list[-1]])
        node.setAttribute('targetRef', 'end')
        processes0[0].appendChild(node)

    node = doc0.createElement('bpmndi:BPMNShape')
    node.setAttribute('bpmnElement', 'start')
    node.setAttribute('id', 'BPMNShape_' + 'start')
    bound = doc0.createElement('omgdc:Bounds')
    bound.setAttribute('height', '30.0')
    bound.setAttribute('width', '30.0')
    bound.setAttribute('y', str(y1))
    bound.setAttribute('x', '40.0')
    node.appendChild(bound)
    plane0[0].appendChild(node)

    node = doc0.createElement('bpmndi:BPMNShape')
    node.setAttribute('bpmnElement', 'end')
    node.setAttribute('id', 'BPMNShape_' + 'end')
    bound = doc0.createElement('omgdc:Bounds')
    bound.setAttribute('height', '30.0')
    bound.setAttribute('width', '30.0')
    bound.setAttribute('y', str(y2))
    bound.setAttribute('x', str(x))
    node.appendChild(bound)
    plane0[0].appendChild(node)

    plane0[0].appendChild(add_sequence(doc0, 'start_sequenceFlow',
                                       '50.0', str(y1 + 15.0),
                                       dic[first_node + '_x'], dic[first_node + '_y']))

    plane0[0].appendChild(add_sequence(doc0, 'end_sequenceFlow',
                                       dic[sp_list[-1] + '_width'], dic[sp_list[-1] + '_y'],
                                       str(x), str(y2 + 15.0)))

    tranform = str(html.unescape(doc0.toxml()))

    return tranform


def add_sequence(doc, sequence_id, x1, y1, x2, y2):
    node = doc.createElement('bpmndi:BPMNEdge')
    node.setAttribute('bpmnElement', sequence_id)
    node.setAttribute('id', 'BPMNEdge_' + sequence_id)
    waypoint = doc.createElement('omgdi:waypoint')
    waypoint.setAttribute('x', x1)
    waypoint.setAttribute('y', y1)
    node.appendChild(waypoint)
    waypoint = doc.createElement('omgdi:waypoint')
    waypoint.setAttribute('x', x2)
    waypoint.setAttribute('y', y2)
    node.appendChild(waypoint)
    return node


def hehe(text=""):
    doc = parseString(text)
    root = doc.documentElement
    processes = root.getElementsByTagName('process')
    diagram = root.getElementsByTagName('bpmndi:BPMNDiagram')
    plane = diagram[0].getElementsByTagName('bpmndi:BPMNPlane')
    ui_var = 0
    api_var = 0
    input_var = 0
    sp_input_var = 0
    service_set = dict()
    endEvent_id = 0
    sp_input_list = []
    sp_output_list = []

    def find_type(type_id):
        for process in processes:
            nodes = process.childNodes
            for node in nodes:
                if node.nodeType != 3:
                    if str(node.getAttribute('id')) == type_id:
                        return node.localName
        return None

    def find_sourceref(service_name):
        for process in processes:
            if process.getElementsByTagName('userTask'):
                userTasks = process.getElementsByTagName('userTask')
                for userTask in userTasks:
                    if str(userTask.getAttribute('name')) == service_name:
                        return userTask
            if process.getElementsByTagName('serviceTask'):
                serviceTasks = process.getElementsByTagName('serviceTask')
                for serviceTask in serviceTasks:
                    if str(serviceTask.getAttribute('name')) == service_name:
                        return serviceTask
        return None

    def findpass(input_id, output_id):
        for process in processes:
            if process.getElementsByTagName('sequenceFlow'):
                sequenceFlows = process.getElementsByTagName('sequenceFlow')
                for sequenceFlow in sequenceFlows:
                    if str(sequenceFlow.getAttribute('sourceRef')) == input_id:
                        if str(sequenceFlow.getAttribute('targetRef')) == output_id:
                            return sequenceFlow
                        elif find_type(str(sequenceFlow.getAttribute('targetRef'))) == 'exclusiveGateway' \
                                or find_type(str(sequenceFlow.getAttribute('targetRef'))) == 'inclusiveGateway' \
                                or find_type(str(sequenceFlow.getAttribute('targetRef'))) == 'parallelGateway':
                            sequenceFlow1 = findpass(str(sequenceFlow.getAttribute('targetRef')), output_id)
                            if sequenceFlow1:
                                return sequenceFlow
        return None

    # add output and find endEvent
    for process in processes:
        if process.getElementsByTagName('serviceTask'):
            serviceTasks = process.getElementsByTagName('serviceTask')
            for serviceTask in serviceTasks:
                api_var += 1
                flowable_name = str(serviceTask.getAttribute('name'))
                service_set[flowable_name] = "api_var" + str(api_var)
        if process.getElementsByTagName('userTask'):
            userTasks = process.getElementsByTagName('userTask')
            for userTask in userTasks:
                ui_var += 1
                flowable_name = str(userTask.getAttribute('name'))
                service_set[flowable_name] = "ui_var" + str(ui_var)
        if process.getElementsByTagName('endEvent'):
            endEvent_id = str(process.getElementsByTagName('endEvent')[0].getAttribute('id'))

    for process in processes:
        if process.getElementsByTagName('serviceTask'):
            serviceTasks = process.getElementsByTagName('serviceTask')
            for serviceTask in serviceTasks:
                serviceTask.setAttribute('flowable:delegateExpression', '${apiHandler}')
                flowable_class = str(serviceTask.getAttribute('flowable:class'))
                flowable_ID = str(serviceTask.getAttribute('id'))
                flowable_name = str(serviceTask.getAttribute('name'))
                serviceTask.removeAttribute('flowable:class')
                extensionElements = serviceTask.getElementsByTagName('extensionElements')

                # 无输入参数处理
                if len(extensionElements) == 0:
                    node2 = doc.createElement('extensionElements')
                    serviceTask.appendChild(node2)
                    extensionElements = serviceTask.getElementsByTagName('extensionElements')

                for extensionElement in extensionElements:
                    input_var_list = []
                    if extensionElement.getElementsByTagName('flowable:field'):
                        flowable_fields = extensionElement.getElementsByTagName('flowable:field')
                        for flowable_field in flowable_fields:
                            flowable_strings = flowable_field.getElementsByTagName('flowable:string')
                            for flowable_string in flowable_strings:
                                task_name = str(flowable_string.firstChild.data)
                                input_var_list.append(flowable_field.getAttribute('name'))
                                if task_name == '#External#':
                                    # 如果是外部服务
                                    sp_input_var += 1
                                    flowable_field.removeChild(flowable_string)
                                    # node1 = doc.createElement('flowable:expression')
                                    node1 = doc.createElement('flowable:string')
                                    node_text = doc.createTextNode(
                                        "<![CDATA[%s]]>" % ("sp_input_var" + str(sp_input_var)))
                                    node1.appendChild(node_text)
                                    flowable_field.appendChild(node1)
                                    sp_input_list.append(("sp_input_var" + str(sp_input_var)))
                                else:
                                    # 寻找输入参数绑定的服务
                                    task = find_sourceref(task_name)
                                    # 寻找输出服务与输入服务之间的sequenceFlow
                                    sequenceFlow = findpass(str(task.getAttribute('id')), flowable_ID)
                                    # 已经设置好sequenceFlow的信息，直接更新服务
                                    if sequenceFlow.getElementsByTagName('extensionElements'):
                                        nodes = sequenceFlow.getElementsByTagName('extensionElements')[0]. \
                                            getElementsByTagName('flowable:executionListener')[0]. \
                                            getElementsByTagName('flowable:field')
                                        for node in nodes:
                                            if str(node.getAttribute('name')) == 'assign_to':
                                                flowable_field.removeChild(flowable_string)
                                                # node1 = doc.createElement('flowable:expression')
                                                node1 = doc.createElement('flowable:string')
                                                node_text = doc.createTextNode(
                                                    "<![CDATA[%s]]>" % str(node.firstChild.firstChild.data)[
                                                                       9: -3])
                                                node1.appendChild(node_text)
                                                flowable_field.appendChild(node1)
                                    # 设置sequenceFlow的信息
                                    else:
                                        input_var += 1
                                        node = doc.createElement('extensionElements')

                                        sequenceFlow.appendChild(node)
                                        extensionElements = sequenceFlow.getElementsByTagName(
                                            'extensionElements')
                                        node = doc.createElement('flowable:executionListener')
                                        node.setAttribute('event', 'start')
                                        node.setAttribute('delegateExpression', '${edgeListener}')
                                        # 设置sequenceFlow的assign_from
                                        from_service_output = service_set[task_name]
                                        node1 = doc.createElement('flowable:string')
                                        node_text = doc.createTextNode("<![CDATA[%s]]>" % from_service_output)
                                        node1.appendChild(node_text)
                                        node0 = doc.createElement('flowable:field')
                                        node0.setAttribute('name', 'assign_from')
                                        node0.appendChild(node1)
                                        node.appendChild(node0)
                                        # 设置sequenceFlow的assign_to
                                        node1 = doc.createElement('flowable:string')
                                        node_text = doc.createTextNode(
                                            "<![CDATA[%s]]>" % ("input_var" + str(input_var)))
                                        node1.appendChild(node_text)
                                        node0 = doc.createElement('flowable:field')
                                        node0.setAttribute('name', 'assign_to')
                                        node0.appendChild(node1)
                                        node.appendChild(node0)
                                        extensionElements[0].appendChild(node)
                                        # 设置输入变量
                                        flowable_field.removeChild(flowable_string)
                                        # node1 = doc.createElement('flowable:expression')
                                        node1 = doc.createElement('flowable:string')
                                        node_text = doc.createTextNode(
                                            "<![CDATA[%s]]>" % ("input_var" + str(input_var)))
                                        node1.appendChild(node_text)
                                        flowable_field.appendChild(node1)

                    # 将Service ID加入flowable:field中
                    node1 = doc.createElement('flowable:string')
                    node_text = doc.createTextNode("<![CDATA[%s]]>" % flowable_class)
                    node1.appendChild(node_text)
                    node = doc.createElement('flowable:field')
                    node.setAttribute('name', 'service_name')
                    node.appendChild(node1)
                    extensionElement.appendChild(node)
                    # 将输出变量加入flowable:field中
                    node1 = doc.createElement('flowable:string')
                    node_text = doc.createTextNode("<![CDATA[%s]]>" % service_set[flowable_name])
                    node1.appendChild(node_text)
                    node = doc.createElement('flowable:field')
                    node.setAttribute('name', 'output_var')
                    node.appendChild(node1)
                    extensionElement.appendChild(node)
                    # 如果该服务与终点相连，加入sp_output_list中
                    if findpass(flowable_ID, endEvent_id):
                        sp_output_list.append(service_set[flowable_name])
                    # 增加properties
                    if len(input_var_list) != 0:
                        node1 = doc.createElement('flowable:string')
                        string = ""
                        for var in input_var_list:
                            string += (var + ', ')
                        node_text = doc.createTextNode("<![CDATA[%s]]>" % string[: -2])
                        node1.appendChild(node_text)
                        node = doc.createElement('flowable:field')
                        node.setAttribute('name', 'properties')
                        node.appendChild(node1)
                        extensionElement.appendChild(node)

        if process.getElementsByTagName('userTask'):
            userTasks = process.getElementsByTagName('userTask')
            for userTask in userTasks:
                extensionElements = userTask.getElementsByTagName('extensionElements')
                flowable_formKey = str(userTask.getAttribute('flowable:formKey'))
                flowable_ID = str(userTask.getAttribute('id'))
                flowable_name = str(userTask.getAttribute('name'))
                userTask.removeAttribute('flowable:formKey')

                # 无输入参数处理
                if len(extensionElements) == 0:
                    node1 = doc.createElement('flowable:taskListener')
                    node1.setAttribute('event', 'create')
                    node2 = doc.createElement('extensionElements')
                    node2.appendChild(node1)
                    userTask.appendChild(node2)
                    extensionElements = userTask.getElementsByTagName('extensionElements')

                for extensionElement in extensionElements:
                    input_var_list = []
                    flowable_taskListeners = extensionElement.getElementsByTagName('flowable:taskListener')
                    for flowable_taskListener in flowable_taskListeners:
                        flowable_taskListener.setAttribute('delegateExpression', '${uiHandler}')
                        if flowable_taskListener.getElementsByTagName('flowable:field'):
                            flowable_fields = flowable_taskListener.getElementsByTagName('flowable:field')
                            for flowable_field in flowable_fields:
                                flowable_strings = flowable_field.getElementsByTagName('flowable:string')
                                for flowable_string in flowable_strings:
                                    task_name = str(flowable_string.firstChild.data)
                                    input_var_list.append(flowable_field.getAttribute('name'))
                                    if task_name == '#External#':
                                        # 如果是外部服务
                                        sp_input_var += 1
                                        flowable_field.removeChild(flowable_string)
                                        # node1 = doc.createElement('flowable:expression')
                                        node1 = doc.createElement('flowable:string')
                                        node_text = doc.createTextNode(
                                            "<![CDATA[%s]]>" % ("sp_input_var" + str(sp_input_var)))
                                        node1.appendChild(node_text)
                                        flowable_field.appendChild(node1)
                                        sp_input_list.append(("sp_input_var" + str(sp_input_var)))
                                    else:
                                        # 寻找输入参数绑定的服务
                                        task = find_sourceref(task_name)
                                        # 寻找输出服务与输入服务之间的sequenceFlow
                                        sequenceFlow = findpass(str(task.getAttribute('id')), flowable_ID)
                                        # 已经设置好sequenceFlow的信息，直接更新服务
                                        if sequenceFlow.getElementsByTagName('extensionElements'):
                                            nodes = sequenceFlow.getElementsByTagName('extensionElements')[0]. \
                                                getElementsByTagName('flowable:executionListener')[0]. \
                                                getElementsByTagName('flowable:field')
                                            for node in nodes:
                                                if str(node.getAttribute('name')) == 'assign_to':
                                                    flowable_field.removeChild(flowable_string)
                                                    # node1 = doc.createElement('flowable:expression')
                                                    node1 = doc.createElement('flowable:string')
                                                    node_text = doc.createTextNode(
                                                        "<![CDATA[%s]]>" % str(
                                                            node.firstChild.firstChild.data)[
                                                                           9: -3])
                                                    node1.appendChild(node_text)
                                                    flowable_field.appendChild(node1)
                                        # 设置sequenceFlow的信息
                                        else:
                                            input_var += 1
                                            node = doc.createElement('extensionElements')

                                            sequenceFlow.appendChild(node)
                                            extensionElements = sequenceFlow.getElementsByTagName(
                                                'extensionElements')
                                            node = doc.createElement('flowable:executionListener')
                                            node.setAttribute('event', 'start')
                                            node.setAttribute('delegateExpression', '${edgeListener}')
                                            # 设置sequenceFlow的assign_from
                                            from_service_output = service_set[task_name]
                                            node1 = doc.createElement('flowable:string')
                                            node_text = doc.createTextNode(
                                                "<![CDATA[%s]]>" % from_service_output)
                                            node1.appendChild(node_text)
                                            node0 = doc.createElement('flowable:field')
                                            node0.setAttribute('name', 'assign_from')
                                            node0.appendChild(node1)
                                            node.appendChild(node0)
                                            # 设置sequenceFlow的assign_to
                                            node1 = doc.createElement('flowable:string')
                                            node_text = doc.createTextNode(
                                                "<![CDATA[%s]]>" % ("input_var" + str(input_var)))
                                            node1.appendChild(node_text)
                                            node0 = doc.createElement('flowable:field')
                                            node0.setAttribute('name', 'assign_to')
                                            node0.appendChild(node1)
                                            node.appendChild(node0)
                                            extensionElements[0].appendChild(node)
                                            # 设置输入变量
                                            flowable_field.removeChild(flowable_string)
                                            # node1 = doc.createElement('flowable:expression')
                                            node1 = doc.createElement('flowable:string')
                                            node_text = doc.createTextNode(
                                                "<![CDATA[%s]]>" % ("input_var" + str(input_var)))
                                            node1.appendChild(node_text)
                                            flowable_field.appendChild(node1)

                        # 将Service ID加入flowable:field中
                        node1 = doc.createElement('flowable:string')
                        node_text = doc.createTextNode("<![CDATA[%s]]>" % flowable_formKey)
                        node1.appendChild(node_text)
                        node = doc.createElement('flowable:field')
                        node.setAttribute('name', 'service_name')
                        node.appendChild(node1)
                        flowable_taskListener.appendChild(node)
                        # 将输出变量加入flowable:field中
                        node1 = doc.createElement('flowable:string')
                        node_text = doc.createTextNode("<![CDATA[%s]]>" % service_set[flowable_name])
                        node1.appendChild(node_text)
                        node = doc.createElement('flowable:field')
                        node.setAttribute('name', 'output_var')
                        node.appendChild(node1)
                        flowable_taskListener.appendChild(node)
                        # 如果该服务与终点相连，加入sp_output_list中
                        if findpass(flowable_ID, endEvent_id):
                            sp_output_list.append(service_set[flowable_name])
                        # 增加properties
                        if len(input_var_list) != 0:
                            node1 = doc.createElement('flowable:string')
                            string = ""
                            for var in input_var_list:
                                string += (var + ', ')
                            node_text = doc.createTextNode("<![CDATA[%s]]>" % string[: -2])
                            node1.appendChild(node_text)
                            node = doc.createElement('flowable:field')
                            node.setAttribute('name', 'properties')
                            node.appendChild(node1)
                            flowable_taskListener.appendChild(node)

        if process.getElementsByTagName('sequenceFlow'):
            sequenceFlows = process.getElementsByTagName('sequenceFlow')
            for sequenceFlow in sequenceFlows:
                if sequenceFlow.getElementsByTagName('conditionExpression'):
                    # > < = 目前只实现了!
                    conditionExpression = sequenceFlow.getElementsByTagName('conditionExpression')[0]
                    cond = str(conditionExpression.firstChild.data)
                    service_name = cond
                    if cond[0] == '!':
                        service_name = service_name[1:]
                    service_name = service_set[service_name]
                    if cond[0] == '!':
                        service_name = '!' + service_name
                    conditionExpression.removeChild(conditionExpression.firstChild)
                    node_text = doc.createTextNode("<![CDATA[${%s}]]>" % service_name)
                    conditionExpression.appendChild(node_text)

    tranform = html.unescape(doc.toxml())
    return tranform


@require_http_methods(["GET"])
def hello(request):
    response = {}
    try:
        x = request.GET.get('hello')
        response['msg'] = x + str(random.random())
        response['error_num'] = 0
    except Exception as e:
        response['msg'] = str(e)
        response['error_num'] = 1
    return JsonResponse(response)


@require_http_methods(["POST"])
def hellopost(request):
    webdata = request.body
    webdata = json.loads(webdata.decode())
    response = {
        "data": str(webdata)
    }
    return JsonResponse(response)


@require_http_methods(["GET"])
def delsub(request):
    response = {}
    model_url = request.GET.get('inputfile')
    old_file = requests.get(settings.activiti + "find_model_source?id=" + model_url)
    old_file = old_file.text
    try:
        doc = parseString(old_file)
        root = doc.documentElement
        process = root.getElementsByTagName('process')[0]
        subprocesses = process.getElementsByTagName('subProcess')
        for subprocess in subprocesses:
            while subprocess.hasChildNodes():
                process.appendChild(subprocess.firstChild)
            process.removeChild(subprocess)
        tranform = str(html.unescape(doc.toxml()))
        tranform = hehe(text=tranform)
        response['msg'] = "success"
        response['error_num'] = 0
        print()
        return JsonResponse(response)
    except Exception as e:
        response['msg'] = str(e)
        response['error_num'] = 1

    return JsonResponse(response)


def runscheme(request):
    # runsp 还没改
    inputfile = request.GET.get('inputfile')
    sid = request.GET.get('id')
    response = {}
    print(inputfile)
    old_file = requests.get(settings.activiti + "find_model_source?id=" + inputfile)
    old_file = old_file.text
    print(old_file)
    try:
        doc = parseString(old_file)
        root = doc.documentElement
        process = root.getElementsByTagName('process')[0]
        subprocesses = process.getElementsByTagName('subProcess')

        for subprocess in subprocesses:
            while subprocess.hasChildNodes():
                process.appendChild(subprocess.firstChild)
            process.removeChild(subprocess)

        process = root.getElementsByTagName('process')[0]
        diagram = root.getElementsByTagName('bpmndi:BPMNDiagram')
        plane = diagram[0].getElementsByTagName('bpmndi:BPMNPlane')
        shapes = plane[0].getElementsByTagName('bpmndi:BPMNShape')
        edges = plane[0].getElementsByTagName('bpmndi:BPMNEdge')

        flows = process.getElementsByTagName('sequenceFlow')
        for flow in flows:
            flow.setAttribute("sourceRef", "_" + str(flow.getAttribute("sourceRef")))
            flow.setAttribute("targetRef", "_" + str(flow.getAttribute("targetRef")))

        nodes = process.childNodes
        for node in nodes:
            if node.nodeType != 3:
                node.setAttribute("id", "_" + str(node.getAttribute("id")))

        for shape in shapes:
            shape.setAttribute("bpmnElement", "_" + str(shape.getAttribute("bpmnElement")))
        for edge in edges:
            edge.setAttribute("bpmnElement", "_" + str(edge.getAttribute("bpmnElement")))

        tranform = str(html.unescape(doc.toxml()))
        transform = hehe(text=tranform)
        print(transform)
        # f = open("hehe.bpmn20.xml", "w", encoding="utf-8")
        # f.write(transform)
        postdata = {
            "bpmn": str(transform),
            "filename": inputfile,
        }
        postdata = json.dumps(postdata)
        r = requests.post(settings.runsol + sid, data=postdata,
                          headers={"content-type": "application/json"})
        print(r.text)
        response['msg'] = "success"
        response['error_num'] = 0
    except Exception as e:
        response['msg'] = str(e)
        response['error_num'] = 1

    return JsonResponse(response)


def runscheme2(request):
    inputfile = request.GET.get('inputfile')
    response = {}
    old_file = requests.get(settings.activiti + "find_model_source?id=" + inputfile)
    old_file = old_file.text

    try:
        doc = parseString(old_file)
        root = doc.documentElement
        process = root.getElementsByTagName('process')[0]
        subprocesses = process.getElementsByTagName('subProcess')

        for subprocess in subprocesses:
            while subprocess.hasChildNodes():
                process.appendChild(subprocess.firstChild)
            process.removeChild(subprocess)

        process = root.getElementsByTagName('process')[0]
        diagram = root.getElementsByTagName('bpmndi:BPMNDiagram')
        plane = diagram[0].getElementsByTagName('bpmndi:BPMNPlane')
        shapes = plane[0].getElementsByTagName('bpmndi:BPMNShape')
        edges = plane[0].getElementsByTagName('bpmndi:BPMNEdge')

        flows = process.getElementsByTagName('sequenceFlow')
        for flow in flows:
            flow.setAttribute("sourceRef", "_" + str(flow.getAttribute("sourceRef")))
            flow.setAttribute("targetRef", "_" + str(flow.getAttribute("targetRef")))

        nodes = process.childNodes
        for node in nodes:
            if node.nodeType != 3:
                node.setAttribute("id", "_" + str(node.getAttribute("id")))

        for shape in shapes:
            shape.setAttribute("bpmnElement", "_" + str(shape.getAttribute("bpmnElement")))
        for edge in edges:
            edge.setAttribute("bpmnElement", "_" + str(edge.getAttribute("bpmnElement")))

        tranform = str(html.unescape(doc.toxml()))
        tranform = hehe(text=tranform)
        print(tranform)
        # postdata = {"bpmn": str(tranform), "filename": inputfile}
        # postdata = json.dumps(postdata)
        # r = requests.post(settings.runsol + sid, data=postdata,
        #                   headers={"content-type": "application/json"})
        # print(r.text)
        response["bpmn"] = str(tranform)
        response["filename"] = inputfile
        response['msg'] = "success"
        response['error_num'] = 0
    except Exception as e:
        response['msg'] = str(e)
        response['error_num'] = 1

    return JsonResponse(response)


@require_http_methods(["GET"])
def addrecord(request):
    pass


def union(_list):
    # splist = []
    # for sp in _list:
    #     splist.append(_list[sp])
    bpmn = union1(_list)
    response = dict()
    response['bpmn'] = bpmn
    response['msg'] = "success"
    response['error_num'] = 0
    return response


# 有bug 弃用
@require_http_methods(["POST"])
def getrequest(request):
    webdata = request.body

    webdata = json.loads(webdata.decode())
    requireId = webdata["requireId"]
    solutionId = webdata["solutionId"]

    if "strategy" not in webdata:
        strategy = {
            "topk": 10,
            "threshold": 0.5,
            "optimization": "差分进化算法",
            "k": 10
        }
    else:
        strategy = webdata["strategy"]
    if "requireRootName" not in webdata:
        requireRootName = "健康养老"
    else:
        requireRootName = webdata["requireRootName"]
    if "contexts" not in webdata:
        webdata["contexts"] = {}
    i = 0
    context = str(webdata["contexts"])

    x = Analy(context, strategy)
    constraint_list, goalid_rpid, sequence, rplist, cons, constraint_name, consname, goal2name, \
    units, enumlist = x.analy(webdata)
    print("constraint_list: ", constraint_list)
    print("goalid_rpid: ", goalid_rpid)
    print("sequence: ", sequence)

    # 寻找与需求模式相对应的服务模式
    # rplist存的是rpidlist,末尾加上额外的意图
    splist = []  # 长度是len（rplist）,通过关联矩阵找每个rp对应的splist，每个原子需求对应的slist
    mdlist = []  # 和splist对应 匹配度
    for rp in rplist:  # TODO 这里加单个服务 目前已经有了
        if not re.search('extra', rp) and not re.search('Gateway', rp):
            splist.append([])
            mdlist.append([])
            rpsp_list = matchingmatrix.find_md(rp, context, strategy)
            # print("r: ", r)
            for rpsp in rpsp_list:
                splist[-1].append(rpsp["spId"])
                mdlist[-1].append(rpsp["p"])
        else:
            # 在这里查询意图对应的服务 todo gym：这里的方法还没写
            splist.append([])
            mdlist.append([])
            sns = matching.selectservice(rp.split(":")[1])
            for sn in sns:
                splist[-1].append(sn)
                mdlist[-1].append(0)

    score = webdata["targetTree"]["goal"]["optTargets"]
    if len(score) == 0:
        score = [{
            "name": "用户评分",
            "weight": 1
        }, {
            "name": "价格",
            "weight": 2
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
    # todo gym:这里之后加上，现在先用固定的
    # rs = requests.get(settings.quality + "qualityIndex/list")
    # rs = json.loads(rs.text)
    # qualityname2index = dict()  # 因为需要按index查指标值
    # for r in rs:
    #     def editcombineMode(combineMode):
    #         cMode = combineMode
    #         if combineMode == "SUM":
    #             cMode = "+"
    #         if combineMode == "MAX":
    #             cMode = "max"
    #         if combineMode == "MIN":
    #             cMode = "min"
    #         return cMode
    #
    #     qualityname2index[r["name"]] = r["indexId"]
    #     if not r["positive"]:
    #         positive = -1
    #     else:
    #         positive = 1
    #     # TODO 这里还没改
    #     combineModeS = editcombineMode(r["combineMode"])
    #     combineModeP = editcombineMode(r["combineMode"])  # 并行
    #     h = [positive, r["unit"], combineModeS, combineModeP]
    #     score_maxormin[r["name"]] = h

    print(score_maxormin)

    spconstraint = []
    # 找到服务模式/服务的约束 todo gym:还没看
    for constraint in constraint_name:
        spconstraint.append([])
        for sp, md in zip(splist, mdlist):
            spconstraint[-1].append([])
            for _sp in sp:

                # if constraint in qualityname2index:
                #     indexId = qualityname2index[constraint]
                #     if md[0] == 0:
                #         r = requests.get(settings.quality + "serviceIndex/" + str(_sp) + "/" + str(indexId))
                #     else:
                #         r = requests.get(settings.quality + "serviceIndex/" + str(_sp) + "/" + str(indexId))  # TODO 查询服务模式的指标
                #     r = json.loads(r.text)
                #     x = r["value"]
                #     spconstraint[-1][-1].append(x)
                # else:
                #     spconstraint[-1][-1].append(0.0)

                postdata = json.dumps({
                    "sid": _sp,
                    "name": constraint
                })
                rpsp_list = requests.post(settings.spurl + "selectscon", data=postdata,
                                          headers={"content-type": "application/json"})
                if len(rpsp_list.text) > 0:
                    rpsp_list = json.loads(rpsp_list.text)
                    x = float(rpsp_list["target"])
                    spconstraint[-1][-1].append(x)
                else:
                    spconstraint[-1][-1].append(0.0)
    # print("spconstraint: ", spconstraint)

    score_names = [i["name"] for i in score]
    score_calc_method = [[score_maxormin[i["name"]][2], score_maxormin[i["name"]][3]] for i in score]  # 计算方式
    # 权重 TODO 权重归一化方式可能还有问题 处理办法：加法 算上几个就除几个，然后再乘权值 乘法 乘完再乘权值
    # score_weights = [score_maxormin[i["name"]][0] * i["weight"] for i in score]
    score_weights = [score_maxormin[i["name"]][0] * math.pow(100, -i["weight"] + 1) for i in score]
    print(score_weights)
    splist_quality = []
    for i in range(len(score_names)):
        splist_quality.append([])
        values = []  # 归一化
        for sp, md in zip(splist, mdlist):
            splist_quality[-1].append([])
            for _sp in sp:
                # todo gym:这里明显就不对，额外的意图字符串没切割
                postdata = json.dumps({
                    "sid": _sp,
                    "name": score_names[i]
                })
                scon = requests.post(settings.spurl + "selectscon", data=postdata,
                                     headers={"content-type": "application/json"})
                if len(scon.text) > 0:
                    scon = json.loads(scon.text)
                    x = scon["target"]
                    splist_quality[-1][-1].append(x)
                    values.append(x)
                else:
                    splist_quality[-1][-1].append(0.0)
                    values.append(0.0)
                # if score_names[i] in qualityname2index:
                #     indexId = qualityname2index[score_names[i]]
                #     if md[0] == 0:
                #         r = requests.get(settings.quality + "serviceIndex/" + str(_sp) + "/" + str(indexId))
                #     else:
                #         r = requests.get(settings.quality + "serviceIndex/" + str(_sp) + "/" + str(indexId))  # TODO 查询服务模式的指标
                #     r = json.loads(r.text)
                #     x = r["value"]
                #     splist_quality[-1][-1].append(x)
                #     values.append(x)
                # else:
                #     splist_quality[-1][-1].append(0.0)
                #     values.append(0.0)

        max_value = max(values)
        if max_value != 0:
            score_weights[i] = score_weights[i] / max_value
            # splist_quality[-1].append(random.uniform(0, 5))
    # print("splist: ", splist)
    # print("splist_quality: ", splist_quality)
    # 匹配算法
    diminsion = len(splist_quality[0])
    if strategy["optimization"] == "人工蜂群算法":
        x = ABC(splist_quality, cons, spconstraint, score_weights, score_calc_method, sequence, rplist, splist, mdlist,
                constraint_list)
        # 取得是splist中的哪一个sp
        mapped_scores, mapped_splists = x.start()
    elif strategy["optimization"] == "遗传算法":
        an = {
            "encoding": "RI",
        }
        mapped_scores, mapped_splists = optimization.algorthm(splist_quality, cons, spconstraint, an, score_weights,
                                                              score_calc_method, sequence, rplist, splist, mdlist,
                                                              constraint_list)
    elif strategy["optimization"] == "差分进化算法":
        an = {
            "encoding": "RI"
        }
        mapped_scores, mapped_splists = optimization.algorthm(splist_quality, cons, spconstraint, an, score_weights,
                                                              score_calc_method, sequence, rplist, splist, mdlist,
                                                              constraint_list)
    elif strategy["optimization"] == "禁忌搜索算法":
        mapped_scores, mapped_splists = optimization.ts(splist_quality, cons, spconstraint, score_weights,
                                                        score_calc_method, sequence, rplist, splist, mdlist,
                                                        constraint_list)

    elif strategy["optimization"] == "贪心算法":
        mapped_scores, mapped_splists = optimization.greedy(splist_quality, cons, spconstraint, score_weights,
                                                            score_calc_method, sequence, rplist, splist, mdlist,
                                                            constraint_list)

    print("mapped_scores: ", mapped_scores)
    print("mapped_splists: ", mapped_splists)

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

    response = dict()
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
        x, sequence, matched_answer, md_answer = nouse.make_sequence(rplist, splist, mdlist, constraint_list,
                                                                     sequence, mapped_splist)

        def constraint_judge(cons, x):
            a = []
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
        for dic in enumlist:  # TODO 枚举数据加入dicset
            rpid = dic["rpid"]
            constarintname = dic["constraintname"]
            for i in range(len(rpid)):
                if rpid[i] == 1:
                    postdata = json.dumps({
                        "sid": splist[i][mapped_splist[i]],
                        "name": constarintname
                    })
                    rpsp_list = requests.post(settings.spurl + "selectscon", data=postdata,
                                              headers={"content-type": "application/json"})
                    if len(rpsp_list.text) > 0:
                        rpsp_list = json.loads(rpsp_list.text)
                        print("target: ", rpsp_list["target"])
                        if int(rpsp_list["target"]) == 0:
                            rpsp_list["target"] = "奔驰"
                        else:
                            rpsp_list["target"] = "宝马"
                        dic["value"] = rpsp_list["target"]
                    if str(dic) not in dicset:
                        dicset.add(str(dic))
                        answer_cons_list.append(dic)
                    # if constarintname in qualityname2index:
                    #     indexId = qualityname2index[constarintname]
                    #     if mdlist[i][0] == 0:
                    #         r = requests.get(settings.quality + "serviceIndex/" + str(splist[i][mapped_splist[i]]) + "/" + str(indexId))
                    #     else:
                    #         r = requests.get(settings.quality + "serviceIndex/" + str(splist[i][mapped_splist[i]]) + "/" + str(indexId))  # TODO 查询服务模式的指标
                    #
                    #     r = json.loads(r.text)
                    #     if int(r["value"]) == 0:
                    #         r["value"] = "奔驰"
                    #     else:
                    #         r["value"] = "宝马"
                    #     dic["value"] = r["value"]
                    # else:
                    #     pass
                    # if str(dic) not in dicset:
                    #     dicset.add(str(dic))
                    #     answer_cons_list.append(dic)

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
        goal2spname = []  # TODO 保存匹配详情这里已经有单个服务
        for key, value in matched_answer.items():
            if not re.search("service", value):
                rpsp_list = requests.get(settings.spurl + "selectsp?spid=" + value[:-2])
                rpsp_list = json.loads(rpsp_list.text)
                dic = {
                    "goalname": goal2name[int(key)],
                    "spname": rpsp_list["spName"],
                    "md": md_answer[key]
                }
                # goal2spname[goal2name[int(key)]] = r["spName"]
            else:
                dic = {
                    "goalname": goal2name[int(key)],
                    "spname": value.split("-")[1],
                    "md": 0
                }
                # goal2spname[goal2name[int(key)]] = value.split("-")[1]
            goal2spname.append(dic)

        print("goal2spname: ", goal2spname)
        postdata = {
            "sid": save_path,
            "srpsp": str(matched_answer),
            "srpspname": str(goal2spname),
            "cons": str(answer_cons_list),
            "score": str(mapped_score)
        }
        print("insertsolution", postdata)
        rpsp_list = requests.post(settings.spurl + "insertsolution", data=json.dumps(postdata),
                                  headers={"content-type": "application/json"})
        print("insertsolution", rpsp_list.text)
        rpsp_list = union(x)
        bpmn = rpsp_list["bpmn"]
        for seq in sequence:
            for s in sequence[seq]:
                if not re.search("service", s[1]):
                    postdata = {
                        "sid": save_path,
                        "spid": s[1][:-2],
                        "seq": seq
                    }
                    rpsp_list = requests.post(settings.spurl + "insertsseq", data=json.dumps(postdata),
                                              headers={"content-type": "application/json"})
                    # 查询服务模式对应的服务，并插入表中
                    postdata = {
                        "spId": s[1][:-2],
                        "spName": "",
                        "spFunc": "",
                        "spField": ""
                    }
                    rpsp_list = requests.post(settings.spurl + "findspbyall", data=json.dumps(postdata),
                                              headers={"content-type": "application/json"})
                    service_set = set(json.loads(rpsp_list.text)[0]["spProcess"].split(","))
                    for service in service_set:
                        postdata = {
                            "sid": save_path,
                            "spid": service,
                            "seq": seq
                        }
                        rpsp_list = requests.post(settings.spurl + "insertsseq", data=json.dumps(postdata),
                                                  headers={"content-type": "application/json"})
                else:
                    service = s[1].split("-")[2]
                    postdata = {
                        "sid": save_path,
                        "spid": service,
                        "seq": seq
                    }
                    rpsp_list = requests.post(settings.spurl + "insertsseq", data=json.dumps(postdata),
                                              headers={"content-type": "application/json"})

        postdata = json.dumps({
            "id": save_path,
            "name": requireRootName,
            "bpmn": bpmn
        })
        rpsp_list = requests.post(settings.activiti + "add_new_process", data=postdata,
                                  headers={"content-type": "application/json"})
        response['msg'] = str(rpsp_list.text)
        matched_answer["cons"] = answer_cons_list
        matched_answer["score"] = mapped_score
        matched_answers.append(matched_answer)
        num += 1

    response['savepath'] = save
    response['answer'] = matched_answers
    # response['url'] = flowable + 'modeler.html?modelId=' + save
    response['url'] = settings.spurl + '#/getsolution?savepath=' + save + "&requireId=" + str(requireId) \
                      + "&solutionId=" + str(solutionId)
    response['error_num'] = 0

    return JsonResponse(response)


# 看这个就行，这几个只是里面调用的端口不同
@require_http_methods(["POST"])
def getrequest_node(request):
    webdata = request.body

    webdata = json.loads(webdata.decode())
    requireId = webdata["requireId"]
    solutionId = webdata["solutionId"]

    if "requireRootName" not in webdata:
        requireRootName = "健康养老"
    else:
        requireRootName = webdata["requireRootName"]

    def trys(webdata, pos):
        if pos == "node":
            selectscon = settings.spurl + "selectscon"
        else:
            selectscon = settings.spurl_center

        if "strategy" not in webdata:
            strategy = {
                "topk": 10,
                "threshold": 0.5,
                "optimization": "贪心算法",
                "k": 10
            }
        else:
            strategy = webdata["strategy"]
        if "contexts" not in webdata:
            webdata["contexts"] = {}
        i = 0
        context = str(webdata["contexts"])

        analyzer = Analy(context, strategy, pos)
        constraint_list, goalid_rpid, sequence, rplist, cons, constraint_name, consname, goal2name, \
        units, enumlist = analyzer.analy(webdata)
        print("constraint_list: ", constraint_list)
        print("goalid_rpid: ", goalid_rpid)
        print("sequence: ", sequence)

        score = webdata["targetTree"]["goal"]["optTargets"]
        if len(score) == 0:
            score = [{
                "name": "用户评分",
                "weight": 1
            }, {
                "name": "花费",
                "weight": 2
            }]
        score.sort(key=lambda x: (x["weight"]))
        score_maxormin = {
            "用户评分": [1, "", "+", "+"],
            "好评率": [1, "", "+", "+"],
            "花费": [-1, "元", "+", "+"],
            "执行时间": [-1, "秒", "+", "max"],
            "最长响应时间": [-1, "秒", "+", "max"],
            "可靠度": [1, "", "*", "min"]
        }
        # todo gym:这里之后加上，现在先用固定的
        # rs = requests.get(settings.quality + "qualityIndex/list")
        # rs = json.loads(rs.text)
        # qualityname2index = dict()  # 因为需要按index查指标值
        # for r in rs:
        #     def editcombineMode(combineMode):
        #         cMode = combineMode
        #         if combineMode == "SUM":
        #             cMode = "+"
        #         if combineMode == "MAX":
        #             cMode = "max"
        #         if combineMode == "MIN":
        #             cMode = "min"
        #         return cMode
        #
        #     qualityname2index[r["name"]] = r["indexId"]
        #     if not r["positive"]:
        #         positive = -1
        #     else:
        #         positive = 1
        #     # TODO 这里还没改
        #     combineModeS = editcombineMode(r["combineMode"])
        #     combineModeP = editcombineMode(r["combineMode"])  # 并行
        #     h = [positive, r["unit"], combineModeS, combineModeP]
        #     score_maxormin[r["name"]] = h
        score_names = [i["name"] for i in score]
        score_calc_method = [[score_maxormin[i["name"]][2], score_maxormin[i["name"]][3]] for i in score]  # 计算方式
        # 权重 TODO 权重归一化方式可能还有问题 处理办法：加法 算上几个就除几个，然后再乘权值 乘法 乘完再乘权值
        # score_weights = [score_maxormin[i["name"]][0] * i["weight"] for i in score]
        score_weights = [score_maxormin[i["name"]][0] * math.pow(100, -i["weight"] + 1) for i in score]

        # 寻找与需求模式相对应的服务模式 并查询指标
        # rplist存的是rpidlist,末尾加上额外的意图
        splist = []  # 长度是len（rplist）,通过关联矩阵找每个rp对应的splist，每个原子需求对应的slist
        mdlist = []  # 和splist对应 匹配度
        values = [[] for _ in range(len(score_names))]
        spconstraint = [[] for _ in range(len(constraint_name))] #sp对应的约束
        splist_quality = [[] for _ in range(len(score_names))]

        print("cons: ", cons)

        def add_cons(isSP=False):
            for sn, cons in zip(sp_names, sp_conss):
                flag = False
                for enum in enumlist: #检查枚举类型行不行，没有/不行就填[]
                    if enum["rpid"][j] == 1:
                        if enum["constraintname"] == "源领域":
                            continue
                        if enum["constraintname"] not in cons: #这个服务模式没有对应的需求模式对应的需求的此枚举类型约束
                            # gym 这里加了三行 不然为[]
                            flag = False
                            break
                        elif isinstance(cons[enum["constraintname"]], list): #有这个枚举类型约束，且是数组。如果不包含约束值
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
                        # todo gym：这肯定不对，对服务模式检查每一个约束，应该只检查对应的吧！
                    for i in range(len(constraint_name)):
                        if (constraint_name[i] in cons) and (cons[constraint_name[i]] is not None): # 服务模式的的约束有此范围约束类型，并且值不为空
                            if re.search("-", str(cons[constraint_name[i]])): # 服务模式的约束值有-  例如3-4天
                                x = cons[constraint_name[i]].split("-")[1] #x=4天
                                if re.search("小时", x):
                                    x = float(x.split("小时")[0])
                                else:
                                    x = float(x.split("天")[0]) * 24 #x=4*24
                            else: # 服务模式的约束值没有有-  例如4天
                                x = cons[constraint_name[i]] #x=4天
                                if re.search("小时", str(x)):
                                    x = float(x.split("小时")[0])
                                elif re.search("天", str(x)):
                                    x = float(x.split("天")[0]) * 24 #x=4*24
                                x = float(x)
                            spconstraint[i][-1].append(x) #添加sp的约束x
                        else:
                            spconstraint[i][-1].append(0.0) # 对应的服务模式没有这个

                    for i in range(len(score_names)):
                        hehe = False
                        # todo gym:sp约束里面只包含"人均消费", "花费", "门票"，"评分"这几类吗
                        if score_names[i] == "花费":
                            names = ["人均消费", "花费", "门票"]
                        else:
                            names = ["评分"]
                        for name in names:
                            if (name in cons) and (cons[name] is not None):
                                x = float(cons[name])
                                splist_quality[i][-1].append(x)
                                values[i].append(x)
                                hehe = True
                                break
                        if not hehe: #约束里没找到优化目标
                            splist_quality[i][-1].append(0.0)
                            values[i].append(0.0)

        print("spconstraint: ", spconstraint)
        tim = time.time()
        for j in range(len(rplist)):  # TODO 这里加单个服务 目前已经有了
            if not re.search('extra', rplist[j]) and not re.search('Gateway', rplist[j]):
                splist.append([])
                mdlist.append([])

                rpsp_record_list = matchingmatrix.find_md(rplist[j], context, strategy, pos)
                sp_names = []
                sp_conss = []
                print("rpsp_record_list: ", rpsp_record_list)
                for rpsp_record in rpsp_record_list:
                    splist[-1].append(rpsp_record["spId"])
                    mdlist[-1].append(rpsp_record["p"])
                    # sn, con = nouse.selectservicename(str(rpsp_record["spId"]),
                    #                                   pos)  # 查询指标（服务模式/服务都可以查） todo gym:可以通过领域检索
                    sn,con= nouse.selectsp(str(rpsp_record["spId"]))
                    sp_names.append(sn[0])  # 通过sname搜索，得到的都一样，假设sname一样，cons也一样
                    sp_conss.append(con[0])

                for i in range(len(constraint_name)):
                    spconstraint[i].append([])
                for i in range(len(score_names)):
                    splist_quality[i].append([])
                add_cons(True)
            else:
                # 在这里查询单独的意图对应的服务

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
                    sp_names, sp_conss = nouse.selectservicename(rplist[j].split(":")[1], pos)
                    add_cons()
        print(values)
        for i in range(len(score_names)):
            max_value = max(values[i])
            if max_value != 0:
                score_weights[i] = score_weights[i] / max_value
                # splist_quality[-1].append(random.uniform(0, 5))
        print("splist: ", splist)
        print("splist_quality: ", splist_quality)
        print("spconstraint: ", spconstraint)
        print("cons: ", cons)

        # 匹配算法
        diminsion = len(splist_quality[0])
        if strategy["optimization"] == "人工蜂群算法":
            analyzer = ABC(splist_quality, cons, spconstraint, score_weights, score_calc_method, sequence, rplist,
                           splist,
                           mdlist, constraint_list, pos)
            # 取得是splist中的哪一个sp
            mapped_scores, mapped_splists = analyzer.start()
        elif strategy["optimization"] == "遗传算法":
            an = {
                "encoding": "RI",
            }
            mapped_scores, mapped_splists = optimization.algorthm(splist_quality, cons, spconstraint, an, score_weights,
                                                                  score_calc_method, sequence, rplist, splist, mdlist,
                                                                  constraint_list)
        elif strategy["optimization"] == "差分进化算法":
            an = {
                "encoding": "RI"
            }
            mapped_scores, mapped_splists = optimization.algorthm(splist_quality, cons, spconstraint, an, score_weights,
                                                                  score_calc_method, sequence, rplist, splist, mdlist,
                                                                  constraint_list)
        elif strategy["optimization"] == "禁忌搜索算法":
            mapped_scores, mapped_splists = optimization.ts(splist_quality, cons, spconstraint, score_weights,
                                                            score_calc_method, sequence, rplist, splist, mdlist,
                                                            constraint_list)

        elif strategy["optimization"] == "贪心算法":
            mapped_scores, mapped_splists = optimization.greedy(splist_quality, cons, spconstraint, score_weights,
                                                                score_calc_method, sequence, rplist, splist, mdlist,
                                                                constraint_list)

        print("mapped_scores: ", mapped_scores)
        print("mapped_splists: ", mapped_splists)

        return mapped_scores, mapped_splists, score_maxormin, score_names, score, strategy, rplist, splist, mdlist, constraint_list, diminsion, enumlist, cons, consname, spconstraint, units, constraint_name, goal2name, sequence

    response = dict()

    try:
        pos = "node"
        selectscon = settings.spurl + "selectscon"
        selectsp = settings.spurl + "selectsp?spid="
        findspbyall = settings.spurl + "findspbyall"
        insertsseq = settings.spurl + "insertsseq"
        mapped_scores, mapped_splists, score_maxormin, score_names, score, strategy, rplist, splist, mdlist, constraint_list, diminsion, enumlist, cons, consname, spconstraint, units, constraint_name, goal2name, sequence = trys(
            webdata, pos)


    except:
        response['msg'] = "没有合适的服务方案"
        return JsonResponse(response)

    if not mapped_scores:
        response['msg'] = "没有合适的服务方案"
        return JsonResponse(response)

    # TODO k个方案排序
    # gym：后面代码都一样了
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

        # print("cons: ", cons)
        # print("spconstraint_name: ", constraint_name)
        # print("spconstraint: ", spconstraint)
        # print("mapped_splist: ", mapped_splist)
        # print("consname", consname)

        save_path = save + chr(num)
        x, sequence, matched_answer, md_answer = nouse.make_sequence(rplist, splist, mdlist, constraint_list,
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
        for dic in enumlist:  # TODO 枚举数据加入dicset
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
                    # if constarintname in qualityname2index:
                    #     indexId = qualityname2index[constarintname]
                    #     if mdlist[i][0] == 0:
                    #         r = requests.get(settings.quality + "serviceIndex/" + str(splist[i][mapped_splist[i]]) + "/" + str(indexId))
                    #     else:
                    #         r = requests.get(settings.quality + "serviceIndex/" + str(splist[i][mapped_splist[i]]) + "/" + str(indexId))  # TODO 查询服务模式的指标
                    #
                    #     r = json.loads(r.text)
                    #     if int(r["value"]) == 0:
                    #         r["value"] = "奔驰"
                    #     else:
                    #         r["value"] = "宝马"
                    #     dic["value"] = r["value"]
                    # else:
                    #     pass
                    # if str(dic) not in dicset:
                    #     dicset.add(str(dic))
                    #     answer_cons_list.append(dic)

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
        goal2spname = []  # TODO 保存匹配详情这里已经有单个服务
        for key, value in matched_answer.items():
            if not re.search("service", value):
                r = requests.get(selectsp + value[:-2])
                r = json.loads(r.text)
                dic = {
                    "goalname": goal2name[int(key)],
                    "spname": r["spName"],
                    "md": md_answer[key]
                }
                # goal2spname[goal2name[int(key)]] = r["spName"]
            else:
                dic = {
                    "goalname": goal2name[int(key)],
                    "spname": value.split("-")[1],
                    "md": 0
                }
                # goal2spname[goal2name[int(key)]] = value.split("-")[1]
            goal2spname.append(dic)

        print("goal2spname: ", goal2spname)
        postdata = {
            "sid": save_path,
            "srpsp": str(matched_answer),
            "srpspname": str(goal2spname),
            "cons": str(answer_cons_list),
            "score": str(mapped_score)
        }
        print("insertsolution", postdata)
        r = requests.post(settings.spurl + "insertsolution", data=json.dumps(postdata),
                          headers={"content-type": "application/json"})
        print("insertsolution", r.text)
        r = union(x)
        bpmn = r["bpmn"]
        for seq in sequence:
            for s in sequence[seq]:
                if not re.search("service", s[1]):
                    postdata = {
                        "sid": save_path,
                        "spid": s[1][:-2],
                        "seq": seq
                    }
                    r = requests.post(insertsseq, data=json.dumps(postdata),
                                      headers={"content-type": "application/json"})
                    # 查询服务模式对应的服务，并插入表中
                    postdata = {
                        "spId": s[1][:-2],
                        "spName": "",
                        "spFunc": "",
                        "spField": ""
                    }
                    r = requests.post(findspbyall, data=json.dumps(postdata),
                                      headers={"content-type": "application/json"})
                    service_set = set(json.loads(r.text)[0]["spProcess"].split(","))
                    for service in service_set:
                        postdata = {
                            "sid": save_path,
                            "spid": service,
                            "seq": seq
                        }
                        r = requests.post(insertsseq, data=json.dumps(postdata),
                                          headers={"content-type": "application/json"})
                else:
                    service = s[1].split("-")[2]
                    postdata = {
                        "sid": save_path,
                        "spid": service,
                        "seq": seq
                    }
                    r = requests.post(insertsseq, data=json.dumps(postdata),
                                      headers={"content-type": "application/json"})

        postdata = json.dumps({
            "id": save_path,
            "name": requireRootName,
            "bpmn": bpmn
        })
        r = requests.post(settings.activiti + "add_new_process", data=postdata,
                          headers={"content-type": "application/json"})
        response['msg'] = str(r.text)
        matched_answer["cons"] = answer_cons_list
        matched_answer["score"] = mapped_score
        matched_answers.append(matched_answer)
        num += 1

    response['savepath'] = save
    response['answer'] = matched_answers
    # response['url'] = flowable + 'modeler.html?modelId=' + save
    response['url'] = settings.solution_url + "?savepath=" + save + "&requireId=" + str(requireId) \
                      + "&solutionId=" + str(solutionId)
    response['error_num'] = 0
    # 调用r  修改 r的字段

    return JsonResponse(response)


@require_http_methods(["POST"])
def getrequest_center(request):
    webdata = request.body

    webdata = json.loads(webdata.decode())

    requireId = webdata["requireId"]
    solutionId = webdata["solutionId"]

    if "requireRootName" not in webdata:
        requireRootName = "健康养老"
    else:
        requireRootName = webdata["requireRootName"]

    def trys(webdata, pos):
        if "strategy" not in webdata:
            strategy = {
                "topk": 10,
                "threshold": 0.5,
                "optimization": "人工蜂群算法",
                "k": 10
            }
        else:
            strategy = webdata["strategy"]
        if "contexts" not in webdata:
            webdata["contexts"] = {}
        i = 0
        context = str(webdata["contexts"])

        print("pos: ", pos)
        x = Analy(context, strategy, pos)
        constraint_list, goalid_rpid, sequence, rplist, cons, constraint_name, consname, goal2name, \
        units, enumlist = x.analy(webdata)
        # print("constraint_list: ", constraint_list)
        # print("goalid_rpid: ", goalid_rpid)
        # print("sequence: ", sequence)

        score = webdata["targetTree"]["goal"]["optTargets"]
        if len(score) == 0:
            score = [{
                "name": "价格",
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

                r = matchingmatrix.find_md(rplist[j], context, strategy, pos)
                sns = []
                conss = []
                print("r: ", r)
                for dic in r:
                    splist[-1].append(dic["spId"])
                    mdlist[-1].append(dic["p"])
                    sn, con = nouse.selectservicename(str(dic["spId"]), pos)  # 查询指标（服务模式/服务都可以查）
                    print("---------------", sn, con)
                    sns.append(sn[0])
                    conss.append(con[0])

                for i in range(len(constraint_name)):
                    spconstraint[i].append([])
                for i in range(len(score_names)):
                    splist_quality[i].append([])
                add_cons(True)
            else:
                # 在这里查询意图对应的服务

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
                    sns, conss = nouse.selectservicename(rplist[j].split(":")[1], pos)
                    add_cons()
        # print("time2: ", time.time() - tim)
        # print(splist)
        # print("spconstraint: ", spconstraint)
        # print(splist_quality)
        print(values)
        for i in range(len(score_names)):
            max_value = max(values[i])
            if max_value != 0:
                score_weights[i] = score_weights[i] / max_value
                # splist_quality[-1].append(random.uniform(0, 5))
        print("splist: ", splist)
        print("splist_quality: ", splist_quality)

        # 匹配算法
        diminsion = len(splist_quality[0])
        if strategy["optimization"] == "人工蜂群算法":
            x = ABC(splist_quality, cons, spconstraint, score_weights, score_calc_method, sequence, rplist, splist,
                    mdlist, constraint_list, pos)
            # 取得是splist中的哪一个sp
            mapped_scores, mapped_splists = x.start()
        elif strategy["optimization"] == "遗传算法":
            an = {
                "encoding": "RI",
            }
            mapped_scores, mapped_splists = optimization.algorthm(splist_quality, cons, spconstraint, an, score_weights,
                                                                  score_calc_method, sequence, rplist, splist, mdlist,
                                                                  constraint_list)
        elif strategy["optimization"] == "差分进化算法":
            an = {
                "encoding": "RI"
            }
            mapped_scores, mapped_splists = optimization.algorthm(splist_quality, cons, spconstraint, an, score_weights,
                                                                  score_calc_method, sequence, rplist, splist, mdlist,
                                                                  constraint_list)
        elif strategy["optimization"] == "禁忌搜索算法":
            mapped_scores, mapped_splists = optimization.ts(splist_quality, cons, spconstraint, score_weights,
                                                            score_calc_method, sequence, rplist, splist, mdlist,
                                                            constraint_list)

        elif strategy["optimization"] == "贪心算法":
            mapped_scores, mapped_splists = optimization.greedy(splist_quality, cons, spconstraint, score_weights,
                                                                score_calc_method, sequence, rplist, splist, mdlist,
                                                                constraint_list)

        print("mapped_scores: ", mapped_scores)
        print("mapped_splists: ", mapped_splists)

        return mapped_scores, mapped_splists, score_maxormin, score_names, score, strategy, rplist, splist, mdlist, constraint_list, diminsion, enumlist, cons, consname, spconstraint, units, constraint_name, goal2name, sequence

    response = dict()
    try:
        mapped_scores, mapped_splists, score_maxormin, score_names, score, strategy, rplist, splist, mdlist, constraint_list, diminsion, enumlist, cons, consname, spconstraint, units, constraint_name, goal2name, sequence = trys(
            webdata, "center")
        pos = "center"

        selectscon = settings.spurl_center
        selectscon = settings.spurl + "selectscon"
        selectsp = settings.spurl_center + "query/sp?spid="
        findspbyall = settings.spurl + "findspbyall"
        insertsseq = settings.spurl_center + "insert/rpsprecord"

    except Exception as e:
        response['msg'] = e
        response['requireId'] = requireId
        response['solutionId'] = solutionId
        return JsonResponse(response)

    if not mapped_scores:
        response['msg'] = "没有合适的服务方案"
        response['requireId'] = requireId
        response['solutionId'] = solutionId
        return JsonResponse(response)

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

        # print("cons: ", cons)
        # print("spconstraint_name: ", constraint_name)
        # print("spconstraint: ", spconstraint)
        # print("mapped_splist: ", mapped_splist)
        # print("consname", consname)

        save_path = save + chr(num)
        x, sequence, matched_answer, md_answer = nouse.make_sequence(rplist, splist, mdlist, constraint_list,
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
        for dic in enumlist:  # TODO 枚举数据加入dicset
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
                    # if constarintname in qualityname2index:
                    #     indexId = qualityname2index[constarintname]
                    #     if mdlist[i][0] == 0:
                    #         r = requests.get(settings.quality + "serviceIndex/" + str(splist[i][mapped_splist[i]]) + "/" + str(indexId))
                    #     else:
                    #         r = requests.get(settings.quality + "serviceIndex/" + str(splist[i][mapped_splist[i]]) + "/" + str(indexId))  # TODO 查询服务模式的指标
                    #
                    #     r = json.loads(r.text)
                    #     if int(r["value"]) == 0:
                    #         r["value"] = "奔驰"
                    #     else:
                    #         r["value"] = "宝马"
                    #     dic["value"] = r["value"]
                    # else:
                    #     pass
                    # if str(dic) not in dicset:
                    #     dicset.add(str(dic))
                    #     answer_cons_list.append(dic)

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
        goal2spname = []  # TODO 保存匹配详情这里已经有单个服务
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
                # goal2spname[goal2name[int(key)]] = r["spName"]
            else:
                dic = {
                    "goalname": goal2name[int(key)],
                    "spname": value.split("-")[1],
                    "md": 0
                }
                # goal2spname[goal2name[int(key)]] = value.split("-")[1]
            goal2spname.append(dic)

        print("goal2spname: ", goal2spname)
        postdata = {
            "sid": save_path,
            "srpsp": str(matched_answer),
            "srpspname": str(goal2spname),
            "cons": str(answer_cons_list),
            "score": str(mapped_score)
        }
        print("insertsolution", postdata)
        r = requests.post(settings.spurl + "insertsolution", data=json.dumps(postdata),
                          headers={"content-type": "application/json"})
        print("insertsolution", r.text)
        r = union(x)
        bpmn = r["bpmn"]
        for seq in sequence:
            for s in sequence[seq]:
                if not re.search("service", s[1]):
                    postdata = {
                        "sid": save_path,
                        "spid": s[1][:-2],
                        "seq": seq
                    }
                    r = requests.post(insertsseq, data=json.dumps(postdata),
                                      headers={"content-type": "application/json"})
                    # 查询服务模式对应的服务，并插入表中
                    # postdata = {
                    #     "spId": s[1][:-2],
                    #     "spName": "",
                    #     "spFunc": "",
                    #     "spField": ""
                    # }
                    # r = requests.post(findspbyall, data=json.dumps(postdata),
                    #                   headers={"content-type": "application/json"})   # 目前是在自己这里查询的
                    # # r = requests.get(selectsp + str(s[1][:-2]))
                    # r = json.loads(r.text)
                    # print(r)
                    # # if "spName" not in r:
                    # #     r["spProcess"] = r["sp_process"]
                    # service_set = set(r[0]["spProcess"].split(","))
                    # for service in service_set:
                    #     postdata = {
                    #         "sid": save_path,
                    #         "spid": service,
                    #         "seq": seq
                    #     }
                    #     r = requests.post(insertsseq, data=json.dumps(postdata),
                    #                       headers={"content-type": "application/json"})
                else:
                    service = s[1].split("-")[2]
                    postdata = {
                        "sid": save_path,
                        "spid": service,
                        "seq": seq
                    }
                    r = requests.post(insertsseq, data=json.dumps(postdata),
                                      headers={"content-type": "application/json"})

        postdata = json.dumps({
            "id": save_path,
            "name": requireRootName,
            "bpmn": bpmn
        })
        r = requests.post(settings.activiti + "add_new_process", data=postdata,
                          headers={"content-type": "application/json"})
        response['msg'] = str(r.text)
        matched_answer["cons"] = answer_cons_list
        matched_answer["score"] = mapped_score
        matched_answers.append(matched_answer)
        num += 1

    response['savepath'] = save
    response['answer'] = matched_answers
    # response['url'] = flowable + 'modeler.html?modelId=' + save
    response['url'] = settings.solution_url + "?savepath=" + save + "&requireId=" + str(requireId) \
                      + "&solutionId=" + str(solutionId)
    response['error_num'] = 0
    print(response)

    return JsonResponse(response)


@require_http_methods(["GET"])
def updatep(request):
    pass
    # response = {}
    # context = dict()
    # postdata = json.dumps({
    #     "rpId": "",
    #     "spId": "",
    #     "context": "{}"
    # })
    # r = requests.post(settings.spurl + "findtimesandp", data=postdata,
    #                   headers={"content-type": "application/json"})
    # r = json.loads(r.text)
    # print(r)
    # for record in r:
    #     if record["context"] in context:
    #         context[record["context"]].append(record)
    #     else:
    #         context[record["context"]] = [record]
    # for cont in context:
    #     times = 0
    #     records = context[cont]
    #     for record in records:
    #         times = times + record["times"]
    #     for record in records:
    #         record["p"] = record["times"] / times
    #         postdata = json.dumps(record)
    #         r = requests.post(settings.spurl + "updatep", data=postdata,
    #                           headers={"content-type": "application/json"})
    #         print(r)
    # response['msg'] = "success"
    # response['error_num'] = 0
    # return JsonResponse(response)


@require_http_methods(["GET"])
def runsp(request):
    response = {}
    try:
        inputfile = request.GET.get('inputfile')
        username = request.GET.get('username')
        if not username:
            username = "spdesioner"
        new_file = requests.get(settings.activiti + "find_model_source?id=%s" % inputfile)
        new_file = new_file.text
        doc = parseString(new_file)
        root = doc.documentElement
        process = root.getElementsByTagName('process')[0]
        diagram = root.getElementsByTagName('bpmndi:BPMNDiagram')
        plane = diagram[0].getElementsByTagName('bpmndi:BPMNPlane')
        shapes = plane[0].getElementsByTagName('bpmndi:BPMNShape')
        edges = plane[0].getElementsByTagName('bpmndi:BPMNEdge')
        nodes = process.childNodes
        for node in nodes:
            if node.nodeType != 3:
                node.setAttribute("id", "_" + str(node.getAttribute("id")))
        for shape in shapes:
            shape.setAttribute("bpmnElement", "_" + str(shape.getAttribute("bpmnElement")))
        for edge in edges:
            edge.setAttribute("bpmnElement", "_" + str(edge.getAttribute("bpmnElement")))
        tranform = str(html.unescape(doc.toxml()))
        tranform = hehe(text=tranform)

        postdata = {"bpmn": str(tranform), "username": username}
        # 这里调用有问题
        postdata = json.dumps(postdata)
        r = requests.post(settings.deploy + inputfile, data=postdata,
                          headers={"content-type": "application/json"})
        response['msg'] = "success"
        response['error_num'] = 0
    except Exception as e:
        response['msg'] = str(e)
        response['error_num'] = 1
    return JsonResponse(response)


@require_http_methods(["GET"])
def addmodel(request):
    name = request.GET.get('name')
    if not name:
        name = "新流程"
    response = {}
    save = str(time.time())
    r = requests.get(settings.activiti + 'add_new_model?id=' + save + '&name=' + name)
    response['msg'] = str(r.text)
    response['url'] = settings.flowable + 'modeler.html?modelId=' + save
    return JsonResponse(response)


@require_http_methods(["GET"])
def build_matching_matrix(request):
    start = time.clock()
    # todo gym：这里参数应该改成可配置的，或者和自动选择center数量
    continuous = 2
    centers = 6
    discrete = 7

    # 读取数据
    r = requests.get(settings.spurl + "getAllLogs")

    # 时间节点
    # 死数据
    # time1 = (2019, 10, 15, 0, 0, 0, 0, 0, 0)
    # time2 = (2019, 11, 15, 0, 0, 0, 0, 0, 0)
    # past = time.mktime(time1)
    # now = time.mktime(time2)
    # 从参数获取
    past = request.GET.get("past").split("-")
    now = request.GET.get("now").split("-")
    past = time.mktime(tuple([int(i) for i in past] + [0, 0, 0, 0, 0, 0]))
    now = time.mktime(tuple([int(i) for i in now] + [0, 0, 0, 0, 0, 0]))

    rr = json.loads(r.text)

    context = list(rr[0].keys())[
              3:]  # ['age', 'temperature', 'sex', 'occupation', 'education', 'day', 'holiday', 'indoor', 'weather']

    # 列表字典分段
    rr.sort(key=itemgetter("solutionid"))  # 安装solutionid排序
    response = dict()
    X_dict, _X_dict, date_list_dict = matchingmatrix.getdict(rr, continuous, discrete, past, now)
    response["number"] = 0
    response["score"] = 0
    # 一个key是一对rp-sp，遍历每一个key
    for key in X_dict.keys():
        X = X_dict[key]
        _X = _X_dict[key]
        date_list = date_list_dict[key]
        # X, _X, context, date_list = matchingmatrix.makeRandX(centers, continuous, discrete)
        if len(X) > 0:
            json_list, json_model = matchingmatrix.construct_clusters(X, _X, context, date_list,
                                                                      centers, continuous, discrete)
            postdata = {
                "rpId": key[0],
                "spId": key[1]
            }
            postdata = json.dumps(postdata)
            # 先删掉这对（rp-sp）的记录
            r = requests.post(settings.spurl + "delrecord", data=postdata,
                              headers={"content-type": "application/json"})

            for _json in json_list:
                postdata = {
                    "rpId": key[0],
                    "spId": key[1],
                    "times": _json[1],
                    "context": _json[0],
                    "p": _json[2],
                }
                postdata = json.dumps(postdata)
                r = requests.post(settings.spurl + "insertrecord", data=postdata,
                                  headers={"content-type": "application/json"})

            json_model["rpId"] = key[0]
            json_model["spId"] = key[1]
            r = requests.post(settings.spurl + "deletemodel", data=json.dumps(json_model),
                              headers={"content-type": "application/json"})
            r = requests.post(settings.spurl + "insertmodel", data=json.dumps(json_model),
                              headers={"content-type": "application/json"})
            end = time.clock()
            print('finish all in %s' % str(end - start))

            response["number"] = len(json_list)
            response["score"] = json_model["score"]
    return JsonResponse(response)


@require_http_methods(["GET"])
def update_matching_matrix(request):
    start = time.clock()
    continuous = 2
    centers = 6
    discrete = 7

    # 读取数据
    r = requests.get(settings.spurl + "getAllLogs")
    print(r)
    # 时间节点
    time1 = (2019, 10, 15, 0, 0, 0, 0, 0, 0)
    time2 = (2019, 11, 15, 0, 0, 0, 0, 0, 0)
    past = time.mktime(time1)
    now = time.mktime(time2)
    # past = request.GET.get("past").split("-")
    # now = request.GET.get("now").split("-")
    # past = time.mktime(tuple([int(i) for i in past] + [0, 0, 0, 0, 0, 0]))
    # now = time.mktime(tuple([int(i) for i in now] + [0, 0, 0, 0, 0, 0]))

    rr = json.loads(r.text)

    rr.sort(key=itemgetter("solutionid"))
    context = list(rr[0].keys())[3:]
    response = dict()
    X_dict, _X_dict, date_list_dict, X_old_dict, _X_old_dict, date_list_old_dict = \
        matchingmatrix.getdictandold(rr, continuous, discrete, past, now)

    for key in X_dict.keys():
        X = X_dict[key]
        _X = _X_dict[key]
        date_list = date_list_dict[key]
        X_old = X_old_dict[key]
        _X_old = _X_old_dict[key]
        date_list_old = date_list_old_dict[key]
        modelkey = {
            "rpId": key[0],
            "spId": key[1]
        }
        # 读取模型
        r = requests.post(settings.spurl + "selectmodel", data=json.dumps(modelkey),
                          headers={"content-type": "application/json"})
        r = json.loads(r.text)
        models = list()
        models.append(bytes(r["enc"], encoding="iso-8859-1"))
        models.append(bytes(r["pca"], encoding="iso-8859-1"))
        models.append(bytes(r["model"], encoding="iso-8859-1"))

        modelkey["context"] = "{}"
        # 读取之前的数据
        rr = requests.post(settings.spurl + "findtimesandp", data=json.dumps(modelkey),
                           headers={"content-type": "application/json"})
        rr = json.loads(rr.text)
        context_old = dict()
        for dic in rr:
            context_old[dic["context"]] = dic["p"]

        # X_old, _X_old, context, date_list_old = matchingmatrix.makeRandX(centers, continuous, discrete)
        # X, _X, context, date_list = matchingmatrix.makeRandX(centers, continuous, discrete, seed=12)

        json_list, json_model = matchingmatrix.update_clusters(X, _X, context, date_list, centers, continuous, discrete,
                                                               X_old, _X_old, date_list_old, models, r["score"])

        for i in range(len(json_list)):
            if json_list[i][0] in context_old:
                if json_list[i][2] == context_old[json_list[i][0]]:
                    json_list[i].append("not")
                else:
                    json_list[i].append("edit")
            else:
                json_list[i].append("new")
        print(json_list)

        json_model["rpId"] = key[0]
        json_model["spId"] = key[1]
        # 更新
        r = requests.post(settings.spurl + "updatemodel", data=json.dumps(json_model),
                          headers={"content-type": "application/json"})

        # 删除
        postdata = {
            "rpId": key[0],
            "spId": key[1]
        }
        postdata = json.dumps(postdata)
        r = requests.post(settings.spurl + "delrecord", data=postdata,
                          headers={"content-type": "application/json"})
        # print(r.text)
        for _json in json_list:
            postdata = {
                "rpId": key[0],
                "spId": key[1],
                "times": _json[1],
                "context": _json[0],
                "p": _json[2],
                "renew": _json[3]
            }
            postdata = json.dumps(postdata)
            r = requests.post(settings.spurl + "insertrecord", data=postdata,
                              headers={"content-type": "application/json"})

        end = time.clock()
        print('finish all in %s' % str(end - start))
        response["context"] = json.dumps(json_list)
        response["number"] = len(json_list)
        response["score"] = json_model["score"]
    return JsonResponse(response)


@require_http_methods(["GET"])
def makeX(request):
    """
    接口：随机生成一些log，插入语句保存在a.txt和b.txt
    continuous = 2 是连续的特征数:年龄 温度
    centers = 6 是聚类的中心数量
    discrete = 7 是离散的特征数:性别 职业 学历 一天的时间段 节假日 室内室外 天气
    :param request:
    :return:
    """
    continuous = 2
    centers = 6
    discrete = 7
    X, _X, context, date_list = matchingmatrix.makeRandX(centers, continuous, discrete)
    print(X.shape)
    print(_X.shape)
    X_pre = np.hstack((X, _X))
    f = open("a.txt", "w")
    for i in range(len(X_pre)):
        s = "(" + "'" + str(i) + "', '1', " + str(date_list[i]) + ", "
        for k in range(continuous):
            s = s + X_pre[i][k] + ', '
        for k in range(continuous, continuous + discrete - 1):
            s = s + "'" + X_pre[i][k] + "', "
        s = s + "'" + X_pre[i][continuous + discrete - 1] + "'"
        s = s + ');'
        f.write("INSERT INTO `logs` VALUES " + s + '\r\n')
    f.close()

    time1 = (2019, 11, 15, 0, 0, 0, 0, 0, 0)
    time2 = (2019, 12, 15, 0, 0, 0, 0, 0, 0)
    X, _X, context, date_list = matchingmatrix.makeRandX(1, continuous, discrete,
                                                         seed=14, n_samples=200, time1=time1, time2=time2)
    X_pre = np.hstack((X, _X))
    f = open("b.txt", "w")
    for i in range(len(X_pre)):
        s = "(" + "'" + str(i + 1000) + "', '1', " + str(date_list[i]) + ", "
        for k in range(continuous):
            s = s + X_pre[i][k] + ', '
        for k in range(continuous, continuous + discrete):
            s = s + "'" + X_pre[i][k] + "', "
        s = s + ');'
        f.write("'INSERT INTO `logs` VALUES " + s + '\r\n')
    f.close()
    return HttpResponse("success")


@require_http_methods(["GET"])
def test(request):
    rp = "1"
    context = {
        "age": "28.0",
        "temperature": "23.0",
        "sex": "男",
        "occupation": "老师",
        "education": "高中",
        "day": "下午",
        "holiday": "节假日",
        "indoor": "室外",
        "weather": "雨天"
    }
    strategy = {
        "strategy": "without"
    }
    matchingmatrix.find_md(rp, str(context), strategy)
    return HttpResponse("success")


@require_http_methods(["GET"])
def searchspservice(request):
    # TODO 前端加上更新sp的service
    spid = request.GET.get("spid")
    sid_set = set()
    load_path = requests.get(settings.activiti + "find_model_source?id=" + spid)
    load_path = load_path.text
    doc = parseString(load_path)
    root = doc.documentElement
    process = root.getElementsByTagName('process')[0]
    # subprocess = process.getElementsByTagName("subprocess")[0]
    servicetasks = process.getElementsByTagName("serviceTask")
    for servicetask in servicetasks:
        pass
    usertasks = process.getElementsByTagName("userTask")
    for usertask in usertasks:
        if usertask.hasAttribute("flowable:formKey"):
            sid = usertask.getAttribute("flowable:formKey")
            sid_set.add(str(sid))
    postdata = {
        "spId": spid,
        "spProcess": ','.join(sid_set)
    }
    r = requests.post(settings.spurl + "upsp", data=json.dumps(postdata),
                      headers={"content-type": "application/json"})
    print(r.text)
    return HttpResponse("success")


@require_http_methods(["POST"])
def matchinginitialvalue(request):
    """
    设置rp-sp匹配算法的初始值
    :param request:
    :return: topk、k、optimization、threshold
    其中threshold是计算的的，其他是设置的
    """
    webdata = request.body
    webdata = json.loads(webdata.decode())
    success = webdata["success"]
    extra = webdata["extra"]
    if "center" not in webdata:
        webdata["center"] = "0"
    if "contexts" in webdata:
        context = webdata["contexts"]
    else:
        context = {}
    k = 0
    thresholdk = 0
    threshold = 0
    for rps in success:
        rpid = rps["rps"]["info"]["rpId"]
        postdata = {
            "rpId": rpid,
            "context": str(context)
        }
        postdata = json.dumps(postdata)
        print(postdata)
        if webdata["center"] == "0":
            rs = requests.post(settings.spurl + "findtimesandp", data=postdata,
                               headers={"content-type": "application/json"})
            rs = json.loads(rs.text)
            print(rs)
        else:
            rs = requests.get(settings.spurl_center + "query/rpsprecord?rpid=" + str(rpid) + "&context=" + str(context))
            rs = json.loads(rs.text)
        print(rs)
        for r in rs:
            thresholdk += 1
            threshold += r["p"]
    threshold = threshold / thresholdk
    response = dict()
    response["topk"] = 10
    response["k"] = 10
    response["threshold"] = threshold
    response["optimization"] = "贪心算法"
    return JsonResponse(response)
