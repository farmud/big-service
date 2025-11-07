import numpy as np
import collections
from project import settings


class Search:
    def __init__(self, sequence):
        # 解析后的json
        self.data_analy = dict()
        self.name = 0
        # 约束里面的id对应的json中的位置
        self.constraint_dict = dict()
        self.constraint_rp = 0
        # goalid对应的rpid
        self.goalid_rpid = dict()
        self.sequence = sequence

    def search(self, i, unit, sequence, gateway):
        # todo 一个需求在几个需求之后执行 还没有写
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

    def construct(self):
        seq_list = []
        gateway = 0
        for i in self.sequence:
            seq = self.sequence[i]
            if len(seq) > 1:
                seq_list.append("parallelGateway_" + str(gateway))
                for s in seq:
                    seq_list.append(s[1])
                    seq_list.append("parallelGateway_" + str(gateway) + "_next")
                seq_list[-1] = "parallelGateway_" + str(gateway) + "_end"
                gateway += 1
            else:
                seq_list.append(seq[0][1])
        return seq_list

    def work(self):
        return self.construct()


def compare(a, b):
    if a > b:
        return -1
    elif a == b:
        return 0
    return 1


def delink(x):
    k = list([0 for _ in range(len(x))])
    _x = np.array(x)
    y = set()
    while len(y) < len(x):
        _list = []
        for i in range(len(x)):
            if i not in y:
                _list.append(np.sum(_x[i] < 0))
            else:
                _list.append(1e10)
        _min = min(_list)
        if _min != 0:
            # 去环
            for i in range(len(x)):
                if _list[i] == _min:
                    for j in range(len(x)):
                        if _x[i][j] < 0:
                            _x[i][j] = 0
                            _x[j][i] = 0
                            x[i][j] = 0
                            x[j][i] = 0
                        if _x[i][j] > 0:
                            _x[i][j] = 0
                            _x[j][i] = 0
                    _list[i] = 0
                    break
            _min = 0
        else:
            for i in range(len(_list)):
                if _list[i] == _min:
                    y.add(i)
                    for j in range(len(x)):
                        if _x[i][j] > 0:
                            _x[i][j] = 0
                            _x[j][i] = 0
    return x


def partial_order(seq_dict, seq_index2sp_list, matched_answer, sequence):
    x = np.zeros((len(seq_index2sp_list), len(seq_index2sp_list)))

    seq_dict_reverse = dict()

    for seq in sequence:
        for s in sequence[seq]:
            if s[2] != 0:
                seq_dict_reverse[matched_answer[s[0]]] = [seq, matched_answer[s[2]]]
            else:
                seq_dict_reverse[matched_answer[s[0]]] = [seq, -1]

    # seq_dict_reverse["2019110921135001"] = 1
    # matched_answer["33"] = "2019110921135001"
    matched_answer_reverse = {v: k for k, v in matched_answer.items()}
    # print("seq_dict_reverse: ", seq_dict_reverse)
    # print("seq_index2sp_list: ", seq_index2sp_list)
    # print("matched_answer: ", matched_answer)
    # print("seq_dict: ", seq_dict)
    # TODO 使用context查询还没试
    # 单个服务还没写 √
    for i in range(len(seq_index2sp_list)):
        for j in range(i + 1, len(seq_index2sp_list)):
            # TODO 首先判断用户提出的顺序 多个顺序还没写
            if (seq_dict_reverse[seq_index2sp_list[i]][0] < seq_dict_reverse[seq_index2sp_list[j]][0]) and (
                    seq_dict_reverse[seq_index2sp_list[j]][1] == seq_index2sp_list[i]):
                x[i][j] = 1
                x[j][i] = -1
            elif (seq_dict_reverse[seq_index2sp_list[i]][0] > seq_dict_reverse[seq_index2sp_list[j]][0]) and (
                    seq_dict_reverse[seq_index2sp_list[i]][1] == seq_index2sp_list[j]):
                x[i][j] = -1
                x[j][i] = 1
            else:
                sp1, sp2 = seq_dict[seq_index2sp_list[i]], seq_dict[seq_index2sp_list[j]]
                sp1_dict, sp2_dict = dict(), dict()
                # TODO 这里可以时间优化
                for d in sp1:
                    sp1_dict[d["sid"]] = d["seq"]
                for d in sp2:
                    sp2_dict[d["sid"]] = d["seq"]
                greater = 0
                for sid in sp1_dict:
                    if sid in sp2_dict:
                        greater += compare(sp1_dict[sid], sp2_dict[sid])
                x[i][j] = greater
                x[j][i] = - greater
    # TODO 去环 已经写完了 还需要和下面整合在一起
    x = delink(x)
    i = 0
    l = 0
    sequence_edit = collections.OrderedDict()
    seq_set = set()
    while i < len(seq_index2sp_list):
        sequence_edit[l] = []
        listi = []
        for j in range(len(x)):
            if (x[j] >= 0).all() and j not in seq_set:
                listi.append(j)
                seq_set.add(j)
                i += 1
                sequence_edit[l].append([matched_answer_reverse[seq_index2sp_list[j]],
                                         seq_index2sp_list[j], 0, False])
        for j in listi:
            for k in range(len(x[j])):
                x[j][k] = 0
                x[k][j] = 0
        l += 1

    y = Search(sequence_edit)
    x = y.work()
    return x, sequence_edit


def selectservice(content):
    # TODO 意图选择服务这里还没写
    return ["16"]
