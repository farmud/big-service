import json
import copy
import numpy as np
import pickle
import os
import time

import requests
# from experiment import DUCT
import experiment.DUCT as DUCT
import welcome.TSP as TSP
from django.views.decorators.http import require_http_methods
from django.http import JsonResponse


routes = [
    [0, 1, 2],
    [1, 0, 1],
    [2, 1, 0]
]
shortestpath = [

]
nodeNumber = 0
nodeServices = {
    "酒店": [(5, 1000), (4, 500)],
    "景点": [(5, 1000), (4, 500)],
    "天气预报": [(4.5, 500), (4.4, 300)],
    "地图": [(4.6, 1600), (4.2, 1000)],
    "餐馆": [(4.6, 1600), (4.2, 1000)]
}
httpRequestIp = {
    0: "http://localhost:8000",
    1: "http://localhost:8001",
    2: "http://localhost:8002"
}


def findbest(services):
    bestService = None
    bestPrice = 0
    for service in services:
        if service[0] > bestPrice:
            bestService = service
    return bestService


@require_http_methods(["POST"])
def DUCTstart(request):
    """
    :param request:intention tree;
    :return:
    """
    x = time.time()
    webdata = request.body
    iTree = json.loads(webdata.decode())
    requireId = iTree["requireInfo"]["requireId"]

    children = iTree["children"]
    requirements = []
    restrictList = []
    goalNode = dict()

    restrictListSingle = []  # 约束只约束了一个节点
    for child in children:
        restrictListSingle.append(child["goal"]["restricts"])
        requirements.append(child["goal"]["content"])
        goalNode[child["goal"]["content"]] = []

    # 第一步
    route = routes[nodeNumber]
    nodeMsglist = []
    for i in range(len(route)):
        if route[i] != 0:
            postdata = {
                "requireId": requireId,
                "requirements": requirements
            }
            r = requests.post(httpRequestIp[i] + "/api/receiveRequirements", data=json.dumps(postdata),
                              headers={"content-type": "application/json"})
            nodeMsglist += json.loads(r.text)

    # 第二步
    for nodeMsg in nodeMsglist:
        nNumber = nodeMsg["nodeNumber"]
        for req, service in zip(requirements, nodeMsg["bestServices"]):
            if len(service) > 0:
                goalNode[req].append({
                    "nodeId": nNumber,
                    "optTarget": {
                        "用户评分": service[0]
                    },
                    "reqName": req
                })

    goalNode = {
        "景点": [{'nodeId': 0, 'optTarget': {'用户评分': 4.0}}, {'nodeId': 1, 'optTarget': {'用户评分': 5.0}}],
        "餐馆": [{'nodeId': 0, 'optTarget': {'用户评分': 4.5}}],
        "酒店": [{'nodeId': 0, 'optTarget': {'用户评分': 4.1}}],
        "地图": [{'nodeId': 0, 'optTarget': {'用户评分': 4.6}}],
        "天气预报": [{'nodeId': 0, 'optTarget': {'用户评分': 4.6}}, {'nodeId': 1, 'optTarget': {'用户评分': 5.0}}],
    }
    for key, value in goalNode.items():
        for v in value:
            v["reqName"] = key
    print(requirements)

    goalNode[0] = [{'nodeId': len(routes), 'optTarget': {}, "reqName": ""}]
    optTarget = "用户评分"
    for key in goalNode:
        for node in goalNode[key]:
            if optTarget in node["optTarget"]:
                node["optTarget"][optTarget] = 5 - node["optTarget"][optTarget]
    shortestPath = copy.deepcopy(routes)
    shortestPath = np.append(shortestPath, [[0 for _ in range(len(shortestPath))]], axis=0)
    shortestPath = np.append(shortestPath, [[0] for _ in range(len(shortestPath))], axis=1)
    postNodeMsgList = []

    n = len(requirements)
    postNodeMsgList.append([])
    tsp = TSP.TSP(n, goalNode, requirements, optTarget, shortestPath)
    best, bestTotalDis = tsp.solve()
    print("最佳路线：", best)
    print("最佳距离：", bestTotalDis)
    virtualStart = 0
    for i in range(len(best)):
        if best[i]["nodeId"] == len(shortestPath) - 1:
            virtualStart = i
    best = best[virtualStart:] + best[0: virtualStart]

    restricts = iTree["goal"]["restricts"]  # TODO 随机生成一些约束
    for r in restricts:
        minValue = r["minValue"]
        maxValue = r["maxValue"]
        restrictList.append(tuple([1 for _ in range(len(requirements))] + [0, minValue]))
        restrictList.append(tuple([1 for _ in range(len(requirements))] + [1, maxValue]))

    for i in range(1, len(best)):
        if i == 1:
            isRoot = True
            parent = []
        else:
            isRoot = False
            parent = [best[i - 1]["nodeId"]]
        if i == len(best) - 1:
            children = []
            con = restrictList
        else:
            children = [best[i + 1]["nodeId"]]
            con = []  # TODO 中间节点自己的约束

        postNodeMsg = {
            "nodeId": best[i]["nodeId"],
            "parameter": {
                "isRoot": isRoot,
                "children": children,
                "parent": parent,
                "_lambda": len(best) - 1 - i,
                "constraint": con,
            },
            "reqName": best[i]["reqName"],

        }
        postNodeMsgList[-1].append(postNodeMsg)
    # TODO 首步需要增加:告知节点需要提供哪些需求
    for i in range(len(postNodeMsgList)):
        postNodeMsg = postNodeMsgList[i]
        firstNode = postNodeMsg[0]["nodeId"]
        postdata = {
            "constraintNumber": i,
            "reqId": requireId,
            "isFirst": True,
            "msg": postNodeMsg,
            "times": 0
        }

        try:
            requests.post(httpRequestIp[firstNode] + "/api/DUCTConstraint", data=json.dumps(postdata),
                          headers={"content-type": "application/json"}, timeout=0.0001)
        except:
            pass
    response = dict()
    response["msg"] = "success"
    response["time"] = time.time() - x
    response["postNodeMsgList"] = postNodeMsgList
    return JsonResponse(response)


@require_http_methods(["POST"])
def receiveRequirements(request):
    """
    :param request: 需求contents
    :return: 最优服务
    """
    webdata = request.body
    webdata = json.loads(webdata.decode())
    requirements = webdata["requirements"]
    requireId = webdata["requireId"]
    nodeMsg = {
        "nodeNumber": nodeNumber,
        "bestServices": []
    }
    nodeMsglist = []
    # 如果没有匹配过，进行下面的for循环
    file = "jsonFile\\jsonFile" + str(requireId) + ".json"
    if not os.path.exists(file):
        fileobject = open(file, "w")
        for req in requirements:
            if req in nodeServices:
                nodeMsg["bestServices"].append(findbest(nodeServices[req]))
            else:
                nodeMsg["bestServices"].append([])

        nodeMsglist.append(nodeMsg)
        route = routes[nodeNumber]
        for i in range(len(route)):
            if route[i] != 0:
                r = requests.post(httpRequestIp[i] + "/api/receiveRequirements", data=json.dumps(webdata),
                                  headers={"content-type": "application/json"})
                nodeMsglist += json.loads(r.text)
        fileobject.write(json.dumps(nodeMsglist))
        fileobject.close()
    print(nodeMsglist)
    return JsonResponse(nodeMsglist, safe=False)


@require_http_methods(["POST"])
def DUCTConstraint(request):

    webdata = request.body
    webdata = json.loads(webdata.decode())
    constraintNumber = webdata["constraintNumber"]
    times = webdata["times"] + 1

    if not webdata["isFirst"]:  # model存本地文件
        _lambda = webdata["sendMsg"]["_lambda"]
        file = "ModelFile\\model" + str(webdata["reqId"]) + "_" + str(webdata["constraintNumber"]) + "_" + \
               str(_lambda) + ".txt"
        with open(file, "rb") as fileobject:
            model = pickle.load(fileobject)
    else:
        file = "ModelFile\\model" + str(webdata["reqId"]) + "_" + str(webdata["constraintNumber"]) + "_" + \
               str(webdata["msg"][0]["parameter"]["_lambda"]) + ".txt"
        parameter = webdata["msg"][0]["parameter"]
        reqName = webdata["msg"][0]["reqName"]  # 读service
        _lambda = parameter["_lambda"]
        model = DUCT.Node(isRoot=parameter["isRoot"], children=parameter["children"], parent=parameter["parent"],
                          service=nodeServices[reqName], _lambda=parameter["_lambda"], constraint=parameter["constraint"])

    if "sendMsg" not in webdata:
        if len(parameter["children"]) == 0 and len(parameter["parent"]) == 0:
            children, c, messageType = model.received_parent_f([])
        else:
            children, c, messageType = model.parent_start()
    else:
        sendMsg = webdata["sendMsg"]
        if sendMsg["messageType"] == "send_parent_c":
            for i in range(len(sendMsg["context"][1])):
                sendMsg["context"][1][i] = tuple(sendMsg["context"][1][i])
        else:
            for i in range(len(sendMsg["context"])):
                sendMsg["context"][i] = tuple(sendMsg["context"][i])

        messageType = sendMsg["messageType"]
        c = sendMsg["context"]
        if messageType == "send_child_c":
            children, c, messageType = model.received_parent_c(c)
        elif messageType == "send_parent_c":
            children, c, messageType = model.received_child_c(c)
        elif messageType == "send_child_f":
            children, c, messageType = model.received_parent_f(c)

    if messageType == "send_child_c":
        _lambda -= 1
    if messageType == "send_parent_c":
        _lambda += 1
    if messageType == "send_child_f":
        _lambda -= 1
    # 存模型
    # pickle.dump(model, file)
    # modelStr = pickle.dumps(model)
    with open(file, "wb", buffering=0) as fileobject:
        pickle.dump(model, fileobject)
        fileobject.flush()

    # with open(file, "rb") as fileobject:
    #     model1 = pickle.load(fileobject)
    #     print("model.td_load: ", model1.td)
    if not webdata["isFirst"]:
        postdata = {
            "constraintNumber": constraintNumber,
            "times": times,
            "reqId": webdata["reqId"],
            "isFirst": False,
            "sendMsg": {
                "children": children,
                "context": c,
                "messageType": messageType,
                "_lambda": _lambda
            }
        }
    else:
        if len(webdata["msg"]) <= 1:
            postdata = {
                "constraintNumber": constraintNumber,
                "times": times,
                "reqId": webdata["reqId"],
                "isFirst": False,
                "sendMsg": {
                    "children": children,
                    "context": c,
                    "messageType": messageType,
                    "_lambda": _lambda
                }
            }
        else:
            postdata = {
                "constraintNumber": constraintNumber,
                "times": times,
                "reqId": webdata["reqId"],
                "isFirst": True,
                "msg": webdata["msg"][1:],
                "sendMsg": {
                    "children": children,
                    "context": c,
                    "messageType": messageType,
                    "_lambda": _lambda
                }
            }
    print(c, messageType)
    response = dict()
    response["msg"] = "success"

    if messageType != "finish":
        try:
            requests.post(httpRequestIp[children[0]] + "/api/DUCTConstraint", data=json.dumps(postdata),
                          headers={"content-type": "application/json"}, timeout=0.0001)
        except:
            pass
        # tasks = [ahttp.post(httpRequestIp[children[0]] + "/api/DUCTConstraint", data=json.dumps(postdata))]
        # ahttp.run(tasks=tasks)
    else:
        print(c, times - 341)

    return JsonResponse(response)
