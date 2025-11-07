from sklearn import cluster
from sklearn import metrics
from sklearn import decomposition
import numpy as np
from sklearn import datasets
from sklearn.preprocessing import OneHotEncoder
import random
import time
import math
import pickle
import json
import requests
from operator import itemgetter
from itertools import groupby
from project import settings


def timedecay(nowtime, oldtime):
    """
    用于计算时间衰减
    :param nowtime:计算匹配度时的时间
    :param oldtime:第i次执行时的时间
    :return:
    """
    t = float(time.strftime("%d", time.localtime(nowtime - oldtime))) / 7
    return 1 - math.exp(-t)


def makeRandX(centers, continuous, discrete, seed=13, n_samples=1000,
              time1=(2019, 10, 15, 0, 0, 0, 0, 0, 0),
              time2=(2019, 11, 15, 0, 0, 0, 0, 0, 0)):
    """
    随机生成一些情景
    :param centers: 聚类的中心数量
    :param continuous: 连续特征的数量
    :param discrete: 离散特征的数量
    :param seed: 随机种子
    :param n_samples: 生成样本数量
    :param time1: 最早时间
    :param time2: 最晚时间
    :return:
    """

    # 离散的特征，每个特征有百分之五的几率偏离center，从variable_set[i]剩下的部分中随机选一个
    def rand(center):
        x = [random.random() for _ in range(len(center))]
        y = [center[i] if x[i] > 0.05 else random.choice(list(variable_set[i] - {center[i]})) for i in
             range(len(center))]
        return y

    def maketime(time1, time2, n_samples):
        start = time.mktime(time1)
        end = time.mktime(time2)
        date_list = []
        for i in range(n_samples):
            date_list.append(random.randint(start, end))
        return date_list

    random.seed(seed)

    # 年龄，温度，最小金额，最大金额，最小执行时间，最大执行时间 gym：现在只有前两个
    center = [
        [random.randint(25, 60), random.randint(-10, 30)] for _ in range(centers)
    ]

    # 围绕中心生成聚类，特征数是2，因为有两个连续的特征，生成1000个样本
    X, y = datasets.make_blobs(n_samples=n_samples, n_features=continuous, centers=center, cluster_std=1,
                               random_state=seed)

    date_list = maketime(time1, time2, len(X))

    mean = np.mean(X, axis=0)

    # 调整越界数值
    X[:, 0][X[:, 0] < 15] = 15
    X[:, 0][X[:, 0] > 80] = 80
    X[:, 1][X[:, 1] < -20] = -20
    X[:, 1][X[:, 1] > 40] = 40
    # X[:, 2][X[:, 2] < 0] = 0
    # X[:, 2][X[:, 2] > 200] = 0
    # X[:, 3][X[:, 3] < 200] = 5000
    # X[:, 3][X[:, 3] > 5000] = 5000
    # X[:, 4][X[:, 4] < 0] = 0
    # X[:, 4][X[:, 4] > 1800] = 0
    # X[:, 5][X[:, 5] < 1800] = 3600
    # X[:, 5][X[:, 5] > 3600] = 3600

    X = np.rint(X)

    variable_set = [
        {'男', '女'},
        {'学生', '老师', '工程师', '快递员', '保姆'},
        {'小学', '初中', '高中', '大学'},
        {'夜间', '上午', '下午', '晚上'},
        {'节假日', '工作日'},
        {'室内', '室外'},
        {'晴天', '阴天', '雨天', '雾霾'}
    ]
    context = [
        "年龄", "温度",
        "性别", "职业", "学历", "一天的时间段", "节假日", "环境", "天气"
    ]
    # 性别 职业 学历 一天的时间段 节假日 室内室外 天气
    center = [
        [random.choice(list(variable_set[i])) for i in range(discrete)] for _ in range(centers)
    ]

    _X = np.array([
        rand(center[y[i]]) for i in range(len(X))
    ])

    return X, _X, context, date_list


def construct_clusters(X, _X, context, date_list, centers, continuous, discrete, x=2, y=10):
    """
    对每一个key，将PCA降维后的情景信息进行聚类。对于连续型的情景信息我们使用标准化欧氏距离计算两个情境的相似程度, 对于离散型的情景信息, 我们将包含 k 个类别的变量转换成 k 个 0-1 变量。
    把聚类的结果用情景范围表示出来，并使用上述匹配度计算方法计算匹配度，即为所构建的偶对表的一部分。
    :param X: 连续情景
    :param _X: 离散情景
    :param context: 上下文情景的名字
    :param date_list: 时间情景
    :param centers: 中心数量
    :param continuous: 连续情景数量
    :param discrete: 离散情景数量
    :param x:簇数量>=x
    :param y:簇数量<=y
    :return:
    """

    def save(model):
        # output = open("%s.pkl" % string, "wb")
        # model = pickle.dump(model, output)
        # output.close()
        # return model
        return pickle.dumps(model)

    X_pre = np.hstack((X, _X))  # 拼接

    # 预处理：对于连续型的情景信息我们使用标准化欧氏距离计算两个情境的相似程度, 对于离散型的情景信息, 我们将包含 k 个类别的变量转换成 k 个 0-1 变量。
    mean = np.mean(X, axis=0)  # 平均
    std = np.std(X, axis=0)  # 标准差
    print(mean)
    X[:, 0] = (X[:, 0] - mean[0]) / std[0]
    X[:, 1] = (X[:, 1] - mean[1]) / std[1]

    enc = OneHotEncoder()
    enc.fit(_X)
    _X = enc.transform(_X).toarray()
    enc = save(enc)  # 保存enc

    # PCA
    X_pca = np.hstack((X, _X))  # 拼接处理后的数据
    PCA = decomposition.PCA(n_components=10)  # 创建一个PCA模型 todo gym：这里不能配置
    PCA.fit(X_pca)  # 训练，训练过程将学习数据的最大方差方向
    X_pca = PCA.transform(X_pca)  # 将 X_pca 传递给 PCA 模型进行降维
    PCA = save(PCA)  # 保存PCA

    ans = dict()
    json = []  # 向数据库传的数据
    model = []
    for k in range(x, y):
        ans = dict()
        clusters = cluster.Birch(n_clusters=k)
        for i in range(len(X_pca) // 100):  # 部分拟合模型：以 100 个数据点为单位对 X_pca 数据进行部分拟合。对每块数据重复调用 partial_fit()函数。
            clusters.partial_fit(X_pca[i * 100: (i + 1) * 100])
        if len(X_pca) % 100 > 0:
            clusters.partial_fit(X_pca[len(X_pca) // 100 * 100:])

        y_pred = clusters.predict(X_pca)
        print("n_clusters=", k,
              "score:", metrics.silhouette_score(X_pca, y_pred))

        # 保存模型
        # model = save(clusters, "model")
        model.append([save(clusters), k, y_pred, metrics.silhouette_score(X_pca, y_pred)])

    def takescore(x):
        return x[3]

    model.sort(key=takescore, reverse=True)

    y_pred = model[0][2]  # 最好的

    for i in range(len(y_pred)):
        if y_pred[i] in ans:
            ans[y_pred[i]].add(i)
        else:
            ans[y_pred[i]] = {i}
    now = time.time()
    matching_degree = []  # 匹配度
    for i in ans.keys():
        # 统计聚类内容
        _json = dict()
        _set = ans[i]
        _list_list = [[] for _ in range(continuous)]  # 连续部分
        _list_set = [dict() for _ in range(discrete)]  # 离散部分
        _list = _list_list + _list_set
        _len = len(_set)
        t = 0  # 时间衰减后的次数
        for j in _set:
            t += timedecay(now, date_list[j])
            x = X_pre[j]
            for k in range(continuous):
                _list[k].append(x[k])
            for k in range(continuous, continuous + discrete):
                if x[k] in _list[k]:
                    _list[k][x[k]] += 1
                else:
                    _list[k][x[k]] = 1
        for j in range(continuous):
            _list[j] = list(map(eval, _list[j]))
            _list[j].sort()
            if _len > 1:
                _min, _max = min(_list[j][_len // 10: - _len // 10]), max(_list[j][_len // 10: - _len // 10])
            else:
                _min, _max = min(_list[j]), max(_list[j])
            _json[context[j]] = str(_min) + "~" + str(_max)
        for j in range(continuous, continuous + discrete):
            items = list(_list[j].items())
            _json[context[j]] = str()
            items.sort(key=lambda x: x[1], reverse=True)
            for k in items:
                if k[1] > _len // 10:
                    _json[context[j]] = _json[context[j]] + k[0] + ","
                else:
                    break
            _json[context[j]] = _json[context[j]][: -1]
        matching_degree.append((t / _len + 1) / 2 * math.sqrt(_len))  # 计算匹配度 todo gym:没加上约束满足度 （T+C）/sprt(N)
        json.append([str(_json).replace("'", '"'), _len])

    # 匹配度归一化
    md_all = sum(matching_degree)
    for i in range(len(matching_degree)):
        json[i].append(matching_degree[i] / md_all)

    json_model = {
        "enc": str(enc, encoding="iso-8859-1"),
        "pca": str(PCA, encoding="iso-8859-1"),
        "model": str(model[0][0], encoding="iso-8859-1"),
        "score": model[0][3]
    }

    return json, json_model


def update_clusters(X, _X, context, date_list, centers, continuous, discrete,
                    X_old, _X_old, date_list_old, models=None, score=0.00001):
    def openn(string):
        input = open("%s.pkl" % string, "rb")
        model = pickle.load(input)
        return model

    def save(model):
        # output = open("%s.pkl" % string, "wb")
        # model = pickle.dump(model, output)
        # output.close()
        # return model
        return pickle.dumps(model)

    X_pre = np.vstack((np.hstack((X, _X)), np.hstack((X_old, _X_old))))
    X_pre_all = np.vstack((X, X_old))
    _X_pre_all = np.vstack((_X, _X_old))
    # f = open("a.txt", "w")
    # for i in range(len(X_pre)):
    #     s = "(" + "'" + str(i) + "', '1', " + str(date_list[i]) + ", "
    #     for k in range(continuous):
    #         s = s + X_pre[i][k] + ', '
    #     for k in range(continuous, continuous + discrete):
    #         s = s + "'" + X_pre[i][k] + "', "
    #     s = s + ');'
    #     f.write("'INSERT INTO `logs` VALUES " + s + '\r\n')

    # 标准化

    mean = np.mean(X_old, axis=0)  # 从数据库中读取
    std = np.std(X_old, axis=0)
    X[:, 0] = (X[:, 0] - mean[0]) / std[0]
    X[:, 1] = (X[:, 1] - mean[1]) / std[1]
    X_old[:, 0] = (X_old[:, 0] - mean[0]) / std[0]
    X_old[:, 1] = (X_old[:, 1] - mean[1]) / std[1]

    if models:
        enc = pickle.loads(models[0])
    else:
        enc = openn("enc")
    _X = enc.transform(_X).toarray()
    _X_old = enc.transform(_X_old).toarray()
    enc = pickle.dumps(enc)

    # PCA
    X_pca_old = np.hstack((X_old, _X_old))
    X_pca = np.hstack((X, _X))
    if models:
        PCA = pickle.loads(models[1])
    else:
        PCA = openn("PCA")
    X_pca_old = PCA.transform(X_pca_old)
    X_pca = PCA.transform(X_pca)
    X_all = np.vstack((X_pca, X_pca_old))
    PCA = pickle.dumps(PCA)

    date_list = date_list + date_list_old

    json = []  # 向数据库传的数据

    ans = dict()
    # 读取模型
    if models:
        clusters = pickle.loads(models[2])
    else:
        clusters = openn("model")

    # 训练模型
    for i in range(len(X_pca) // 100):
        clusters.partial_fit(X_pca[i * 100: (i + 1) * 100])
    if len(X_pca) % 100 > 0:
        clusters.partial_fit(X_pca[len(X_pca) // 100 * 100:])
    y_pred = clusters.predict(X_all)
    # kk = OneHotEncoder()
    # kk.fit(y_pred.reshape((len(y_pred)), 1))
    # print(kk.transform([[y_pred[0]]]).toarray())
    k = len(OneHotEncoder().fit(y_pred.reshape((len(y_pred)), 1)).transform([[y_pred[0]]]).toarray()[0])
    print("n_clusters=", k,
          "score:", metrics.silhouette_score(X_all, y_pred))
    if (score - metrics.silhouette_score(X_all, y_pred)) / score > 0.05:
        json, json_model = construct_clusters(X_pre_all, _X_pre_all, context, date_list, centers, continuous, discrete,
                                              k - 1, k + 2)
    else:
        model = save(clusters)

        for i in range(len(y_pred)):
            if y_pred[i] in ans:
                ans[y_pred[i]].add(i)
            else:
                ans[y_pred[i]] = {i}

        now = time.time()
        matching_degree = []
        for i in ans.keys():
            _json = dict()
            _set = ans[i]
            _list_list = [[] for _ in range(continuous)]  # 连续部分
            _list_set = [dict() for _ in range(discrete)]  # 离散部分
            _list = _list_list + _list_set
            _len = len(_set)
            t = 0  # 时间衰减后的次数
            for j in _set:
                t += timedecay(now, date_list[j])
                x = X_pre[j]
                for k in range(continuous):
                    _list[k].append(x[k])
                for k in range(continuous, continuous + discrete):
                    if x[k] in _list[k]:
                        _list[k][x[k]] += 1
                    else:
                        _list[k][x[k]] = 1

            for j in range(continuous):
                _list[j] = list(map(eval, _list[j]))
                _list[j].sort()
                if _len > 1:
                    _min, _max = min(_list[j][_len // 10: - _len // 10]), max(_list[j][_len // 10: - _len // 10])
                else:
                    _min, _max = min(_list[j]), max(_list[j])
                _json[context[j]] = str(_min) + "~" + str(_max)
            for j in range(continuous, continuous + discrete):
                items = list(_list[j].items())
                _json[context[j]] = str()
                items.sort(key=lambda x: x[1], reverse=True)
                for k in items:
                    if k[1] > _len // 10:
                        _json[context[j]] = _json[context[j]] + k[0] + ","
                    else:
                        break
                _json[context[j]] = _json[context[j]][: -1]
            matching_degree.append((t / _len + 1) / 2 * math.sqrt(_len))  # 计算匹配度
            json.append([str(_json).replace("'", '"'), _len])

        # TODO 匹配度计算
        md_all = sum(matching_degree)
        for i in range(len(matching_degree)):
            json[i].append(matching_degree[i] / md_all)

        json_model = {
            "enc": str(enc, encoding="iso-8859-1"),
            "pca": str(PCA, encoding="iso-8859-1"),
            "model": str(model, encoding="iso-8859-1"),
            "score": max(score, metrics.silhouette_score(X_all, y_pred))
        }

    return json, json_model


def find_md(rp_id, context, strategy, pos="node"):
    """
    调用接口-根据rp获取符合context条件的rpsp，并按照策略选取
    :param rp_id: 需求id
    :param context: 需求上下文
    :param strategy: 选取rpsp的策略
    :param pos: 节点
    :return: topk个匹配度>阈值的rpsp_list，不够-有多少返回多少，没有满足的返回所有满足context的
    """
    postdata = json.dumps({
        "rpId": rp_id,
        "context": str(context)
    })
    if pos == "node":
        rpsp_list = requests.post(settings.spurl + "findtimesandp", data=postdata,
                                  headers={"content-type": "application/json"})
    else:
        rpsp_list = requests.get(
            settings.spurl_center + "query/rpsprecord?rpid=" + str(rp_id) + "&context=" + str(context))
    rpsp_list = json.loads(rpsp_list.text)
    print(rpsp_list)
    for mm in rpsp_list:
        if "rpId" not in mm:
            mm["rpId"] = mm["rp_id"]
            mm["spId"] = mm["sp_id"]
    rpsp_list.sort(key=lambda x: x["p"])  # 按照匹配度排序
    topk = strategy["topk"]
    threshold = strategy["threshold"]
    rpsp_topk = [i for i in rpsp_list if i["p"] > float(threshold)]
    if len(rpsp_topk) == 0:
        rpsp_topk = rpsp_list
    if topk > len(rpsp_topk):
        return rpsp_topk
    else:
        return rpsp_topk[:topk]


def getdict(rr, continuous, discrete, past, now):
    """
    选择时间范围内的rr，映射成字典，key是（rp，sp）,value是rr中的情景信息
    :param rr: 获取到的log
    :param continuous: 连续的情景特征数量
    :param discrete: 离散的情景特征数量
    :param past: 最早时间
    :param now: 最晚时间
    :return:连续情景字典、离散情景字典、日期
    """
    X_dict, _X_dict, date_list_dict = dict(), dict(), dict()
    for sid, req in groupby(rr, key=itemgetter("solutionid")):
        r_solution = requests.get(settings.spurl + "findsolution?sid=" + sid).text
        # r_solution = json.loads(json.loads(r_solution)["srpsp"])
        # todo gym:暂时写死
        # r_solution = {"34": "50"}
        X = []
        _X = []
        date_list = []
        _req = list(req)

        for i in _req:
            l = list(i.values())[2:]
            if (l[0] < now) and (l[0] > past):
                date_list.append(l[0])
                X.append(l[1: continuous + 1])
                _X.append(l[continuous + 1: continuous + discrete + 1])
        if len(X) > 0:
            for key, value in r_solution.items():
                if (key, value) not in X_dict:
                    X_dict[(key, value)] = np.array(X)
                    _X_dict[(key, value)] = np.array(_X)
                    date_list_dict[(key, value)] = list(date_list)
                else:
                    X_dict[(key, value)] = np.vstack((X_dict[(key, value)], np.array(X)))
                    _X_dict[(key, value)] = np.vstack((_X_dict[(key, value)], np.array(_X)))
                    date_list_dict[(key, value)] = date_list_dict[(key, value)] + list(date_list)
    return X_dict, _X_dict, date_list_dict


def getdictandold(rr, continuous, discrete, past, now):
    X_dict, _X_dict, date_list_dict, X_old_dict, _X_old_dict, date_list_old_dict = \
        dict(), dict(), dict(), dict(), dict(), dict()
    for sid, req in groupby(rr, key=itemgetter("solutionid")):
        r_solution = requests.get(settings.spurl + "findsolution?sid=" + sid).text
        r_solution = json.loads(json.loads(r_solution)["srpsp"])
        X = []
        _X = []
        date_list = []
        X_old = []
        _X_old = []
        date_list_old = []
        _req = list(req)

        for i in _req:
            l = list(i.values())[2:]
            if (l[0] < now) and (l[0] > past):
                date_list.append(l[0])
                X.append(l[1: continuous + 1])
                _X.append(l[continuous + 1: continuous + discrete + 1])
            else:
                date_list_old.append(l[0])
                X_old.append(l[1: continuous + 1])
                _X_old.append(l[continuous + 1: continuous + discrete + 1])
        # X = np.array(X)
        # _X = np.array(_X)
        # X_old = np.array(X_old)
        # _X_old = np.array(_X_old)
        if len(X) > 0:

            for key, value in r_solution.items():
                if (key, value) not in X_dict:
                    X_dict[(key, value)] = np.array(X)
                    _X_dict[(key, value)] = np.array(_X)
                    date_list_dict[(key, value)] = list(date_list)
                    X_old_dict[(key, value)] = np.array(X_old)
                    _X_old_dict[(key, value)] = np.array(_X_old)
                    date_list_old_dict[(key, value)] = list(date_list_old)
                else:
                    X_dict[(key, value)] = np.vstack((X_dict[(key, value)], np.array(X)))
                    _X_dict[(key, value)] = np.vstack((_X_dict[(key, value)], np.array(_X)))
                    date_list_dict[(key, value)] = date_list_dict[(key, value)] + list(date_list)
                    X_old_dict[(key, value)] = np.vstack((X_old_dict[(key, value)], np.array(X_old)))
                    _X_old_dict[(key, value)] = np.vstack((_X_old_dict[(key, value)], np.array(_X_old)))
                    date_list_old_dict[(key, value)] = date_list_old_dict[(key, value)] + list(date_list_old)

    return X_dict, _X_dict, date_list_dict, X_old_dict, _X_old_dict, date_list_old_dict
