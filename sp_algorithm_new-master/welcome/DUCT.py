import math
import numpy as np

'''
DUCT（Density-Based Spatial Clustering of Applications with Noise）是一种基于密度的聚类算法，可以发现任意形状的簇，同时去除噪声数据。DUCT算法的主要步骤如下：

计算任意两个数据点之间的距离，并初始化一个距离阈值。
对于每个数据点，计算其周围一定范围内（由距离阈值确定）的所有其他数据点的密度。
如果一个数据点的密度大于某个阈值，则将其作为一个簇的中心点。
对于每个簇，将其中所有数据点的平均值作为该簇的代表点。
对于每个数据点，将其分配到距离其最近的簇中。
对于每个簇，将其中的噪声数据点（即距离簇的代表点最远的数据点）去除。
重复执行步骤2-6，直到所有数据点都被分配到簇中，且没有新的噪声数据点需要去除为止。
'''
class Node:
    def __init__(self, isRoot, children, parent, service, _lambda, constraint, nodeId=0):
        self.nodeId = nodeId
        self.children = children
        self.parent = parent
        self.isRoot = isRoot

        self.service = []
        serviceDict = set()
        service.sort(key=lambda x: x[0], reverse=True)
        if len(constraint) <= 1:
            price = 0x3fffffff
            for s in service:
                if s not in serviceDict:
                    serviceDict.add(s)
                    self.service.append(s)
                # if s[1] < price:
                #     self.service.append(s)
                #     price = s[1]
        else:
            if len(constraint) % 2 == 0:
                priceMin = constraint[0][-1]
                priceMax = constraint[1][-1]
            else:
                priceMin = constraint[1][-1]
                priceMax = constraint[2][-1]
            price = 0x3fffffff
            for s in service:
                if s not in serviceDict:
                    if priceMax >= s[1] >= priceMin:
                        serviceDict.add(s)
                        self.service.append(s)
                # if priceMax >= s[1] >= priceMin and s[1] < price:
                #     self.service.append(s)
                #     price = s[1]
        if len(self.service) == 1:
            self.service.append(self.service[0])
        # self.service = service

        self.contextFinished = []
        self._lambda = _lambda
        self.constraint = constraint
        self.u = dict()  # 某context的最优值
        self.ud = dict()  # 某context取服务d的最优值
        self.t = dict()  # 某context的次数
        self.td = dict()  # 某context取服务d的次数

        self.sa = set()  # 记录哪些服务被屏蔽
        self.bd = dict()  # bound
        self.b_ = dict()  # 存子节点的bound，用来更新self.bd
        self.epsilon = -5  # 终止参数
        self.delta = 0.1

        self.samplesum = 0
        self.bestp = -10000
        self.bestc = None

        if self.isRoot:
            self.parentFinished = True
        else:
            self.parentFinished = False

    def parent_start(self):
        d = self.sample([])
        context = [d]
        return self.children, context, "send_child_c"

    def sample(self, context):  # 抽样的时候直接不抽不符合该节点所管理约束的服务
        ct = tuple(context)
        if ct not in self.t:
            self.t[ct] = 1
        else:
            self.t[ct] += 1

        jud = 1
        while jud and self.t[ct] <= len(self.service):  # 如果不符合约束，重新采样
            jud = 0
            ctd = tuple(context + [self.service[self.t[ct] - 1]])
            times = 0
            for constraint in self.constraint:
                times += 1
                jud += self.judge(ctd, constraint, times)  # 计算某类约束的约束满足情况
            if jud:
                self.td[ctd] = -1
                self.t[ct] += 1
            else:
                self.td[ctd] = 1
        if self.t[ct] <= len(self.service):
            # ctd = tuple(context + [self.service[self.t[ct] - 1]])
            d = self.service[self.t[ct] - 1]
        else:
            xk = -10000
            d = None
            for s in self.service:
                ctd = tuple(context + [s])
                if s not in self.sa and self.td[ctd] != -1:
                    if self.bd[ctd] > xk:
                        xk = self.bd[ctd]
                        d = s
                if d is None:
                    if self.td[ctd] != -1:
                        if self.bd[ctd] > xk:
                            xk = self.bd[ctd]
                            d = s
            ctd = tuple(context + [d])
            if d:
                self.td[ctd] += 1
        return d

    def judge(self, service, constraint, times):
        consValue = [service[_s][times] for _s in range(len(service))]

        jud = 0
        for cons in constraint:
            # 计算某个约束的约束满足情况
            if cons[-2] == 0:
                if np.dot(consValue, cons[:-2]) < cons[-1]:
                    jud += 1
            else:
                if np.dot(consValue, cons[:-2]) > cons[-1]:
                    jud += 1
        return jud
                    # return (cons[-1] - np.dot(consValue, cons[:-2])) / np.dot(consValue, cons[:-2])

    def min_d(self, context):
        maxp = -10000
        maxs = None
        p = 0
        for s in context:
            p += s[0]
        for s in self.service:
            jud = 0
            times = 0
            for constraint in self.constraint:
                times += 1
                jud += self.judge(context + [s], constraint, times)  # 计算某类约束的约束满足情况
            if not jud:
                if p + s[0] - jud > maxp:
                    maxp = p + s[0] - jud  # 最大化最小化不同
                    maxs = s
        return maxp, maxs

    def is_satisfied(self, context, satisfied=False):
        ct = tuple(context)
        ep = 10000

        if self.u[ct] == -10000:  # 没有找到服务方案 不满足
            return False

        if self.t[ct] <= len(self.service):
            return False

        for s in self.service:
            ctd = tuple(context + [s])
            if s not in self.sa and self.td[ctd] != -1:  # 没有被舍弃且符合约束
                if self.u[ct] - (self.ud[ctd] + math.sqrt(math.log(2/self.delta) / self.td[ctd])) < ep:  # 最大化
                    ep = self.u[ct] - (self.ud[ctd] + math.sqrt(math.log(2/self.delta) / self.td[ctd]))
                    self.bestc = context + [s]

        if ep >= self.epsilon or satisfied:  # 终止时，找到最优的context
            for ctd in self.ud.keys():
                if self.bestp < self.ud[ctd]:
                    self.bestp = self.ud[ctd]
                    self.bestc = list(ctd)
            # print(self.bestc)
            return True
        else:
            return False

    def received_parent_c(self, context, satisfied=False):
        if len(self.children) == 0:
            l_min, d = self.min_d(context)
            if d:
                self.bd[tuple(context + [d])] = l_min
                return self.parent, (l_min, context, l_min), "send_parent_c"
            else:
                return self.parent, (-10000, context, -10000), "send_parent_c"
        else:
            d = self.sample(context)
            if d:
                return self.children, context + [d], "send_child_c"
            else:
                return self.parent, (-10000, context, -10000), "send_parent_c"

    def received_parent_f(self, context, satisfied=False):
        self.parentFinished = True
        self.contextFinished = context

        self.samplesum = 0

        if len(self.children) == 0:
            l_min, d = self.min_d(context)
            return self.children, (l_min, context + [d]), "finish"
        elif self.is_satisfied(context, satisfied):
            return self.children, self.bestc, "send_child_f"
        else:
            d = self.sample(context)
            return self.children, context + [d], "send_child_c"

    def received_child_c(self, context, satisfied=False):
        """
        :param context: context{0]为下级节点的bk'，用以计算bd；
                        context[1]为服务选择情况；
                        context[2]为目标函数+约束违背情况，用以更新u与ud（当前最优解）
        :return:消息传输的节点，消息的内容以及消息传输的类型
        """
        ctd = tuple(context[1])
        ct = tuple(context[1][:-1])

        jud = 0  # 计算约束满足情况
        times = 0
        # todo 删除约束满足
        # for constraint in self.constraint:
        #     times += 1
        #     jud += self.judge(context[1], constraint, times)  # 计算某类约束的约束满足情况

        if ct not in self.u:  # 更新u和ud
            self.u[ct] = context[2] - jud
        else:
            self.u[ct] = max(context[2] - jud, self.u[ct])
        if ctd not in self.ud:
            self.ud[ctd] = context[2] - jud
        else:
            self.ud[ctd] = max(context[2] - jud, self.ud[ctd])

        self.b_[ctd] = context[0]

        self.sa = set()
        b = -10000
        for d in self.service:  # 计算bd，向上传输的bk'为最优的bd，记为b
            _ctd = tuple(context[1][:-1] + [d])

            if _ctd not in self.b_ or self.td[_ctd] == -1:
                continue
            ld = math.sqrt(2 * self._lambda * math.log(self.t[ct]) / self.td[_ctd])

            self.bd[_ctd] = max(self.ud[_ctd] + ld, self.b_[_ctd] - jud)  # todo 做了修改

            b = max(b, self.bd[_ctd])
            if abs(self.bd[_ctd] - self.ud[_ctd]) < 0.01:
                self.sa.add(d)
        if self.parentFinished and self.is_satisfied(context[1][:-1], satisfied):
            return self.children, self.bestc, "send_child_f"
        elif self.parentFinished:
            d = self.sample(self.contextFinished)
            return self.children, self.contextFinished + [d], "send_child_c"
        else:
            return self.parent, (b, context[1][:-1], context[2] - jud), "send_parent_c"

