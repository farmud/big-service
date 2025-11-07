package cn.edu.hit.ices.utils;

import jdk.nashorn.api.scripting.JSObject;

import javax.script.Invocable;
import javax.script.ScriptEngine;
import javax.script.ScriptEngineManager;
import javax.script.ScriptException;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

//import net.sf.json.JSONObject;

/**
 * Created by Wang on 2018/7/16.
 *
 */
public class ScriptContext {
    public static final String LASTEST = "lastest";
    private static ScriptContext ourInstance = null;

    ScriptEngineManager scriptEngineManager = new ScriptEngineManager();
    ScriptEngine nashorn = scriptEngineManager.getEngineByName("nashorn");
    Invocable invocable = (Invocable)nashorn;

    public static ScriptContext getInstance() {
        if (ourInstance == null) {
            synchronized (ScriptContext.class){
                if (ourInstance == null) {
                    ourInstance = new ScriptContext();
                }
            }
            ourInstance.init();
        }
        return ourInstance;
    }

    private ScriptContext() {
    }

    private void init(){
//        String[] files = new String[]{"/conf/javascript/bgN.js", "/conf/javascript/CompareService.js", "/conf/javascript/isTrue.js",
//                "/conf/javascript/jsExpression.js", "/conf/javascript/neighbor.js"};
//        for (String file:files) {
//            loadJsUnit(file);
//        }
        loadJsUnit("/javascript/core.js");
        loadJsUnit("/javascript/external.js");
//        try {
//            String configStr = Neo4jConfigurationUtil.loadConfigure("configure.json");
//            JSONObject json = JSONObject.fromObject(configStr);
//            String JS_EXTENDS = json.optString("JS_EXTENDS","C:/JS_EXTENDS/");
//
//            Files.walkFileTree(Paths.get(JS_EXTENDS), new FileVisitor<Path>() {
////            Files.walkFileTree(Paths.get(ScriptContext.class.getResource("/javascript").toURI()), new FileVisitor<Path>() {
//                @Override
//                public FileVisitResult preVisitDirectory(Path dir, BasicFileAttributes attrs) throws IOException {return FileVisitResult.CONTINUE;}
//                @Override
//                public FileVisitResult visitFile(Path file, BasicFileAttributes attrs) throws IOException {
//                    if(file.toFile().getName().endsWith(".js")){
//                        System.out.println("Find js "+ file.toString());
//                        try {
//                            nashorn.eval(Files.newBufferedReader(file));
//                        } catch (ScriptException e) {
//                            e.printStackTrace();
//                        }
//                    }
//                    return FileVisitResult.CONTINUE;
//                }
//                @Override
//                public FileVisitResult visitFileFailed(Path file, IOException exc) throws IOException {return FileVisitResult.CONTINUE;}
//                @Override
//                public FileVisitResult postVisitDirectory(Path dir, IOException exc) throws IOException {return FileVisitResult.CONTINUE;}
//            });
//
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
    }

    public void loadJsUnit(String file) {
        try {
            InputStream inputStream = FileUtil.openFileStream(file);
            nashorn.eval(new BufferedReader(new InputStreamReader(inputStream)));
        } catch (ScriptException | IOException e) {
            e.printStackTrace();
        }
    }


    public void registService(String name, String version, JSObject serviceObject){
        Map<String, JSObject> versionMap;
        if (serviceMap.containsKey(name)){
            versionMap = serviceMap.get(name);
        }else {
            versionMap = new HashMap<>();
        }
        versionMap.put(version,serviceObject);
        Optional<String> maxVersion = versionMap.keySet().stream().reduce((s, s2) -> {
            if(s.equals(LASTEST)) return s2;
            if(s2.equals(LASTEST)) return s;
            return s.compareTo(s2)>0?s:s2;
        });
        if (maxVersion.orElse(version).equals(version)){
            versionMap.put(LASTEST,serviceObject);
        }

        serviceMap.put(name,versionMap);
    }

    public void registBinding(String name, String callName){
        bindings.put(callName,name);
    }
    
    public JSObject getService(String name, String version){
        Map<String, JSObject> versionMap = serviceMap.get(name);
        if (versionMap == null) {
            return null;
        }
        if(versionMap.containsKey(version)){
            return versionMap.get(version);
        }
        return versionMap.get(LASTEST);
    }

    public JSObject getService(String name){
        return getService(name,LASTEST);
    }

    public JSObject getServiceByBinding(String callName){
        if(bindings.containsKey(callName)){
            return getService(bindings.get(callName));
        }
        return null;
    }

    public boolean containsBinding(String callName){
       return bindings.containsKey(callName);
    }

    private Map<String, String> bindings = new HashMap<>();
    private Map<String, Map<String, JSObject>> serviceMap = new HashMap<>();

    public static void main(String... args) {
//        Object fn = null;
//        try {
//            fn = nashorn.eval("(function(arr,params){return arr[0]-arr[1]>params[0];})");
//            nashorn.put("bgN",fn);

//            Object result = invocable.invokeFunction("bgN", new int[]{25,5},new int[]{10});
//            System.out.println(result);
//        } catch (URISyntaxException e) {
//            e.printStackTrace();
//        } catch (IOException e) {
//            e.printStackTrace();
//        }
        ScriptContext myContext = ScriptContext.getInstance();
        JSObject bgN = myContext.getServiceByBinding("bgN");
        if (bgN == null) {
            System.out.println("Cannot find bgN");
        }else {
            System.out.println(bgN.call(null,new int[]{25,5},new int[]{10}));
        }

//        JSObject executor = myContext.getService("combineExpression");
//        System.out.println(executor.call(null,new int[]{1,2,3,4,5},));
    }

    public Object getConstValue(String name){
        // TODO 获取常量值
        throw new RuntimeException("常量值模块未实现！");
    }
}
