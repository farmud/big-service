from rp.gym_db import get_all_requirements, get_goals
import requests

from rp.settings import require_url, db, RpSettings
from sp import precise


def intentionTree2taskList(rp_settings, start='2000-01-01', end='3000-12-31', from_file=None):

    def tree2task(require):
        task = []
        restricts=require['goal']['restricts']
        t=[0]*12
        t[7]=1
        t[9]=1
        t[11] = 1
        t[0]=require['goal']['content']
        for restrict in restricts:
            type=restrict['valueType']
            if type=='service-provider':
                t[1]=restrict['value']
            elif type=='after':
                t[2]=restrict['value']
            elif type=='enum':
                key=restrict['key']
                if key == 'cons_enum_1':
                    t[3]=restrict['value']
                elif key == 'cons_enum_1':
                    t[4]=restrict['value']
                else :
                    t[5]=restrict['value']
            else:
                key = restrict['key']
                if key == 'ConsRegion_1':
                    t[6]=restrict['minValue']/1000
                    t[7]=restrict['maxValue']/1000
                elif key == 'ConsRegion_2':
                    t[8] = restrict['minValue']/1000
                    t[9] = restrict['maxValue']/1000
                else:
                    t[10] = restrict['minValue']/1000
                    t[11] = restrict['maxValue']/1000
        task.append(t)
        for child in require['children']:
            t=tree2task(child)
            task.extend(t)
        return task

    requirements = get_all_requirements(rp_settings, start, end, from_file=from_file)
    task_lists = []
    for require in requirements:
        task=tree2task(require)
        task_lists.append(task)
    return task_lists

REQ_PATH = '../data/requirements.json'
if __name__ == '__main__':
    rp_settings = RpSettings()
    task_lists = intentionTree2taskList(rp_settings, from_file=REQ_PATH)

    model = precise.PRECISE(task_lists,1)
    model.start()