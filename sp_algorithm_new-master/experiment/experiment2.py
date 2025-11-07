import pickle
import random
import json
import numpy as np
import time

import requests

from experiment import SC
from django.views.decorators.http import require_http_methods
from django.http import JsonResponse

httpPostIp = {
    0: "http://localhost:8000/api",
    1: "http://localhost:8001/api",
    2: "http://localhost:8002/api",
    3: "http://localhost:8003/api",
    4: "http://localhost:8004/api",
    5: "http://localhost:8005/api",
    6: "http://localhost:8006/api",
    7: "http://localhost:8007/api",
    8: "http://localhost:8008/api",
}

nodeChild = {
    0: [0, 1, 4, 5, 7],
    1: [0, 1, 4, 5, 7, 8],
    2: [2, 3, 6, 7],
    3: [2, 3, 6],
    4: [0, 1, 4, 5],
    5: [0, 1, 4, 5],
    6: [2, 3, 6, 7, 8],
    7: [0, 1, 2, 6, 7, 8],
    8: [1, 6, 7, 8]
}


httpPostIp = {
    0: "http://localhost:8000/api",
    1: "http://localhost:8001/api",
    2: "http://localhost:8002/api",
    3: "http://localhost:8003/api",
    4: "http://localhost:8004/api",
    5: "http://localhost:8005/api",
    6: "http://localhost:8006/api",
    7: "http://localhost:8007/api",
    8: "http://localhost:8008/api",
}


def handle(children, number):
    requirements = []
    restrictList = []
    restrictListSingle = {}  # 约束只约束了一个节点
    goalNode = dict()
    for child in children:
        restricts = child["goal"]["restricts"]
        content = child["goal"]["content"]
        if content == "出租" or content == "地铁":
            continue
        restrictListSingle[content + str(number)] = []
        for res in restricts:
            if res["key"] == "门票" or res["key"] == "价格" or res["key"] == "人均消费":
                restrictListSingle[content + str(number)].append(res)
        requirements.append(content + str(number))
        goalNode[content + str(number)] = []
    return requirements, restrictList, restrictListSingle, goalNode


def start(iTree, iTree2, nodeNumber, serviceRate, reqId, nodeChild, serviceAvgDict, nodeServices):

    requirements0, restrictList0, restrictListSingle, goalNode = handle(iTree["children"], 0)
    requirements1, restrictList1, restrictListSingle1, goalNode1 = handle(iTree2["children"], 1)

    requirements = requirements0 + requirements1
    restrictList = restrictList0 + restrictList1
    restrictListSingle.update(restrictListSingle1)
    goalNode.update(goalNode1)

    graphChild = dict()
    graphParent = dict()

    for i in range(len(requirements)):
        if i == 0:
            child = [requirements[i + 1]]
            parent = []
        elif i == len(requirements) - 1:
            child = []
            parent = [requirements[i - 1]]
        else:
            child = [requirements[i + 1]]
            parent = [requirements[i - 1]]
        graphChild[requirements[i]] = child
        graphParent[requirements[i]] = parent

    avg = 0
    for r in requirements:
        avg += serviceAvgDict[r]
    restrictsGA = [tuple([1 for _ in range(len(requirements))] + [1, avg])]
    resLists = []
    for i in range(len(requirements)):
        reqName = requirements[i]
        resList = []
        if reqName in restrictListSingle:
            for r in restrictListSingle[reqName]:
                minValue = r["minValue"]
                maxValue = r["maxValue"]
                resList.append(tuple([0 for _ in range(i - 1)] + [1, 0, minValue]))
                resList.append(tuple([0 for _ in range(i - 1)] + [1, 1, maxValue]))
                restrictsGA.append(
                    tuple([0 for _ in range(i - 1)] + [1] + [0 for _ in range(len(requirements) - i)] + [0, minValue]))
                restrictsGA.append(
                    tuple([0 for _ in range(i - 1)] + [1] + [0 for _ in range(len(requirements) - i)] + [1, maxValue]))
        resLists.append(resList)

    for i in range(len(nodeChild)):
        model = SC.SC(gFunc=graphChild, gFuncParent=graphParent, nodeNumber=i, nodeChild=nodeChild,
                      nodeServices=nodeServices[i]["services"], constraint=restrictsGA)
        file = "C:\\代码\\distributed\\exp1_1\\ModelFile\\modelFile%s_%s_%s.json" % (serviceRate, reqId, i)
        with open(file, "wb", buffering=0) as fileobject:
            pickle.dump(model, fileobject)
            fileobject.flush()

    g_iff = requirements

    messages = [{
        "serviceRate": serviceRate,
        "reqId": reqId,
        "nextNode": 0,
        "nodeNumber": [],
        "msg": [(tuple(g_iff), [])],
        "visited": dict()
    }]
    r = requests.post(httpPostIp[messages[0]["nextNode"]] + "/exp2", data=json.dumps(messages),
                      headers={"content-type": "application/json"})
    try:
        pass
    except:
        pass

    return 0


@require_http_methods(["GET"])
def exp1(request):

    with open("C:\\代码\\CrossWOZ\\data\\crosswoz\\database\\data\\nodeServices.json", "r") as file:
        nodeServicesPre = json.load(file)

    with open("C:\\代码\\CrossWOZ\\data\\crosswoz\\goal-5008.txt", "rb") as file:
        iTrees = json.load(file)

    with open("C:\\代码\\CrossWOZ\\data\\crosswoz\\database\\data\\data.json", "r") as file:
        allServices = json.load(file)

    serviceAvgDict = {}
    for key, value in allServices.items():
        value.sort(key=lambda x: x[1], reverse=True)
        serviceAvgDict[key + "0"] = value[len(value) // 4][1]
        serviceAvgDict[key + "1"] = value[len(value) // 4][1]

    for nodeService in nodeServicesPre:
        for key, value in nodeService["services"].items():
            for v in range(len(value)):
                value[v] = tuple(value[v])

    iterTimes = 0

    for serviceRate in range(20, 19, -1):
        nodeServices = []
        for nodeService in nodeServicesPre:
            _nodeService = dict()
            for key, value in nodeService["services"].items():
                _nodeService[key] = []
                length = len(value) * serviceRate // 20
                if length == 0:
                    length = 1

                services = np.random.choice(range(len(value)), size=length, replace=False)
                for k in services[:1]:
                    _nodeService[key].append(value[k])

            nodeServices.append({
                "nodeNumber": nodeService["nodeNumber"],
                "services": _nodeService
            })

        for iTree in range(1):
            solution = start(iTrees[iTree], iTrees[len(iTrees) // 2 + iTree], 0, serviceRate, iTree,
                             nodeChild, serviceAvgDict, nodeServices)

    response = {
        "msg": "success"
    }
    return JsonResponse(response)


@require_http_methods(["POST"])
def exp2(request):
    webdata = request.body
    msg = json.loads(webdata.decode())

    serviceRate = msg[0]["serviceRate"]
    nodeNumber = msg[0]["nextNode"]
    reqId = msg[0]["reqId"]
    file = "C:\\代码\\distributed\\exp1_1\\ModelFile\\modelFile%s_%s_%s.json" % (serviceRate, reqId, nodeNumber)
    with open(file, "rb") as fileobject:
        model = pickle.load(fileobject)

    for m in msg:
        nextmsgs = model.SS(m)

        postDict = dict()
        for msg in nextmsgs:
            if msg["msgType"] == "send":
                if msg["nextNode"] not in postDict:
                    postDict[msg["nextNode"]] = [msg]
                else:
                    postDict[msg["nextNode"]].append(msg)
            else:
                file = "C:\\代码\\distributed\\exp1_1\\rate%s_req%s.json" % (serviceRate, reqId)
                with open(file, "a") as fileobject:  # 只需要将之前的”w"改为“a"即可，代表追加内容
                    solution = json.dumps(fileobject)
                    fileobject.write(solution)
                    fileobject.write("\n")

        for key, value in postDict.items():
            r = requests.post(httpPostIp[key] + "/exp2", data=json.dumps(value),
                              headers={"content-type": "application/json"}, timeout=0.000001)
    response = {
        "msg": "success"
    }
    return JsonResponse(response)

