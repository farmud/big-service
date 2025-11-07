package cn.edu.hit.ices.service;

import java.io.*;

public class CodeExporter {
    public static void main(String[] args) throws IOException {
        //文件读取路径
//        File dir = new File("D:\\work\\BigService\\service-registry\\service-manger\\src\\main\\java\\cn\\edu\\hit\\ices\\service");
        File dir = new File("D:\\work\\BigService\\service-registry\\service-manger\\src\\main\\java\\cn\\edu\\hit\\ices\\deploy");
        //文件输出路径
//        File target = new File("D:\\Yu-hsin Wang\\Desktop\\课题\\专著写作\\服务互联网服务注册与管理工具 V1.0\\service.txt");
        File target = new File("D:\\Yu-hsin Wang\\Desktop\\课题\\专著写作\\服务互联网服务注册与管理工具 V1.0\\deploy.txt");
        BufferedWriter bw = new BufferedWriter(new FileWriter(target));

        StringBuffer sb = new StringBuffer();
        loopRead(dir, sb);
        write(sb.toString(), bw);

    }

    // 遍历文件夹下所有文件
    private static void loopRead(File dir, StringBuffer sb){
        File[] files = dir.listFiles();
        if (files!=null)
            for(File file:files){
                if(file.isDirectory()){
                    loopRead(file, sb);
                }else {
                    if(file.length()!=0){
                        sb.append(readFileToString(file));
                    }
                }

            }

    }
    //读取文件里面的内容
    private static String readFileToString(File file){
        BufferedReader br = null;
        StringBuilder sb = new StringBuilder(("//start of file "+file.getName()+"\n"));
        try {
            br = new BufferedReader(new FileReader(file));
            String line = null;
            while((line = br.readLine())!=null){
                String s = line.trim();
                if (s.length()==0) {
                    continue;
                }
                if (s.startsWith("/") || s.startsWith("*")) {
                    continue;
                }
                sb.append(line).append("\n");
            }
            sb.append("//end of file "+file.getName()+"\n\n");
        } catch (Exception e) {
            e.printStackTrace();
        }finally{
            try {
                if(br!=null){
                    br.close();
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
        return sb.toString();

    }
    //将读取的路径以及相应的内容写入指定的文件
    private static void write(String str, Writer writer){
        try {
            writer.write(str);
        } catch (Exception e) {
            e.printStackTrace();
        }finally{

            try {
                if(writer!=null)
                    writer.close();
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }

    }
}
