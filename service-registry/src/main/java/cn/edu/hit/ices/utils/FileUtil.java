package cn.edu.hit.ices.utils;

import java.io.*;
import java.net.URL;

public class FileUtil {
    public static String loadConfigure(String classpath) {
        String str = "[]";
        try {
            InputStream inputStream = openFileStream(classpath);
            BufferedReader reader = new BufferedReader(new InputStreamReader(inputStream,"utf-8"));
            str = reader.lines().reduce((s, s2) -> s+s2).orElse("[]");
        } catch (IOException e) {
            e.printStackTrace();
        }
        System.out.println(str);
        return str;
    }

    public static InputStream openFileStream(String classpath) throws IOException {
        InputStream inputStream;
        File configFile0 = new File("conf/"+classpath);
        File configFile = new File(""+classpath);
        System.out.println(configFile0.getAbsolutePath());
//        System.out.println(configFile0.exists());
//        System.out.println(configFile0.canRead());
        System.out.println(configFile.getAbsolutePath());
        if(configFile0.exists() && configFile0.canRead()){
            inputStream = new FileInputStream(configFile0);
        }else if(configFile.exists() && configFile.canRead()){
            inputStream = new FileInputStream(configFile);
        }else {
            URL resourceUrl = FileUtil.class.getClassLoader().getResource("/"+classpath);
            if(resourceUrl==null)
                throw new FileNotFoundException("Cannot find configuration file:"+classpath);
            inputStream = resourceUrl.openStream();
        }
        return inputStream;
    }

    public static void main(String[] args) {
        loadConfigure("configure.json");
    }

}
