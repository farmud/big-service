
import json


def addS(serviceFeatures, task,ser2idxdiv, ser2idxmod, reduct=False, sSet=None):
    services_list=[]
    for t  in task:
        add_services=[]
        #每个t都是12列
        serIdx=str(t[0][6:]) #类别
        services=serviceFeatures[serIdx] #属于这个类别的所有服务
        min_cost=t[-4]
        max_cost = t[-3]
        min_qua=t[-2]
        max_qua=t[-1]


        for i , service in enumerate(services):
            print(i)
            ser0 = service[-4]
            ser1 = service[-3]
            serCost = service[-2]
            serQuality = service[-1]
            serIdx = int(serIdx)
            if min_cost <= serCost <= max_cost and min_qua <= serQuality <= \
                    max_qua:
                add_services.append(i)
        services_list.append(add_services)
    print(services_list)
class PRECISE:
    def __init__(self,tasks,reduct):
        self.tasks=tasks
        self.reduct=reduct



    def start(self):

        with open(f"../data/service/serviceFeature.data", "r") as f:
            serviceFeature = json.load(f)
            # print(np.array(serviceFeature).shape)


        serCategory = len(serviceFeature.keys())
        ser2idxdiv = []
        ser2idxmod = []
        for key in serviceFeature.keys():
            index = int(key) - 1
            ser2idxdiv += [index] * len(serviceFeature[key]) # 服务类别列表
            ser2idxmod += [i for i in range(len(serviceFeature[key]))]

        tasks = self.tasks
        task=tasks[0]
        # for task in tasks:
        #     pris = addS(serviceFeature, task, ser2idxdiv, ser2idxmod, reduct=self.reduct)
        services_list = addS(serviceFeature, tasks[0], ser2idxdiv, ser2idxmod, reduct=self.reduct)
        choice_list=[]
        for t,services in zip(task,services_list):
            if len(services)!=0:
                choice_list+=1
                #从满足约束的服务中选择质量最好的
            else:
                choice_list += 1


        #先获取任务对应的，服务。约束
    # 约束
    #传入精确算法
#目标函数时 约束是