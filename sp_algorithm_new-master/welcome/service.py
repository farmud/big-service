import os
import numpy as np

# service_data = os.path.join("C:/Users/21432/Desktop/autogame/config/")
# service_data = open("C:/代码/sp_algorithm_new/dataset1/wslist.txt", "r")


def readqos(f):
    tps = []
    data = f.readlines()
    for d in data:
        tp = d.split("\n")
        tp = tp[0].split("\t")
        if tp[-1] == '':
            tp = tp[:-1]
        tps.append(list(map(float, tp)))
    return tps


def averageqos(rts):
    rt_means = []
    rt_failure = []
    for rt in rts:
        i = 0
        sum = 0
        for _rt in rt:
            if _rt >= 0:
                i += 1
                sum += _rt
        rt_means.append(sum / i)
        rt_failure.append(len(rt) - i)
    return rt_means, rt_failure


services = []
rts = []
tps = []
with open("C:/代码/sp_algorithm_new/dataset1/wslist.txt", "r") as f:
    data = f.readlines()
    for d in data:
        service = d.split("\n")
        service = service[0].split("\t")
        services.append(service)

with open("C:/代码/sp_algorithm_new/dataset1/rtMatrix.txt", "r") as f:
    rts = readqos(f)

with open("C:/代码/sp_algorithm_new/dataset1/tpMatrix.txt", "r") as f:
    tps = readqos(f)

rts = np.array(rts)
tps = np.array(tps)

rts = rts.reshape((5825, 339))
tps = tps.reshape((5825, 339))
print(rts.shape)
print(tps.shape)

rt_means, rt_failure = averageqos(rts)
tp_means, tp_failure = averageqos(tps)
print(rt_means)
print(rt_failure)
print(tp_failure)