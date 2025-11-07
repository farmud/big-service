import getopt
import json
import sys
import time

from flask import Flask, request

from db import del_extra_req
from main import rp_miner
from flask import jsonify
from flask_cors import CORS
from req_generator import data_gen
from rp.settings import server_port, RpSettings

import jieba.analyse

app = Flask(__name__)
rp_settings = RpSettings()


@app.route('/api/rp-miner')
def miner():
    min_sup = int(request.args.get('sup'))
    start = request.args.get('start')
    end = request.args.get('end')
    min_grading = int(request.args.get('grad'))
    if min_grading != -1:
        rp_settings.duplicate_num = min_grading
    if min_sup != -1:
        rp_settings.restrict_min_sup = min_sup
        rp_settings.graph_min_sup = min_sup
    if start == '-1':
        if end == '-1':
            # 挖掘全部
            res = rp_miner(rp_settings)
        else:
            # 从上次开始
            with open('./date', 'r') as f:
                last_time = f.read()
            res = rp_miner(rp_settings, start=last_time)
    else:
        # 指定时间范围
        res = rp_miner(rp_settings, start=start, end=end)
    t = repr(res).replace('\'', '\"')
    t = json.loads(t)
    today = time.strftime("%Y-%m-%d", time.localtime(time.time()))
    with open('./date', 'w') as f:
        f.write(today)
    return jsonify(t)


@app.route('/api/gen-reqs')
def gen_reqs():
    rps = data_gen()
    t = repr(rps).replace('\'', '\"')
    t = json.loads(t)
    return jsonify(t)


@app.route('/api/del-extra-req')
def del_req():
    del_extra_req()
    return 'success'


@app.route('/api/get-keywords')
def get_keywords():
    topk = int(request.args.get('topk'))
    content = request.args.get('content')
    res = jieba.analyse.extract_tags(content, topK=topk)
    return jsonify(res)


@app.route('/')
def hello():
    return 'hello'


def handle_argv(argv):
    try:
        opts, args = getopt.getopt(argv, '-e:-u', ['env=', 'url='])
    except:
        pass
    for opt, arg in opts:
        if opt in ('-e', '--env'):
            if arg == 'dev':
                rp_settings.require_url = 'http://localhost:8080'
        if opt in ("-u", "--url"):
            rp_settings.require_url = arg


if __name__ == "__main__":
    handle_argv(sys.argv[1:])
    # rp_settings.require_url = 'http://172.20.14.142:8080'
    CORS(app, supports_credentials=True)
    app.run(host='0.0.0.0', port=server_port)
