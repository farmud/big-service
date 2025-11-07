# mysql
# db = {
#     'host': 'localhost',
#     'port': 3306,
#     'user': 'root',
#     'passwd': '123456',
#     'charset': 'utf-8',
#     'db': 'big_service'
# }

db = {
    'host': 'localhost',
    'port': '3306',
    'user': 'root',
    'passwd': '123456',
    'charset': 'utf-8',
    'db': 'big_service_v2_distributed'
}

require_url = 'http://localhost:8083'
# require_url = 'http://require-v2-linan.192.168.42.159.nip.io'
restrict_min_sup = 2
region_min_cover = 0.8 #两个区间约束的交集/约束》0.8才能算作这两个约束相似
graph_min_sup = 2
server_port = 8082


class RpSettings:
    def __init__(self):
        self.require_url = 'http://localhost:8083'
        self.restrict_min_sup = 3 #gspan最小支持度 最少出现3次 support
        self.region_min_cover = 0.8 #两个区间约束的交集/约束》0.8才能算作这两个约束相似
        self.graph_min_sup = 3 #相似片段的约束至少要有3个重合才行 聚合度p，一般设置为和support相同
        self.duplicate_num = 100
