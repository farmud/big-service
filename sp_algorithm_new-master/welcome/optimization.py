import numpy as np
import geatpy as ea
from . import nouse
import collections


class Problem(ea.Problem):  # 继承Problem父类
    def __init__(self, weights, cons, spconstraint, onlyone, score_weights, score_calc_method, sequence, rplist, splist,
                 mdlist, constraint_list):
        name = 'Matching'  # 初始化name（函数名称，可以随意设置）
        M = 1  # 初始化M（目标维数）
        maxormins = [-1]  # 初始化maxormins（目标最小最大化标记列表，1：最小化该目标；-1：最大化该目标）
        Dim = len(weights[0])  # 初始化Dim（决策变量维数）
        varTypes = [1] * Dim  # 初始化varTypes（决策变量的类型，元素为0表示对应的变量是连续的；1表示是离散的）
        lb = [0] * Dim  # 决策变量下界
        ub = [len(w) - 1 for w in weights[0]]  # 决策变量上界
        lbin = [1] * Dim  # 决策变量下边界
        ubin = [1] * Dim  # 决策变量上边界
        # 调用父类构造方法完成实例化
        ea.Problem.__init__(self, name, M, maxormins, Dim, varTypes, lb, ub, lbin, ubin)
        self.weights = weights
        self.cons = cons
        self.spconstraint = spconstraint
        self.punish = 1.1
        self.onlyone = onlyone
        self.score_weights = score_weights

        self.score_calc_method = score_calc_method
        self.sequence = sequence
        self.rplist = rplist
        self.splist = splist
        self.mdlist = mdlist
        self.constraint_list = constraint_list
        self.goalID2arg = dict()  # 目标ID对应constraint_list的第几个值
        for i in range(len(self.constraint_list)):
            self.goalID2arg[str(self.constraint_list[i])] = i

    def constraint_judge(self, x):
        _sum = 0
        for i in range(len(self.cons)):
            y = []
            for j in range(len(x)):
                # 第i个约束名称，第j个需求模式对应的第x[j]个服务模式的值
                y.append(self.spconstraint[i][j][int(x[j])])
            for constraint in self.cons[i]:
                a = np.dot(y, constraint[:len(x)])
                # 这边改过了
                if ((constraint[-2] == 0) and (a < constraint[-1])) or ((constraint[-2] == 1) and (a > constraint[-1])):
                    _sum += abs(a - constraint[-1]) / constraint[-1]
        return _sum

    def aimFunc(self, pop):  # 目标函数
        self.punish *= 1.1
        pop.ObjV = np.zeros((pop.sizes, 1))
        for i in self.onlyone:
            pop.Phen[:, i] = 0
        for i in range(pop.sizes):
            priority = list(map(int, pop.Phen[i, :]))
            y, sequence, matched_answer, md_answer = nouse.make_sequence(self.rplist, self.splist, self.mdlist,
                                                                         self.constraint_list,
                                                                         self.sequence, priority)
            sequence_with_x_arg = collections.OrderedDict()
            for key, values in sequence.items():
                sequence_with_x_arg[key] = []
                for value in values:
                    sequence_with_x_arg[key].append(self.goalID2arg[value[0]])

            # print(sequence_with_x_arg)  OrderedDict([(0, [0, 1])])

            _sum = []
            for k in range(len(self.weights)):
                # pri: [6000. 1000.]
                _sum.append(0)
                pri = np.array([self.weights[k][j][int(priority[j])] for j in range(len(priority))])
                for key, values in sequence_with_x_arg.items():
                    __sum = 0
                    for value in values:
                        if self.score_calc_method[k][1] == "+":
                            __sum += pri[value]
                    if self.score_calc_method[k][0] == "+":
                        _sum[k] += __sum
                if self.score_calc_method[k][0] == "+":
                    _sum[k] = _sum[k] / len(pri) * self.score_weights[k]
            # print(_sum)
            _sum = np.sum(_sum)

            if self.maxormins[0] == 1:
                pop.ObjV[i] = _sum + self.punish * self.constraint_judge(priority)
            else:
                pop.ObjV[i] = _sum - self.punish * self.constraint_judge(priority)


def algorthm(splist_quality, cons, spconstraint, an, score_weights, score_calc_method, sequence, rplist, splist, mdlist,
             constraint_list):
    # splist_quality = [
    #     [0, 1.5084917392450192, 6.509344730398538, 0.7243628666754276, 5.358820043066892, 3.656889169125855, 0.5799892477470681, 5.074357331894203, 0.3749565844198488, 4.336456836623858],
    #     [0, 0.9071301334386506, 4.24519189142514, 8.26852124672038, 1.238019611496456, 2.2323896460701453, 6.274332224055893, 9.477089424570057, 5.771029486174987, 3.9668047465078016],
    #     [0, 0.4658268061775628, 8.584684590486795, 2.8960928633167624, 1.4425508335743753, 1.1779223807836836, 3.0848182410193434, 8.161263591200314, 1.8072637992393747, 5.816001636624662],
    #     [0, 3.7239754272573125, 5.477444657095578, 0.6278897497332314, 0.5960116996623266, 2.0595871281932654, 6.803999731817859, 4.275923056694029, 3.141471703767915, 5.855618635076388],
    #     [0, 2.9976699686368233, 7.943794815224912, 6.989944337295713, 2.440965107221529, 5.74423710258671, 5.251965038114514, 8.751374955734288, 7.294452894392176, 2.8793776489018654],
    #     [0, 1.1806577825496212, 4.181228217852272, 7.571409295652494, 1.5198453466050477, 4.889631004758056, 0.3920725704743766, 6.682158565343952, 7.645708662128131, 5.730259402773839],
    #     [0, 3.1374751284809674, 6.952953662736593, 5.943698771050184, 5.798952042824922, 4.562053313014131, 8.399677805125414, 9.446810951079375, 4.7409833741964444, 6.641522054746744],
    #     [0, 7.014920213044239, 6.471288545276687, 9.930959394666342, 8.219247866097149, 2.845955320941492, 3.857914424467108, 6.686527158841882, 0.22562928055588571, 4.616952862997659],
    #     [0, 1.170957944817319, 0.589544193313104, 7.682329884725208, 1.2934022201868423, 2.4761483369691426, 3.909497031332271, 8.714219741262994, 0.8058130120013862, 4.491874009493309],
    #     [0, 8.833838264415125, 8.192798378357413, 8.639844696985152, 2.7842106451389714, 4.152965172116986, 3.587711653316248, 8.84192827198217, 9.577312039639912, 1.5092090579110895]
    # ]
    # _min = 0
    # for i in splist_quality:
    #     _min += min(i)
    # print(_min)
    # print("splist_quality: ", splist_quality)
    # print("cons: ", cons)
    # print("spconstraint: ", spconstraint)
    # print("score_weights: ", score_weights)
    # print("score_calc_method: ", score_calc_method)
    # print("sequence: ", sequence)
    # print("rplist: ", rplist)
    # print("splist: ", splist)
    # print("mdlist: ", mdlist)
    # print("constraint_list: ", constraint_list)
    onlyone = []

    for i in range(len(splist_quality[0])):
        if len(splist_quality[0][i]) == 1:
            onlyone.append(i)
            for sq in splist_quality:
                sq[i].append(sq[i][0])
            for con in spconstraint:
                con[i].append(con[i][0])

    problem = Problem(splist_quality, cons, spconstraint, onlyone, score_weights,
                      score_calc_method, sequence, rplist, splist, mdlist, constraint_list)  # 生成问题对象
    """=================================种群设置================================="""
    Encoding = an["encoding"]  # 编码方式
    NIND = 5  # 种群规模
    Field = ea.crtfld(Encoding, problem.varTypes, problem.ranges, problem.borders)  # 创建区域描述器
    population = ea.Population(Encoding, Field, NIND)  # 实例化种群对象（此时种群还没被初始化，仅仅是完成种群对象的实例化）
    """===============================算法参数设置==============================="""

    if Encoding == "P":
        myAlgorithm = ea.soea_steadyGA_templet(problem, population)  # 实例化一个算法模板对象
        myAlgorithm.MAXGEN = 20  # 最大进化代数
        myAlgorithm.recOper = ea.Xovox(XOVR=0.8)  # 设置交叉算子
        myAlgorithm.mutOper = ea.Mutinv(Pm=0.2)  # 设置变异算子
    else:
        myAlgorithm = ea.soea_DE_best_1_bin_templet(problem, population)
        myAlgorithm.MAXGEN = 20  # 最大进化代数
        myAlgorithm.mutOper.F = 0.2
        myAlgorithm.recOper.XOVR = 0.8

    myAlgorithm.drawing = 0  # 设置绘图方式（0：不绘图；1：绘制结果图；2：绘制过程动画）
    """==========================调用算法模板进行种群进化=========================="""
    [population, obj_trace, var_trace] = myAlgorithm.run()  # 执行算法模板，得到最后一代种群以及进化记录器
    # population.save()  # 把最后一代种群的信息保存到文件中
    # 输出结果
    sol = obj_trace[:, 1].tolist()
    sol_answer_arg = var_trace.tolist()
    for arg in sol_answer_arg:
        for i in range(len(arg)):
            arg[i] = int(arg[i])

    sol_new = list(set(sol))
    sol_new.sort(reverse=True)
    sol_arg_new = []
    for i in sol_new:
        sol_arg_new.append(sol_answer_arg[sol.index(i)])
    sol_new = []

    for arg_new in sol_arg_new:  # 将原目标计算出来
        sol_new.append([])
        for k in range(len(splist_quality)):
            pri = np.array([splist_quality[k][j][int(arg_new[j])] for j in range(len(arg_new))])
            sol_new[-1].append(np.sum(pri))

    print("sol_arg_new: ", sol_arg_new)
    print("sol_new: ", sol_new)
    # best_gen = np.argmin(obj_trace[:, 1])  # 记录最优种群是在哪一代
    # best_ObjV = np.min(obj_trace[:, 1])
    # print('最短路程为：%s' % best_ObjV)
    # print('最佳路线为：')
    # print(var_trace[best_gen, :])
    # # print('有效进化代数：%s' % (obj_trace.shape[0]))
    # print('最优的一代是第 %s 代' % (best_gen + 1))
    # print('评价次数：%s' % (myAlgorithm.evalsNum))
    # print('时间已过 %s 秒' % (myAlgorithm.passTime))
    # print(var_trace[best_gen, :])
    return sol_new, sol_arg_new


def ts(splist_quality, cons, spconstraint, score_weights, score_calc_method, sequence, rplist, splist, mdlist,
       constraint_list):
    # splist_quality = [
    #     [0, 1.5084917392450192, 6.509344730398538, 0.7243628666754276, 5.358820043066892, 3.656889169125855,
    #      0.5799892477470681, 5.074357331894203, 0.3749565844198488, 4.336456836623858],
    #     [0, 0.9071301334386506, 4.24519189142514, 8.26852124672038, 1.238019611496456, 2.2323896460701453,
    #      6.274332224055893, 9.477089424570057, 5.771029486174987, 3.9668047465078016],
    #     [0, 0.4658268061775628, 8.584684590486795, 2.8960928633167624, 1.4425508335743753, 1.1779223807836836,
    #      3.0848182410193434, 8.161263591200314, 1.8072637992393747, 5.816001636624662],
    #     [0, 3.7239754272573125, 5.477444657095578, 0.6278897497332314, 0.5960116996623266, 2.0595871281932654,
    #      6.803999731817859, 4.275923056694029, 3.141471703767915, 5.855618635076388],
    #     [0, 2.9976699686368233, 7.943794815224912, 6.989944337295713, 2.440965107221529, 5.74423710258671,
    #      5.251965038114514, 8.751374955734288, 7.294452894392176, 2.8793776489018654],
    #     [0, 1.1806577825496212, 4.181228217852272, 7.571409295652494, 1.5198453466050477, 4.889631004758056,
    #      0.3920725704743766, 6.682158565343952, 7.645708662128131, 5.730259402773839],
    #     [0, 3.1374751284809674, 6.952953662736593, 5.943698771050184, 5.798952042824922, 4.562053313014131,
    #      8.399677805125414, 9.446810951079375, 4.7409833741964444, 6.641522054746744],
    #     [0, 7.014920213044239, 6.471288545276687, 9.930959394666342, 8.219247866097149, 2.845955320941492,
    #      3.857914424467108, 6.686527158841882, 0.22562928055588571, 4.616952862997659],
    #     [0, 1.170957944817319, 0.589544193313104, 7.682329884725208, 1.2934022201868423, 2.4761483369691426,
    #      3.909497031332271, 8.714219741262994, 0.8058130120013862, 4.491874009493309],
    #     [0, 8.833838264415125, 8.192798378357413, 8.639844696985152, 2.7842106451389714, 4.152965172116986,
    #      3.587711653316248, 8.84192827198217, 9.577312039639912, 1.5092090579110895]
    # ]
    #
    # def calc(sol_arg):
    #     sol = [splist_quality[i][sol_arg[i]] for i in range(len(sol_arg))]
    #     return np.sum(sol)
    #
    # def find_best(candidate, r):
    #     cand_list = []
    #     for i in range(len(splist_quality[r])):
    #         _candidate = list(candidate)
    #         _candidate[r] = i
    #         cand_list.append((_candidate, calc(_candidate)))
    #     cand_list.sort(key=lambda x: (x[1]))
    #     cand_list_arg = [arg for arg, score in cand_list]
    #     cand_list_score = [score for arg, score in cand_list]
    #     return cand_list_arg, cand_list_score
    #
    # start = [np.random.randint(0, len(splist_quality[i])) for i in range(len(splist_quality))]
    # ts_table = set()
    # ts_table_dict = dict()
    # best_solution = []
    # k = 5
    # n = 500
    # candidate_set = [start for _ in range(k)]
    # candidate_set_score = [calc(i) for i in candidate_set]
    #
    # for k in range(n):
    #     ts_table_new = []
    #     for i in range(len(candidate_set)):
    #         r = np.random.randint(0, len(splist_quality))
    #         best_list, best_score_list = find_best(candidate_set[i], r)
    #         for best, best_score in zip(best_list, best_score_list):
    #             if (r, best[r]) not in ts_table:
    #                 candidate_set[i] = best
    #                 candidate_set_score[i] = best_score
    #                 ts_table_new.append((r, best, best_score))
    #                 break
    #     if len(ts_table_new) != 0:
    #         ts_table_new.sort(key=lambda x: (x[2]))
    #         ts_table_new_best = ts_table_new[0]
    #         r, best, best_score = ts_table_new_best[0], ts_table_new_best[1], ts_table_new_best[2]
    #         best_solution.append((best, best_score))
    #         ts_table.add((r, best[r]))
    #         ts_table_dict[(r, best[r])] = 0
    #     _ts_table_dict = dict(ts_table_dict)
    #     for key in _ts_table_dict:
    #         if ts_table_dict[key] > 5:
    #             ts_table_dict.pop(key)
    #             ts_table.remove(key)
    #         else:
    #             ts_table_dict[key] += 1
    #
    # best_solution.sort(key=lambda x: (x[1]))
    # print(best_solution)
    maxormins = [-1]

    def constraint_judge(x):
        _sum = 0
        for i in range(len(cons)):
            y = []
            for j in range(len(x)):
                # 第i个约束名称，第j个需求模式对应的第x[j]个服务模式的值
                y.append(spconstraint[i][j][int(x[j])])
            for constraint in cons[i]:
                a = np.dot(y, constraint[:len(x)])
                # 这边改过了
                if ((constraint[-2] == 0) and (a < constraint[-1])) or ((constraint[-2] == 1) and (a > constraint[-1])):
                    _sum += abs(a - constraint[-1]) / constraint[-1]
        return _sum

    def calc(sol_arg):
        y, _sequence, matched_answer, md_answer = nouse.make_sequence(rplist, splist, mdlist,
                                                                      constraint_list,
                                                                      sequence, sol_arg)
        sequence_with_x_arg = collections.OrderedDict()
        for key, values in _sequence.items():
            sequence_with_x_arg[key] = []
            for value in values:
                sequence_with_x_arg[key].append(goalID2arg[value[0]])

        # print(sequence_with_x_arg)  OrderedDict([(0, [0, 1])])

        _sum = []
        for k in range(len(splist_quality)):
            # pri: [6000. 1000.]
            _sum.append(0)
            pri = np.array([splist_quality[k][j][int(sol_arg[j])] for j in range(len(sol_arg))])
            for key, values in sequence_with_x_arg.items():
                __sum = 0
                for value in values:
                    if score_calc_method[k][1] == "+":
                        __sum += pri[value]
                if score_calc_method[k][0] == "+":
                    _sum[k] += __sum
            if score_calc_method[k][0] == "+":
                _sum[k] = _sum[k] / len(pri) * score_weights[k]
        __sum = np.sum(_sum)
        if maxormins[0] == 1:
            __sum = __sum + punish * constraint_judge(sol_arg)
        else:
            __sum = __sum - punish * constraint_judge(sol_arg)
        return np.sum(_sum)

    def find_best(candidate, r):
        cand_list = []
        for i in range(len(splist_quality[0][r])):
            _candidate = list(candidate)
            _candidate[r] = i
            cand_list.append((_candidate, calc(_candidate)))
        cand_list.sort(key=lambda x: (x[1]))
        cand_list_arg = [arg for arg, score in cand_list]
        cand_list_score = [score for arg, score in cand_list]
        return cand_list_arg, cand_list_score

    goalID2arg = dict()  # 目标ID对应constraint_list的第几个值
    for i in range(len(constraint_list)):
        goalID2arg[str(constraint_list[i])] = i

    start = [np.random.randint(0, len(splist_quality[0][i])) for i in range(len(splist_quality[0]))]
    print("splist_quality: ", splist_quality)
    ts_table = set()
    ts_table_dict = dict()
    best_solution = []
    k = 5
    n = 50
    punish = 1.1
    candidate_set = [start for _ in range(k)]
    candidate_set_score = [calc(i) for i in candidate_set]

    for k in range(n):
        punish *= 1.1
        ts_table_new = []
        for i in range(len(candidate_set)):
            r = np.random.randint(0, len(splist_quality[0]))
            best_list, best_score_list = find_best(candidate_set[i], r)
            for best, best_score in zip(best_list, best_score_list):
                if (r, best[r]) not in ts_table:
                    candidate_set[i] = best
                    candidate_set_score[i] = best_score
                    ts_table_new.append((r, best, best_score))
                    break
        if len(ts_table_new) != 0:
            ts_table_new.sort(key=lambda x: (x[2]))
            ts_table_new_best = ts_table_new[0]
            r, best, best_score = ts_table_new_best[0], ts_table_new_best[1], ts_table_new_best[2]
            best_solution.append((best, best_score))
            ts_table.add((r, best[r]))
            ts_table_dict[(r, best[r])] = 0
        _ts_table_dict = dict(ts_table_dict)
        for key in _ts_table_dict:
            if ts_table_dict[key] > 5:
                ts_table_dict.pop(key)
                ts_table.remove(key)
            else:
                ts_table_dict[key] += 1

    best_solution.sort(key=lambda x: (x[1]), reverse=True)
    best = [tuple(best) for best, best_score in best_solution]
    sol_answer_arg = list(set(best))
    sol_answer_arg.sort(key=best.index)
    sol = []

    for arg_new in sol_answer_arg:  # 将原目标计算出来
        sol.append([])
        for k in range(len(splist_quality)):
            pri = np.array([splist_quality[k][j][int(arg_new[j])] for j in range(len(arg_new))])
            sol[-1].append(np.sum(pri))

    return sol, sol_answer_arg


def greedy(splist_quality, cons, spconstraint, score_weights, score_calc_method, sequence, rplist, splist, mdlist,
           constraint_list):

    def constraint_judge(x):
        _sum = 0
        for i in range(len(cons)):
            y = []
            for j in range(len(x)):
                # 第i个约束名称，第j个需求模式对应的第x[j]个服务模式的值
                y.append(spconstraint[i][j][int(x[j])])
            for constraint in cons[i]:
                a = np.dot(y, constraint[:len(x)])
                print(a)
                # 这边改过了
                if ((constraint[-2] == 0) and (a < constraint[-1])) or ((constraint[-2] == 1) and (a > constraint[-1])):
                    _sum += abs(a - constraint[-1]) / constraint[-1]
        return _sum

    def calc(sol_arg):
        y, _sequence, matched_answer, md_answer = nouse.make_sequence(rplist, splist, mdlist,
                                                                     constraint_list,
                                                                     sequence, sol_arg)
        sequence_with_x_arg = collections.OrderedDict()
        for key, values in _sequence.items():
            sequence_with_x_arg[key] = []
            for value in values:
                sequence_with_x_arg[key].append(goalID2arg[value[0]])

        # print(sequence_with_x_arg)  OrderedDict([(0, [0, 1])])

        _sum = []
        for k in range(len(splist_quality)):
            # pri: [6000. 1000.]
            _sum.append(0)
            pri = np.array([splist_quality[k][j][int(sol_arg[j])] for j in range(len(sol_arg))])
            for key, values in sequence_with_x_arg.items():
                __sum = 0
                for value in values:
                    if score_calc_method[k][1] == "+":
                        __sum += pri[value]
                if score_calc_method[k][0] == "+":
                    _sum[k] += __sum
            if score_calc_method[k][0] == "+":
                _sum[k] = _sum[k] / len(pri) * score_weights[k]
        __sum = np.sum(_sum)
        if constraint_judge(sol_arg):
            return False
        else:
            return np.sum(_sum)

    goalID2arg = dict()  # 目标ID对应constraint_list的第几个值
    for i in range(len(constraint_list)):
        goalID2arg[str(constraint_list[i])] = i

    print(splist_quality)

    _splist_quality = []
    for i in range(len(splist_quality[0])):
        _splist_quality.append([])
        for j in range(len(splist_quality[0][i])):
            score = 0
            for k in range(len(splist_quality)):
                score += score_weights[k] * splist_quality[k][i][j]
            _splist_quality[-1].append((score, j))
    for score in _splist_quality:
        score.sort(key=lambda x: (x[0]), reverse=True)

    index = [0 for _ in range(len(_splist_quality))]
    index_max = [len(_splist_quality[i]) for i in range(len(_splist_quality))]
    cycle = 0

    score_list = []

    while cycle < 10000:
        sol_arg = [_splist_quality[i][index[i]][1] for i in range(len(index))]
        score = calc(sol_arg)
        if score is not False:
            score_list.append((sol_arg, score))
        index[0] += 1
        for i in range(1, len(index)):
            if index[i - 1] >= index_max[i - 1]:
                index[i - 1] = 0
                index[i] += 1
        if index[-1] >= index_max[-1]:
            break
        cycle += 1

    score_list.sort(key=lambda x: (x[1]))
    sol_answer_arg = [arg for arg, score in score_list]
    sol = []

    for arg_new in sol_answer_arg:  # 将原目标计算出来
        sol.append([])
        for k in range(len(splist_quality)):
            pri = np.array([splist_quality[k][j][int(arg_new[j])] for j in range(len(arg_new))])
            sol[-1].append(np.sum(pri))

    return sol, sol_answer_arg
