import json
import re
import collections
import requests
import numpy as np
import collections
from . import matching
from project import settings


def make_sequence(rplist, splist, mdlist, constraint_list, sequence, mapped_splist, pos="node"):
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
            if pos == "node":
                r = requests.post(settings.spurl + "searchsseq", data=json.dumps(postdata),
                                  headers={"content-type": "application/json"})
            else:
                r = requests.post(settings.spurl_center + "searchsseq", data=json.dumps(postdata),
                                  headers={"content-type": "application/json"})
                # r = requests.get(settings.spurl_center + "query/sseq?spid=" + str(spid))
            seq_dict[matched_answer[s[0]]] = json.loads(r.text)

    # postdata = {
    #     "spid": "20191109211350"
    # }
    # seq_index2sp_list.append("2019110921135001")
    # r = requests.post(spurl + "searchsseq", data=json.dumps(postdata),
    #                   headers={"content-type": "application/json"})
    # seq_dict["2019110921135001"] = json.loads(r.text)
    x, sequence = matching.partial_order(seq_dict, seq_index2sp_list, matched_answer, sequence)

    return x, sequence, matched_answer, md_answer


# score = [{
#     "goalId": 1088,
#     "name": "价格",
#     "weight": 1
# }, {
#     "goalId": 1088,
#     "name": "用户评分",
#     "weight": 2
# }]
#
# score_maxormin = {
#     "用户评分": [1, "", "+", "+"],
#     "价格": [-1, "元", "+", "+"],
#     "执行时间": [-1, "秒", "+", "max"],
#     "可靠度": [1, "", "*", "min"]
# }
# mapped_scores = [[7500.0, 8.8], [7700.0, 9.0]]
# mapped_splists = np.array([[0, 0], [1, 0]])
#
# data = [(splist, score) for splist, score in zip(mapped_splists, mapped_scores)]
# data.sort(key=lambda x: ([score_maxormin[score[i]["name"]][0] * x[1][i] for i in range(len(x))]))
# mapped_scores = [splist for splist, score in data]
# mapped_splists = [score for splist, score in data]

# splist_quality = [
#     [[4.8, 4.3], [4.0]],
#     [[6500.0, 6000.0], [1000.0]]
# ]
# cons = [
#     [[1, 1, 0, 5000.0], [1, 1, 1, 8000.0]],
#     [[1, 0, 0, 15.0], [1, 0, 1, 20.0]],
#     [[0, 1, 0, 6.0], [0, 1, 1, 8.0]]
# ]
# spconstraint = [
#     [[6500.0, 6000.0], [1000.0]],
#     [[18.0, 15.0], [0.0]],
#     [[0.0, 0.0], [6.0]]
# ]
# score_weights = [0.20833333333333334, -1.5384615384615385e-06]
# score_calc_method = [['+', '+'], ['+', '+']]
# sequence = collections.OrderedDict([(0, [['1055', '21', 0, False], ['1058', '22', 0, False]])])
# rplist = ['21', '22']
# splist = [['20191109210419', '20191109203045'], ['20191109205923']]
# mdlist = [[0.67, 0.85], [0.87]]
# constraint_list = [1055, 1058]

def selectservicename(name, pos):
    p = {
        "sname": name
    }
    p = json.dumps(p)

    names, conss = selectservice(p, pos)

    return names, conss


def selectservice(p, pos):
    r = requests.post(settings.spurl + "selectservice", data=p,
                      headers={"content-type": "application/json", 'Connection': 'close'})

    names = []
    conss = []
    x = str(r.text).replace("'", '"')
    x = x.replace('YUAN"', "YUAN'")
    x = x.replace('Let"', "Let'")
    x = json.loads(x)
    for data in x:
        names.append(data["sname"])
        conss.append(json.loads(data["cons"], strict=False))
    return names, conss

def selectsp(spId):

    selectsp = settings.spurl + "selectsp?spid="
    r = requests.get(selectsp + spId)

    names = []
    conss = []
    x = str(r.text).replace("'", '"')
    x = x.replace('YUAN"', "YUAN'")
    x = x.replace('Let"', "Let'")
    x = json.loads(x)
    names.append(x["spName"])
    conss.append("{}")
    return names, conss