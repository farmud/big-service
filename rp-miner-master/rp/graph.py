from rp.settings import region_min_cover
from util import str_hash_code


class Edge:
    def __init__(self, from_, to, label):
        self.from_ = from_
        self.to = to
        self.label = label

    def reverse(self):
        self.from_, self.to = self.to, self.from_

    def __eq__(self, other):
        if isinstance(other, Edge):
            return (self.from_ == other.from_ and self.to == other.to and self.label == other.label) or \
                   (self.from_ == other.to and self.to == other.from_ and self.label == other.label)
        return False

    def __ne__(self, other):
        return not self.__eq__(other)

    def __hash__(self):
        return hash(self.from_) + hash(self.to) + hash(self.label)

    def __str__(self):
        return '{} ---> {}'.format(self.from_, self.to)


class Graph:
    def __init__(self, edges):
        v = set()
        for e in edges:
            v.add(e.from_)
            v.add(e.to)
        self.vertex = v
        self.edges = set(edges)

    def __str__(self):
        s = ''
        for e in self.edges:
            s += str(e) + '\n'
        return s


class Restrict:
    def __init__(self, re=None):
        # 时序约束 unit表示前序节点id unit表示相对时间，value为前序节点content
        if re is None:
            self.key = 'none'
            self.value_type = 'enum'
            self.value = 'none'
            self.min_value = '0'
            self.max_value = '9999'
            self.unit = 'none'
        if re is not None:
            self.key = re['key']
            self.value_type = re['valueType']
            self.min_value = re['minValue']
            self.max_value = re['maxValue']
            self.unit = re['unit']
            self.value = re['value']

    def __str__(self):
        if self.value_type == 'region':
            return '{}:{}~{} # '.format(self.key, self.min_value, self.max_value)
        if self.value_type == 'after':
            return 'run after {} # '.format(self.value)
        return '{}: {} # '.format(self.key, self.value)

    def hash_code(self):
        # key + value + valueType + maxValue + "" + maxValue + unit;
        tmp = self.key + self.value_type
        if self.value_type == 'region':
            tmp += '{}{}{}'.format(self.min_value, self.max_value, self.unit)
        else:
            tmp += self.value
        # print('{}  {}'.format(tmp, str_hash_code(tmp)))
        return str_hash_code(tmp)

    def __repr__(self):
        tmp = {
            "key": self.key,
            "value": self.value,
            "valueType": self.value_type,
            "minValue": self.min_value,
            "maxValue": self.max_value,
            "unit": self.unit
        }
        return repr(tmp)

    def similar(self, other):
        if not isinstance(other, Restrict):
            return False
        if self.value_type != other.value_type:
            return False
        if self.value_type == 'enum':
            return self.key == other.key and self.value == other.value
        if self.value_type == 'service-provider':
            return self.value == other.value
        # TODO after在挖掘频繁子图时就使用？
        if self.value_type == 'after':
            # 时序约束 unit表示前序节点id unit表示相对时间，value为前序节点content
            return self.value == other.value
        if self.value_type == 'region':
            if self.key != other.key or self.unit != other.unit:
                return False
            # 无交叉
            if self.min_value >= other.max_value or self.max_value < other.min_value:
                return False
            # other包含在自身当中
            if self.min_value <= other.min_value and self.max_value >= other.max_value:
                return True
            s_length = self.max_value - self.min_value
            o_length = other.max_value - other.min_value
            # 有交叉 other偏左
            if self.min_value >= other.min_value and self.max_value >= other.max_value:
                cover = other.max_value - self.min_value
                if cover / s_length >= region_min_cover and cover / o_length >= region_min_cover:
                    return True
                if (o_length - cover) / s_length <= 1 - region_min_cover:
                    return True
            # 有交叉 other偏右
            if self.min_value <= other.min_value and self.max_value <= other.max_value:
                cover = self.max_value - other.min_value
                if cover / s_length >= region_min_cover and cover / o_length >= region_min_cover:
                    return True
                if (o_length - cover) / s_length <= 1 - region_min_cover:
                    return True
            return False


class Tree:
    def __init__(self):
        self.require_id = -1
        self.goal_id = -1
        self.content = ''
        self.parent_id = -1
        self.restricts = []
        self.children = []

    def __str__(self, blanking=''):
        s = '{}{} {}\t'.format(blanking, self.goal_id, self.content)
        for re in self.restricts:
            s += str(re)
        s += '\n'
        for child in self.children:
            s += child.__str__(blanking + '\t')
        return s

    def __repr__(self):
        goal = {
            'content': self.content,
            'restricts': self.restricts
        }
        tmp = {
            'goal': goal,
            'children': self.children
        }
        return repr(tmp)

    def hash_code(self, depth=0):
        hash_ = str_hash_code(self.content + str(depth))
        for res in self.restricts:
            hash_ += res.hash_code()
        for child in self.children:
            hash_ += child.hash_code(depth + 1)
        return hash_


if __name__ == '__main__':
    a = Restrict()
    a.key = 'test'
    a.value_type = 'region'
    a.unit = 'yuan'
    b = Restrict()
    b.key = 'test'
    b.value_type = 'region'
    b.unit = 'yuan'
    a.min_value = 10
    a.max_value = 20
    b.min_value = 9
    b.max_value = 11
    print(a.similar(b))
