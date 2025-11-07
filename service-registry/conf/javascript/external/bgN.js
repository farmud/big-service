/**
 * Created by Wang on 2018/7/16.
 */
(function(){
    var myContext = Java.type("cn.edu.hit.ices.servicemanager.util.ScriptContext").getInstance();
    var bgn = function(arr,params){
        return arr[0]-arr[1]>params[0];
    };
    myContext.registService('bgNService','1.0.0',bgn);
    myContext.registBinding('bgNService','bgN');
})();
