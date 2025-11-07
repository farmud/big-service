import math
import random
import copy
import time

# 贪心算法
class TSP:
    def __init__(self, n, goalNode, constraint, optTarget, distance):
        self.n = n + 1
        self.goalNode = goalNode
        self.constraint = constraint + [0]
        self.optTarget = optTarget
        self.distance = distance
        # 初始温度 结束温度
        self.T0 = 30
        self.Tend = 1e-8
        # 循环控制常数
        self.L = 10
        # 温度衰减系数
        self.a = 0.98

        for key in self.goalNode:
            for i in range(len(self.goalNode[key])):
                self.goalNode[key][i]["reqId"] = key

    # 计算总距离
    def calc_best(self, rou):
        sumdis = 0.0
        for i in range(self.n - 1):
            sumdis += self.distance[rou[i]["nodeId"]][rou[i + 1]["nodeId"]]
        sumdis += self.distance[rou[self.n - 1]["nodeId"]][rou[0]["nodeId"]]
        for i in range(self.n):
            if self.optTarget in rou[i]["optTarget"]:
                sumdis += rou[i]["optTarget"][self.optTarget]
        return sumdis

    def getnewroute(self, route, times):
        # 如果是偶数次，二变换法
        current = copy.copy(route)

        if (times % 2 == 0) or (self.n <= 2):
            u = random.randint(0, self.n - 1)
            v = random.randint(0, self.n - 1)
            current[u] = random.choice(self.goalNode[current[u]["reqId"]])  # 修改的地方
            current[v] = random.choice(self.goalNode[current[v]["reqId"]])
            temp = current[u]
            current[u] = current[v]
            current[v] = temp
        # 如果是奇数次，三变换法
        else:
            temp2 = random.sample(range(0, self.n), 3)
            temp2.sort()
            u = temp2[0]
            v = temp2[1]
            w = temp2[2]
            w1 = w + 1
            temp3 = [0 for col in range(v - u + 1)]
            j = 0
            for i in range(u, v + 1):
                temp3[j] = current[i]
                j += 1

            for i2 in range(v + 1, w + 1):
                current[i2 - (v - u + 1)] = current[i2]
            w = w - (v - u + 1)
            j = 0
            for i3 in range(w + 1, w1):
                current[i3] = temp3[j]
                j += 1
        return current

    def solve(self):
        # 得到初始解以及初始距离
        route = []
        for i in range(self.n):
            route.append(random.choice(self.goalNode[self.constraint[i]]))
        total_dis = self.calc_best(route)
        # print("初始路线：", route)
        # print("初始距离：", total_dis)
        # 新解
        newroute = []
        new_total_dis = 0.0
        best = route
        best_total_dis = total_dis
        t = self.T0

        while True:
            if t <= self.Tend:
                break
            # 令温度为初始温度
            for rt2 in range(self.L):
                newroute = self.getnewroute(route, rt2)
                new_total_dis = self.calc_best(newroute)
                delt = new_total_dis - total_dis
                if delt <= 0:
                    route = newroute
                    total_dis = new_total_dis
                    if best_total_dis > new_total_dis:
                        best = newroute
                        best_total_dis = new_total_dis
                elif delt > 0:
                    p = math.exp(-delt / t)
                    ranp = random.uniform(0, 1)
                    if ranp < p:
                        route = newroute
                        total_dis = new_total_dis
            t = t * self.a
        # print("现在温度为：", t)
        # print("最佳路线：", best)
        # print("最佳距离：", best_total_dis)
        return best, best_total_dis


if __name__ == "__main__":
    n = 3
    constraint = [2218, 2220, 2221]
    goalNode = {
        2218: [{'nodeId': 0, 'optTarget': {'用户评分': 5.0}}, {'nodeId': 1, 'optTarget': {'用户评分': 4.0}}],
        2220: [{'nodeId': 0, 'optTarget': {'用户评分': 4.5}}],
        2221: [{'nodeId': 0, 'optTarget': {'用户评分': 4.1}}],
        2222: [{'nodeId': 0, 'optTarget': {'用户评分': 4.6}}],
        2223: [{'nodeId': 0, 'optTarget': {'用户评分': 4.6}}],
        2224: [{'nodeId': 0, 'optTarget': {}}],
        2225: [{'nodeId': 0, ' optTarget': {}}],
        2226: [{'nodeId': 0, 'optTarget': {}}],
        2227: [{'nodeId': 0, 'optTarget': {}}],
        2228: [{'nodeId': 0, 'optTarget': {}}],
        2229: [{'nodeId': 0, 'optTarget': {}}],
        0: [{'nodeId': 2, 'optTarget': {}}],
    }

    optTarget = "用户评分"
    distance = [
        [0, 0.5, 0],
        [0.5, 0, 0],
        [0, 0, 0]
    ]
    tsp = TSP(n, goalNode, constraint, optTarget, distance)
    tsp.solve()
