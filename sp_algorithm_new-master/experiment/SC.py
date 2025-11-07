import random
import copy
import numpy as np


class SC:
    def __init__(self, gFunc: dict, gFuncParent: dict, nodeNumber: int, nodeChild: dict, nodeServices: dict, constraint: list):
        self.gFunc = gFunc
        self.gFuncParent = gFuncParent
        self.nodeNumber = nodeNumber
        self.children = nodeChild[nodeNumber]
        self.lIffCompo = dict()
        self.nodeChild = nodeChild
        self.nodeServices = dict()
        self.constraint = constraint
        self.lIffCompo[(0, 1)] = [[(4, 5000)]]
        for key, value in nodeServices.items():  # 筛选服务
            self.nodeServices[key] = []
            # nodeServices[key].sort(key=lambda x: x[0], reverse=True)
            # price = 0x3fffffff
            for service in nodeServices[key]:
                self.nodeServices[key].append(service)
                # if service[1] < price:
                #     price = service[1]

    def next(self, vFunc: int, visited: set):
        for g in self.gFunc[vFunc]:
            if (vFunc, g) not in visited:
                return vFunc, g
        return None

    def FGD(self, vFunc=0):
        """
        :param: gFunc: original function graph
        :return: lIff: the list of gIffs contained in gFunc
        """
        eFunc = (vFunc, self.gFunc[vFunc][0])
        stack = []
        visited = set()
        visited.add(eFunc)
        gCurrIff, vCurrIff, eCurrIff, lIff = [], [], [], []
        finished = False
        while not finished:
            gCurrIff.append(vFunc)
            eCurrIff.append(eFunc)
            visited.add(eFunc)
            if len(self.gFunc[vFunc]) == 0:
                if len(stack) == 0:
                    finished = True
                else:
                    vFunc = stack.pop()
            if (len(self.gFunc[vFunc]) > 1) or (len(self.gFuncParent[vFunc]) > 1):
                lIff.append(gCurrIff)
                unvisited = False
                _eFunc = self.next(vFunc, visited)
                if _eFunc:
                    unvisited = True
                if unvisited:
                    stack.append(vFunc)
                else:
                    if len(stack) == 0:
                        finished = True
                    else:
                        vFunc = stack.pop()
                gCurrIff, vCurrIff, eCurrIff = [vFunc], [vFunc], []

            _eFunc = self.next(vFunc, visited)

            if _eFunc:
                eFunc = _eFunc
                vFunc = eFunc[1]
            else:
                vFunc = eFunc[1]
        print(gCurrIff)
        return lIff

    def compute(self, a, b):
        sumA, sumB = np.array(a).sum(axis=0), np.array(b).sum(axis=0)
        if sumA[0] < sumB[0] and sumA[1] > sumB[1]:
            return 1
        else:
            return -1

    def pathFilter(self, gIff, gIffCompo):
        """
        :param gIff: independent function flow
        :param gIffCompo: sub-solution corresponding to gIff
        :return: succTag: whether gIffCompo succeeds in path filtering
        """
        succTag = True
        if gIff not in self.lIffCompo:
            self.lIffCompo[gIff] = []
            return succTag
        for gCurrIffCompo in self.lIffCompo[gIff]:
            fabMulti = self.compute(gIffCompo, gCurrIffCompo)
            if fabMulti > 0 and len(gIffCompo) >= len(gCurrIffCompo):  # 历史中有服务方案优于该服务方案(用的服务少，指标优)
                succTag = False
                return succTag
        for gCurrIffCompo in self.lIffCompo[gIff]:
            fabMulti = self.compute(gIffCompo, gCurrIffCompo)
            if fabMulti < 0 and len(gIffCompo) <= len(gCurrIffCompo):
                self.lIffCompo[gIff].remove(gCurrIffCompo)
        return succTag

    def relayPathOptim(self, gIffCompo, child, nodeNumber, visited):
        """
        :param gIffCompo: current sub-solution
        :param child: the designated network neighbor
        :param nodeNumber: the path of gIffCompo
        :return: True/False
        """
        if len(nodeNumber) == 0:
            return True
        if child in visited:
            return False
        return True

    def SS(self, receiveMsg: dict):
        """
        :param: pSearchRecv: current received searching packet
        :return: pSearchSendI: a new searching packet to be sent to neighboring node Ni
        """
        pSearchSendI = []
        nodeNumber = receiveMsg["nodeNumber"]
        pSearchRecv = receiveMsg["msg"]
        serviceRate = receiveMsg["serviceRate"]
        reqId = receiveMsg["reqId"]
        for g in pSearchRecv:
            _gIff, _gIffCompo = g[0], g[1]
            if _gIff[len(_gIffCompo)] in self.nodeServices:
                for vCompo in self.nodeServices[_gIff[len(_gIffCompo)]]:
                    gIff, gIffCompo = copy.deepcopy(_gIff), copy.deepcopy(_gIffCompo)
                    gIffCompo.append(vCompo)
                    if self.pathFilter(gIff, gIffCompo):
                        self.lIffCompo[gIff].append(gIffCompo)
                    if len(gIffCompo) < len(gIff):
                        for child in self.children:
                            if self.relayPathOptim(gIffCompo, child, nodeNumber, set()):
                                pSearchSendI.append({
                                    "serviceRate": serviceRate,
                                    "reqId": reqId,
                                    "nextNode": child,
                                    "nodeNumber": nodeNumber + [self.nodeNumber],
                                    "visited": set(),
                                    "msg": [(gIff, gIffCompo)],
                                    "msgType": "send"
                                })
                    else:
                        pSearchSendI.append({
                            "serviceRate": serviceRate,
                            "reqId": reqId,
                            "nodeNumber": nodeNumber + [self.nodeNumber],
                            "msg": [(gIff, gIffCompo)],
                            "msgType": "finish"
                        })
            else:
                receiveMsg["visited"][self.nodeNumber] = 1
                for child in self.children:
                    if self.relayPathOptim(_gIffCompo, child, nodeNumber, receiveMsg["visited"]):
                        pSearchSendI.append({
                            "serviceRate": serviceRate,
                            "reqId": reqId,
                            "nextNode": child,
                            "nodeNumber": nodeNumber,
                            "visited": receiveMsg["visited"],
                            "msg": [(_gIff, _gIffCompo)],
                            "msgType": "send"
                        })
        return pSearchSendI
