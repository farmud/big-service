from django.conf.urls import url, include
import welcome.views as views
import welcome.views2 as views2
import experiment.experiment as experiment
import experiment.experiment2 as experiment2
import experiment.semidistributed as semidistributed


urlpatterns = [
    url(r'hello$', views.hello),
    url(r'helloworld$', views.hellopost),
    # url(r'addrecord$', views.addrecord),
    # 未修改
    url(r'getrequest$', views.getrequest),
    # 现在修改使用的是这个方法，大服务平台调用生成服务方案
    url(r'getrequest-node$', views.getrequest_node),
    # 未修改
    url(r'getrequest-center$', views.getrequest_center),
    # url(r'updatep$', views.updatep),

    #生成服务方案后，选择该流程
    url(r'delsub$', views.delsub),
    # 选择该流程时用到，判断是否有未绑定的服务
    url(r'runsp$', views.runsp),
    # 执行服务模式时用到，不好使
    url(r'runscheme$', views.runscheme),
    url(r'rs$', views.runscheme2),
    url(r'addmodel$', views.addmodel),
    url(r'bmm$', views.build_matching_matrix),    # 构造偶对表,ok
    url(r'umm$', views.update_matching_matrix),#更新关联矩阵
    url(r'mkx$', views.makeX),
    url(r'test$', views.test),
    url(r'sss$', views.searchspservice),
    # 在rp-sp匹配前调用，目的是
    url(r'miv$', views.matchinginitialvalue),
    url(r'interface1$', views2.interface1),
    url(r'interface2$', views2.interface2),
    url(r'interface3$', views2.interface3),
    url(r'DUCTstart$', experiment.DUCTstart),
    url(r'receiveRequirements$', experiment.receiveRequirements),
    url(r'DUCTConstraint$', experiment.DUCTConstraint),
    url(r'exp1$', experiment2.exp1),
    url(r'exp2$', experiment2.exp2),
    url(r'expsemi$', semidistributed.expSemi),
    url(r'prepareSemi$', semidistributed.prepareSemi)
]
