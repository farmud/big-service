#  调用需求模式覆盖算法的到A，将A给接口1，得到B，B传给接受需求的节点
import pickle
import requests
from django.shortcuts import render
from django.views.decorators.http import require_http_methods
from django.http import JsonResponse
from django.http import HttpResponse
import json
import random
import numpy as np
from project import settings

from welcome import matchingmatrix, nouse, TSP, DUCT
import re

def judgeOpt(a, b, nameList):
    for opt in nameList:
        if (opt not in a) and (opt not in b):
            continue
        elif opt not in b:
            return True
        elif opt not in a:
            return False
        if a[opt] is None:
            a[opt] = 0
        if b[opt] is None:
            b[opt] = 0
        if a[opt] > b[opt]:
            return True
        elif a[opt] < b[opt]:
            return False
    return False


def judgeCons(c, restricts):
    for res in restricts:
        index = res["key"]
        price = ["价格", "人均消费", "门票"]
        if res["valueType"] == "region":
            if index not in c or c[index] is None:
                indexValue = 0
            else:
                indexValue = c[index]
            if index == "游玩时间":
                if res["unit"] == "天":
                    res["minValue"] *= 24
                    res["maxValue"] *= 24
                    res["unit"] = "小时"
                if re.search("x", indexValue):
                    indexValue = indexValue.split("-")[1]
                    if re.search("小时", indexValue):
                        indexValue = float(indexValue.split("小时")[0])
                    else:
                        indexValue = float(indexValue.split("天")[0]) * 24
                else:
                    if re.search("小时", indexValue):
                        indexValue = float(indexValue.split("小时")[0])
                    else:
                        indexValue = float(indexValue.split("天")[0]) * 24
            if indexValue < res["minValue"] or indexValue > res["maxValue"]:
                return 1
        if res["valueType"] == "enum":
            if index in c:
                value = res["value"]
                if type(c[index]) == list:
                    cSet = set(c[index])
                    if value not in cSet:
                        return 1
                else:
                    if value != c[index]:
                        return 1
            else:
                return 1
    return 0


@require_http_methods(["POST"])
def interface1(request):
    """
    这里不需要调用匹配算法，只需要找有没有对应的服务模式以及服务即可
    :param request: 需求匹配之后的结果
    :return: 节点可以完成的需求，完成的情况。
    """
    webdata = request.body
    webdata = json.loads(webdata.decode())
    restricts = []
    extra = []
    if "array" in webdata:
        children = []
        for arr in webdata["array"]:
            for res in arr["restricts"]:
                restricts.append(res)
            for ex in arr["extra"]:
                extra.append(ex)

        webdata = {
            "restricts": restricts,
            "success": list(),
            "extra": extra,
            "contexts": dict(),
            "targetTree": dict(),
            "solutionId": 0,
            "strategy": {
                "threshold": 0.1,
                "topk": 10,
                "k": 1,
                "optimization": "人工蜂群算法"
            }
        }
    elif "success" not in webdata:
        goal = webdata
        for child in goal["children"]:
            goal_id = child["goal"]["goalId"]
            restricts.append({
                "restricts": child["goal"]["restricts"],
                "goalId": goal_id,
                "restrictedRpIds": [],
                "restrictedGoalIds": [goal_id]
            })
            extra.append(child)

        webdata = {
            "restricts": restricts,
            "success": list(),
            "extra": extra,
            "contexts": dict(),
            "targetTree": goal,
            "solutionId": 0,
            "strategy": {
                "threshold": 0.1,
                "topk": 10,
                "k": 1,
                "optimization": "人工蜂群算法"
            }
        }
    elif len(webdata["success"]) == 0:
        goal = webdata["targetTree"]
        restricts = []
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

        webdata = {
            "restricts": restricts,
            "success": list(),
            "extra": extra,
            "contexts": dict(),
            "targetTree": goal,
            "solutionId": 0,
            "strategy": {
                "threshold": 0.1,
                "topk": 10,
                "k": 1,
                "optimization": "人工蜂群算法"
            }
        }

    allSuccess = webdata["success"]
    allExtra = webdata["extra"]
    # newAllExtra = []
    # while len(goalData) != 0:
    #     _goalData = goalData
    #     goalData = []
    #     for __goalData in _goalData:
    #         if len(__goalData["children"]) != 0:
    #             for child in __goalData["children"]:
    #                 goalData.append(child)
    #         else:
    #             goalName = __goalData["goal"]["content"]
    #             if goalName != "出租" and goalName != "地铁":
    #                 newAllExtra.append(__goalData)
    # allExtra = newAllExtra

    allConstraint = webdata["restricts"]
    allReqId = set()
    optTargets = [{
        "name": "评分"
    }]
    optTargetsNameList = []
    bestSpList = []
    for optTarget in optTargets:
        optTargetsNameList.append(optTarget["name"])
    if "contexts" in webdata:
        context = str(webdata["contexts"])
    else:
        context = "{}"
    strategy = {
        "topk": 10,
        "threshold": 0.5,
        "k": 10
    }
    newSuccess = []
    for success in allSuccess:
        rpId = success["rps"]["info"]["rpId"]
        rpName = success["rps"]["info"]["name"]
        goalData = success["goals"]
        goalId = []
        ifExtra = []
        while len(goalData) != 0:
            _goalData = goalData
            goalData = []
            for __goalData in _goalData:
                if len(__goalData["children"]) != 0:
                    for child in __goalData["children"]:
                        goalData.append(child)
                else:
                    goalId.append(__goalData["goal"]["goalId"])  # id的位置
                    allReqId.add(__goalData["goal"]["goalId"])
                    ifExtra.append(__goalData)
        sps = matchingmatrix.find_md(rpId, context, strategy, pos="node")
        if len(sps) == 0:
            print(ifExtra)
            for goal in ifExtra:
                allExtra.append(goal)
        else:
            newSuccess.append(success)
        bestSp = []

        for sp in sps:
            spId = sp["spId"]
            sn, con = nouse.selectservicename(spId, pos="node")
            sn = sn[0]
            con = con[0]

            postdata = {
                "spId": sn,
                "spName": "",
                "spFunc": "",
                "spField": ""
            }
            r = requests.post(settings.spurl + "findspbyall", data=json.dumps(postdata),
                              headers={"content-type": "application/json"})
            r = json.loads(r.text)[0]
            if len(bestSp) == 0:
                bestSp = {
                    "goalId": goalId,
                    "spId": sn,
                    "spName": r["spName"],
                    "rpId": rpId,
                    "reqName": rpName,
                    "optTarget": con
                }
            else:
                conBest = bestSp["optTarget"]
                if judgeOpt(con, conBest, optTargetsNameList):
                    bestSp = {
                        "goalId": goalId,
                        "spId": sn,
                        "spName": r["spName"],
                        "rpId": rpId,
                        "reqName": rpName,
                        "optTarget": con,
                    }
        if len(bestSp) != 0:
            bestSpList.append(bestSp)

    goalData = allExtra
    goalName2goalId = dict()
    bestSList = []
    while len(goalData) != 0:
        _goalData = goalData
        goalData = []
        for __goalData in _goalData:
            if len(__goalData["children"]) != 0:
                for child in __goalData["children"]:
                    goalData.append(child)
            else:
                goalName = __goalData["goal"]["content"]
                allReqId.add(__goalData["goal"]["goalId"])
                if goalName == "出租" or goalName == "地铁":
                    bestS = {
                        "goalId": __goalData["goal"]["goalId"],
                        "serviceName": goalName,
                        "reqName": goalName,
                        "rpId": 0,
                        "optTarget": dict()
                    }
                    bestSList.append(bestS)
                    continue
                p = {
                    "field": goalName
                }
                p = json.dumps(p)
                sn, con = nouse.selectservice(p, pos="node")
                bestS = dict()
                restricts = []
                for res in allConstraint:
                    if res["goalId"] == __goalData["goal"]["goalId"]:
                        restricts += res["restricts"]
                for s, c in zip(sn, con):
                    if judgeCons(c, restricts):
                        continue
                    if len(bestS) == 0:
                        bestS = {
                            "goalId": __goalData["goal"]["goalId"],
                            "serviceName": s,
                            "reqName": goalName,
                            "rpId": 0,
                            "optTarget": c
                        }
                    else:
                        conBest = bestS["optTarget"]
                        print(c, conBest)
                        if judgeOpt(c, conBest, optTargetsNameList):
                            bestS = {
                                "goalId": __goalData["goal"]["goalId"],
                                "serviceName": s,
                                "reqName": goalName,
                                "rpId": 0,
                                "optTarget": c
                            }
                if len(bestS) != 0:
                    bestSList.append(bestS)
    allReqId = list(allReqId)
    allReqIdSet = set(allReqId)
    constraintList = []
    for constraint in allConstraint:
        leafGoalIds = []
        for constraintGoalId in constraint["restrictedGoalIds"]:
            if constraintGoalId in allReqIdSet:
                leafGoalIds.append(constraintGoalId)
        constraintList.append({
            "constraint": constraint["restricts"],
            "goalIds": leafGoalIds
        })
    solution = dict()
    if len(allExtra) == 0:
        for sp in bestSpList:
            solution[sp["goalId"][0]] = sp["spName"] + "-" + str(sp["optTarget"]["评分"])
    webdata = {
        "restricts": allConstraint,
        "success": newSuccess,
        "extra": allExtra,
        "contexts": webdata["contexts"],
        "targetTree": webdata["targetTree"],
        "solutionId": 0,
        "strategy": {
            "threshold": 0.1,
            "topk": 10,
            "k": 1,
            "optimization": "人工蜂群算法"
        }
    }
    response = dict()
    response["nodeId"] = 0
    response["allReqId"] = allReqId
    response["bestSpList"] = bestSpList
    response["bestSList"] = bestSList
    response["constraintList"] = constraintList
    response["matchRet"] = webdata
    response["solution"] = solution
    response["msg"] = "success"
    return JsonResponse(response)


@require_http_methods(["POST"])
def interface2(request):
    """
    对旅行商算法进行改进
    :param request: 叶子需求id，约束集合（requirement），各个节点返回的结果，节点对应的节点id，最短路二维矩阵
    :return: 各个节点完成哪部分需求
    """
    webdata = request.body
    webdata = json.loads(webdata.decode())
    print(webdata)
    print("----------------------")
    allReqId = webdata["allReqId"]
    shortestPath = webdata["shortestPath"]
    nodeMsg = webdata["nodeMsg"]
    constraintSet = [{
        "goalIds": webdata["allReqId"],
        "constraint": []
    }]

    goalNode = dict()  # 记录每个子需求都可由那些节点优化
    for reqId in allReqId:
        goalNode[reqId] = []

    for msg in nodeMsg:
        nodeId = msg["nodeId"]
        for sp in msg["bestSpList"]:
            for _id in sp["goalId"]:
                goalNode[_id].append({
                    "nodeId": nodeId,
                    "nodeStr": msg["nodeStr"],
                    "optTarget": sp["optTarget"],
                    "spId": sp["spId"],
                    "serviceName": sp["spName"],
                    "rpId": sp["rpId"],
                    "reqName": sp['reqName']
                })
        for s in msg["bestSList"]:
            goalNode[s["goalId"]].append({
                "nodeId": nodeId,
                "nodeStr": msg["nodeStr"],
                "optTarget": s["optTarget"],
                "serviceName": s["serviceName"],
                "rpId": s["rpId"],
                "reqName": s["reqName"]
            })
    print(goalNode)
    for key, value in goalNode.items():
        if len(value) == 0:
            response = {"msg": "没有合适的服务方案"}
            return JsonResponse(response)
    # goalNode = {
    #     2218: [{'nodeId': 0, 'optTarget': {'用户评分': 4.0}}, {'nodeId': 1, 'optTarget': {'用户评分': 5.0}}],
    #     2220: [{'nodeId': 0, 'optTarget': {'用户评分': 4.5}}],
    #     2221: [{'nodeId': 0, 'optTarget': {'用户评分': 4.1}}],
    #     2222: [{'nodeId': 0, 'optTarget': {'用户评分': 4.6}}],
    #     2223: [{'nodeId': 0, 'optTarget': {'用户评分': 4.6}}, {'nodeId': 1, 'optTarget': {'用户评分': 5.0}}],
    #     2224: [{'nodeId': 0, 'optTarget': {}}],
    #     2225: [{'nodeId': 0, 'optTarget': {}}],
    #     2226: [{'nodeId': 0, 'optTarget': {}}],
    #     2227: [{'nodeId': 0, 'optTarget': {}}],
    #     2228: [{'nodeId': 0, 'optTarget': {}}],
    #     2229: [{'nodeId': 0, 'optTarget': {}}]
    # }

    goalNode[0] = [{'nodeId': len(shortestPath), 'optTarget': {}, "serviceName": ""}]  # 多加一行
    optTarget = "评分"
    for key in goalNode:
        for node in goalNode[key]:
            if optTarget in node["optTarget"]:
                node["optTarget"][optTarget] = 5 - node["optTarget"][optTarget]

    shortestPath = np.append(shortestPath, [[0 for _ in range(len(shortestPath))]], axis=0)
    shortestPath = np.append(shortestPath, [[0] for _ in range(len(shortestPath))], axis=1)
    postNodeMsgList = []
    for c in constraintSet:  # TODO 处理constraint覆盖的情形
        constraint = c["constraint"]
        goalIds = c["goalIds"]
        n = len(goalIds)
        if n >= 1:  # TODO n=1的情况
            postNodeMsgList.append([])
            tsp = TSP.TSP(n, goalNode, goalIds, optTarget, shortestPath)
            best, bestTotalDis = tsp.solve()
            print("最佳路线：", best)
            print("最佳距离：", bestTotalDis)
            virtualStart = 0
            for i in range(len(best)):
                if best[i]["nodeId"] == len(shortestPath) - 1:
                    virtualStart = i
            best = best[virtualStart:] + best[0: virtualStart]
            leafCon = []
            for _c in constraint:
                if _c["valueType"] == "region":  # TODO 范围的进行优化
                    leafCon.append([])
                    leafCon[-1].append(tuple([1 for _ in range(len(best) - 1)] + [0, _c["minValue"]]))
                    leafCon[-1].append(tuple([1 for _ in range(len(best) - 1)] + [1, _c["maxValue"]]))

            for i in range(1, len(best)):
                if i == 1:
                    isRoot = True
                    parent = []
                else:
                    isRoot = False
                    parent = [best[i - 1]["nodeId"]]
                if i == len(best) - 1:
                    children = []
                    con = leafCon
                else:
                    children = [best[i + 1]["nodeId"]]
                    con = []  # TODO 中间节点自己的约束

                postNodeMsg = {
                    "nodeId": best[i]["nodeId"],
                    "nodeStr": best[i]["nodeStr"],
                    "parameter": {
                        "isRoot": isRoot,
                        "children": children,
                        "parent": parent,
                        "_lambda": len(best) - 1 - i,
                        "constraint": con,
                        "reqName": best[i]["reqName"],
                        "rpId": best[i]["rpId"],
                        "serviceName": best[i]["serviceName"]
                    }
                }
                postNodeMsgList[-1].append(postNodeMsg)
        else:
            pass
    response = dict()
    response["postNodeMsgList"] = postNodeMsgList
    # response["sendMsg"] = msg
    response["msg"] = "success"
    """
        isRoot=True,
        children=[1],
        parent=[],
        service=nodeService[0],
        _lambda=nodeNumber - 1,
        constraint=[]
    """

    return JsonResponse(response)


@require_http_methods(["POST"])
def interface3(request):
    webdata = request.body
    webdata = json.loads(webdata.decode())
    print(webdata)
    serviceNumber = 2
    service = []
    start = False
    if "model" in webdata:
        model = pickle.loads(str.encode(webdata["model"], encoding="iso-8859-1"))
    else:
        parameter = webdata["parameter"]
        rpId = parameter["rpId"]
        reqName = parameter["reqName"]
        if rpId != 0:
            strategy = {
                "topk": 10,
                "threshold": 0.5,
                "k": 10
            }
            context = {}
            extras = webdata["matchRet"]["children"]
            goalId = 0
            for extra in extras:
                if reqName == extra["goal"]["content"]:
                    goalId = extra["goal"]["goalId"]
            if goalId == 0:
                goalId = webdata["matchRet"]["goal"]["goalId"]
            # successes = webdata["matchRet"]["success"]
            # for success in successes:
            #     if rpId == success["rps"]["info"]["rpId"]:
            #         goalId = extra["goal"]["goalId"]
            sps = matchingmatrix.find_md(rpId, context, strategy, pos="node")
            for sp in sps:
                spId = sp["spId"]
                postdata = {
                    "spId": spId,
                    "spName": "",
                    "spFunc": "",
                    "spField": ""
                }
                r = requests.post(settings.spurl + "findspbyall", data=json.dumps(postdata),
                                  headers={"content-type": "application/json"})
                r = json.loads(r.text)[0]
                spName = r["spName"]
                sn, con = nouse.selectservicename(spId, pos="node")
                sn = sn[0]
                con = con[0]
                conPrice = 0
                conCost = 0
                if "评分" in con:
                    conPrice = con["评分"]
                if "价格" in con:
                    conCost += con["价格"]
                if "人均消费" in con:
                    conCost += con["人均消费"]
                if "门票" in con:
                    conCost += con["门票"]
                service.append(tuple([conPrice, conCost, True, spId, str(goalId) + "-" + spName + "-" + str(conPrice)]))
        else:
            extras = webdata["matchRet"]["children"]
            serviceName = parameter["serviceName"]
            print(serviceName)
            restricts = []
            goalId = 0
            for extra in extras:
                if reqName == extra["goal"]["content"]:
                    restricts = extra["goal"]["restricts"]
                    goalId = extra["goal"]["goalId"]
            if reqName == "出租" or reqName == "地铁":
                service.append(tuple([0, 0, False, -1, str(goalId) + "-service-" + reqName + "-" + serviceName + "-0"]))
            else:
                postdata = {
                    "field": reqName
                }
                postdata = json.dumps(postdata)
                sns, cons = nouse.selectservice(postdata, pos="node")
                for sn, con in zip(sns, cons):
                    if judgeCons(con, restricts):
                        continue
                    conPrice = 0
                    conCost = 0
                    if "评分" in con and con["评分"]:
                        conPrice = con["评分"]
                    if "价格" in con and con["价格"]:
                        conCost += con["价格"]
                    if "人均消费" in con and con["人均消费"]:
                        conCost += con["人均消费"]
                    if "门票" in con and con["门票"]:
                        conCost += con["门票"]
                    service.append(tuple([conPrice, conCost, False, -1, str(goalId) + "-service-" + reqName + "-" + sn + "-" + str(conPrice)]))

        model = DUCT.Node(isRoot=parameter["isRoot"], children=parameter["children"], parent=parameter["parent"],
                          service=service, _lambda=parameter["_lambda"], constraint=parameter["constraint"])
        if parameter["isRoot"]:
            start = True

    if "sendMsg" in webdata and webdata["sendMsg"]:
        sendMsg = webdata["sendMsg"]
        if sendMsg["messageType"] == "send_parent_c":
            for i in range(len(sendMsg["context"][1])):
                sendMsg["context"][1][i] = tuple(sendMsg["context"][1][i])
        else:
            for i in range(len(sendMsg["context"])):
                sendMsg["context"][i] = tuple(sendMsg["context"][i])
    else:
        sendMsg = None

    if not sendMsg:
        if len(parameter["children"]) == 0 and len(parameter["parent"]) == 0:
            children, c, messageType = model.received_parent_f([])
        else:
            children, c, messageType = model.parent_start()
    else:
        messageType = sendMsg["messageType"]
        c = sendMsg["context"]
        if messageType == "send_child_c":
            children, c, messageType = model.received_parent_c(c)
        elif messageType == "send_parent_c":
            children, c, messageType = model.received_child_c(c)
        elif messageType == "send_child_f":
            children, c, messageType = model.received_parent_f(c)

    response = dict()
    response["msg"] = "success"
    response["sendMsg"] = {
        "children": children,
        "context": c,
        "messageType": messageType
    }
    if "model" not in webdata:
        response["matchRet"] = webdata["matchRet"]
    response["chainRow"] = webdata["chainRow"]
    response["chainCol"] = webdata["chainCol"]
    response["model"] = str(pickle.dumps(model), encoding="iso-8859-1")
    print(response)
    return JsonResponse(response)