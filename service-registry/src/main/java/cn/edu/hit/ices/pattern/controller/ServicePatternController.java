package cn.edu.hit.ices.pattern.controller;

import cn.edu.hit.ices.pattern.util.RandomProcessUtil;
import net.sf.json.JSONArray;
import net.sf.json.JSONObject;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RestController;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.*;
import java.util.stream.Collectors;

@RestController
public class ServicePatternController {
    JSONArray serviceRelations;
    JSONArray sspRelations;
    JSONArray sspData;
    JSONArray serviceData;

    public ServicePatternController(){
        init();
    }

    private void init() {
        serviceData = new JSONArray();
        JSONObject call120 = makeService("call120", new String[]{"急救"}, new String[]{"出租车","医疗保健"},
                "120急救", "ICES",regions[0],periods[0],100.0,3000);
        JSONObject cure = makeService("cure", new String[]{"治疗"}, new String[]{"医疗保健"},
                "治疗", "ICES",regions[0],periods[1],500.0,4000);
        JSONObject inform_family = makeService("inform_family", new String[]{"信息通讯"},
                new String[]{"看护","医疗保健"}, "通知家属", "ICES",regions[0],periods[2],
                10.0,800);

        serviceData.add(call120);
        serviceData.add(cure);
        serviceData.add(inform_family);

        serviceRelations = JSONArray.fromObject("[{\n" +
                "        from: 'call120',\n" +
                "        to: 'cure',\n" +
                "        type:'调用关系'\n" +
                "      },{\n" +
                "        from: 'cure',\n" +
                "        to: 'inform_family',\n" +
                "        type:'共用关系'\n" +
                "      },\n" +
                "        {\n" +
                "          from: 'call120',\n" +
                "          to: 'inform_family',\n" +
                "          type:'共用关系'\n" +
                "        }\n" +
                "      ]");
        sspRelations = JSONArray.fromObject("[\n" +
                "        {\n" +
                "          from: 'SSP2',\n" +
                "          to: 'SSP1',\n" +
                "          type: '整体局部关系'\n" +
                "        },\n" +
                "        {\n" +
                "          from: 'SSP3',\n" +
                "          to: 'SSP1',\n" +
                "          type: '整体局部关系'\n" +
                "        },\n" +
                "        {\n" +
                "          from: 'SSP2',\n" +
                "          to: 'SSP3',\n" +
                "          type: '功能互补关系'\n" +
                "        }\n" +
                "      ]");
        sspData = JSONArray.fromObject("[\n" +
                "        {\n" +
                "          description: 'SSP1',\n" +
                "          domain: 'call120,cure,inform_family',\n" +
                "          provider: 'ICES'\n" +
                "        },\n" +
                "        {\n" +
                "          description: 'SSP2',\n" +
                "          domain: 'call120,cure',\n" +
                "          provider: 'ICES'\n" +
                "        },\n" +
                "        {\n" +
                "          description: 'SSP3',\n" +
                "          domain: 'cure,inform_family',\n" +
                "          provider: 'ICES'\n" +
                "        }\n" +
                "      ]");
    }

    @CrossOrigin
    @RequestMapping(value="/sp/reset",method= RequestMethod.GET)
    public JSONObject reset(){
        init();
        return new JSONObject();
    }

    @CrossOrigin
    @RequestMapping(value="/sp/services",method= RequestMethod.GET)
    public JSONArray getServiceData() {
        return serviceData;
    }

    @CrossOrigin
    @RequestMapping(value="/sp/sr",method= RequestMethod.GET)
    public JSONArray getServiceRelations() {
        return serviceRelations;
    }

    @CrossOrigin
    @RequestMapping(value="/sp/ssp",method= RequestMethod.GET)
    public JSONArray getSspData() {
        return sspData;
    }

    @CrossOrigin
    @RequestMapping(value="/sp/sspr",method= RequestMethod.GET)
    public JSONArray getSspRelations() {
        return sspRelations;
    }
    private static JSONObject makeService(String serviceName, String[] features, String[] categorys, String text,
                                          String provider, String region, String period,
                                          double avgMoney,long maxResponseTime) {
        JSONObject call120 = new JSONObject();
        call120.put("serviceName", serviceName);
        call120.put("features", Arrays.stream(features)
                .map(feature-> Collections.singletonMap("name", feature))
                .collect(Collectors.toList()));
        call120.put("categoryMappings", Arrays.stream(categorys).map(x->{
            JSONObject jobj = new JSONObject();
            jobj.put("fullLink",true);
            jobj.put("category",Collections.singletonMap("catelogyName",x));
            return jobj;
        }).collect(Collectors.toList()));
        call120.put("provider",Collections.singletonMap("name", provider));
        call120.put("textDescription", text);
        call120.put("region",region);
        call120.put("period",period);

        JSONObject indexObject1 = new JSONObject();
        indexObject1.put("name","平均花费");
        indexObject1.put("value",avgMoney);

        JSONObject indexObject2 = new JSONObject();
        indexObject2.put("name","最长响应时间");
        indexObject2.put("value",maxResponseTime);

        JSONArray indexArray = new JSONArray();
        indexArray.add(indexObject1);
        indexArray.add(indexObject2);

        call120.put("index",indexArray);
        return call120;
    }

    static int index = 0;
    static String[] fullFeatures = {"急救","治疗","通讯"};
    static String[] fullCategories = {"出租车","医疗保健","看护","治疗","信息通讯","日常娱乐","健康养老","租车"};
    static String[] providers = {"ICES","Alibaba","Google"};
    static String[] regions = {"哈尔滨","威海","深圳","北京"};
    static String[] periods = {"0 0 0 * * * for 24 hours","0 0 8 * * 1-5 for 8 hours","0 0 8 * * 1-6 for 4 hours"};

    private Random random = new Random();
    JSONObject makeRandomService(){
        return makeService("random_"+index++,
                (String[]) Arrays.stream(fullFeatures).filter(f -> random.nextBoolean()).collect(Collectors.toList()).toArray(new String[0]),
                (String[]) Arrays.stream(fullCategories).filter(f -> random.nextBoolean()).collect(Collectors.toList()).toArray(new String[0]),
                "随机生成的服务"
                , providers[random.nextInt(3)],
                regions[random.nextInt(4)],
                periods[random.nextInt(3)],
                random.nextInt(10000)/100.0,
                random.nextInt(10000)+200
        );
    }

    @CrossOrigin
    @RequestMapping(value="/sp/randomService",method= RequestMethod.GET)
    public JSONArray makeMoreService(){
        for (int i = 0; i < (30); i++) {
            JSONObject service = makeRandomService();
            this.serviceData.add(service);
        }
        return this.serviceData;
    }

    @CrossOrigin
    @RequestMapping(value="/sp/loadService",method= RequestMethod.GET)
    public JSONArray loadMoreService(){
        InputStream inputStream = ServicePatternController.class.getResourceAsStream("/random_service.json");
        BufferedReader reader = new BufferedReader(new InputStreamReader(inputStream));
        Optional<String> stringOptional = reader.lines().reduce((x,y)->x+y);
        stringOptional.ifPresent(s -> this.serviceData = JSONArray.fromObject(s));
//        this.serviceData = JSONArray.fromObject("[{\"serviceName\":\"call120\",\"features\":[{\"name\":\"急救\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"出租车\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}}],\"provider\":{\"name\":\"ICES\"},\"textDescription\":\"120急救\",\"region\":\"哈尔滨\",\"period\":\"0 0 0 * * * for 24 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":100},{\"name\":\"最长响应时间\",\"value\":3000}]},{\"serviceName\":\"cure\",\"features\":[{\"name\":\"治疗\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}}],\"provider\":{\"name\":\"ICES\"},\"textDescription\":\"治疗\",\"region\":\"哈尔滨\",\"period\":\"0 0 8 * * 1-5 for 8 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":500},{\"name\":\"最长响应时间\",\"value\":4000}]},{\"serviceName\":\"inform_family\",\"features\":[{\"name\":\"信息通讯\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"看护\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}}],\"provider\":{\"name\":\"ICES\"},\"textDescription\":\"通知家属\",\"region\":\"哈尔滨\",\"period\":\"0 0 8 * * 1-6 for 4 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":10},{\"name\":\"最长响应时间\",\"value\":800}]},{\"serviceName\":\"random_0\",\"features\":[{\"name\":\"治疗\"},{\"name\":\"通讯\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"出租车\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"健康养老\"}}],\"provider\":{\"name\":\"ICES\"},\"textDescription\":\"随机生成的服务\",\"region\":\"北京\",\"period\":\"0 0 8 * * 1-6 for 4 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":32.1},{\"name\":\"最长响应时间\",\"value\":7895}]},{\"serviceName\":\"random_1\",\"features\":[{\"name\":\"通讯\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"出租车\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"治疗\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"日常娱乐\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"健康养老\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"租车\"}}],\"provider\":{\"name\":\"Google\"},\"textDescription\":\"随机生成的服务\",\"region\":\"威海\",\"period\":\"0 0 0 * * * for 24 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":75.19},{\"name\":\"最长响应时间\",\"value\":8897}]},{\"serviceName\":\"random_2\",\"features\":[{\"name\":\"急救\"},{\"name\":\"治疗\"},{\"name\":\"通讯\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"租车\"}}],\"provider\":{\"name\":\"Google\"},\"textDescription\":\"随机生成的服务\",\"region\":\"威海\",\"period\":\"0 0 0 * * * for 24 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":59.34},{\"name\":\"最长响应时间\",\"value\":9069}]},{\"serviceName\":\"random_3\",\"features\":[{\"name\":\"治疗\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"出租车\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"看护\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"健康养老\"}}],\"provider\":{\"name\":\"Google\"},\"textDescription\":\"随机生成的服务\",\"region\":\"深圳\",\"period\":\"0 0 8 * * 1-6 for 4 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":57.75},{\"name\":\"最长响应时间\",\"value\":5735}]},{\"serviceName\":\"random_4\",\"features\":[{\"name\":\"急救\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"租车\"}}],\"provider\":{\"name\":\"ICES\"},\"textDescription\":\"随机生成的服务\",\"region\":\"威海\",\"period\":\"0 0 8 * * 1-5 for 8 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":3.48},{\"name\":\"最长响应时间\",\"value\":7904}]},{\"serviceName\":\"random_5\",\"features\":[{\"name\":\"通讯\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"治疗\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"租车\"}}],\"provider\":{\"name\":\"Alibaba\"},\"textDescription\":\"随机生成的服务\",\"region\":\"深圳\",\"period\":\"0 0 8 * * 1-5 for 8 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":93.09},{\"name\":\"最长响应时间\",\"value\":8821}]},{\"serviceName\":\"random_6\",\"features\":[{\"name\":\"通讯\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"出租车\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"治疗\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}}],\"provider\":{\"name\":\"ICES\"},\"textDescription\":\"随机生成的服务\",\"region\":\"北京\",\"period\":\"0 0 8 * * 1-5 for 8 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":92.1},{\"name\":\"最长响应时间\",\"value\":1173}]},{\"serviceName\":\"random_7\",\"features\":[{\"name\":\"急救\"},{\"name\":\"治疗\"},{\"name\":\"通讯\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"出租车\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"看护\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"日常娱乐\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"健康养老\"}}],\"provider\":{\"name\":\"Google\"},\"textDescription\":\"随机生成的服务\",\"region\":\"威海\",\"period\":\"0 0 8 * * 1-5 for 8 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":32.59},{\"name\":\"最长响应时间\",\"value\":1903}]},{\"serviceName\":\"random_8\",\"features\":[{\"name\":\"急救\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"看护\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"日常娱乐\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"租车\"}}],\"provider\":{\"name\":\"Google\"},\"textDescription\":\"随机生成的服务\",\"region\":\"深圳\",\"period\":\"0 0 8 * * 1-5 for 8 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":29.55},{\"name\":\"最长响应时间\",\"value\":5344}]},{\"serviceName\":\"random_9\",\"features\":[{\"name\":\"急救\"},{\"name\":\"治疗\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"出租车\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"看护\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"治疗\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"租车\"}}],\"provider\":{\"name\":\"Alibaba\"},\"textDescription\":\"随机生成的服务\",\"region\":\"威海\",\"period\":\"0 0 0 * * * for 24 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":33.91},{\"name\":\"最长响应时间\",\"value\":1464}]},{\"serviceName\":\"random_10\",\"features\":[{\"name\":\"急救\"},{\"name\":\"治疗\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"看护\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"治疗\"}}],\"provider\":{\"name\":\"Alibaba\"},\"textDescription\":\"随机生成的服务\",\"region\":\"北京\",\"period\":\"0 0 8 * * 1-6 for 4 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":13.31},{\"name\":\"最长响应时间\",\"value\":7285}]},{\"serviceName\":\"random_11\",\"features\":[{\"name\":\"治疗\"},{\"name\":\"通讯\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"健康养老\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"租车\"}}],\"provider\":{\"name\":\"Google\"},\"textDescription\":\"随机生成的服务\",\"region\":\"哈尔滨\",\"period\":\"0 0 0 * * * for 24 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":23.49},{\"name\":\"最长响应时间\",\"value\":6325}]},{\"serviceName\":\"random_12\",\"features\":[{\"name\":\"急救\"},{\"name\":\"通讯\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"治疗\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"健康养老\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"租车\"}}],\"provider\":{\"name\":\"Google\"},\"textDescription\":\"随机生成的服务\",\"region\":\"威海\",\"period\":\"0 0 8 * * 1-5 for 8 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":33.82},{\"name\":\"最长响应时间\",\"value\":3943}]},{\"serviceName\":\"random_13\",\"features\":[],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"出租车\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"看护\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"日常娱乐\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"健康养老\"}}],\"provider\":{\"name\":\"Google\"},\"textDescription\":\"随机生成的服务\",\"region\":\"威海\",\"period\":\"0 0 0 * * * for 24 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":61.19},{\"name\":\"最长响应时间\",\"value\":10089}]},{\"serviceName\":\"random_14\",\"features\":[{\"name\":\"急救\"},{\"name\":\"治疗\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"治疗\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"租车\"}}],\"provider\":{\"name\":\"Google\"},\"textDescription\":\"随机生成的服务\",\"region\":\"哈尔滨\",\"period\":\"0 0 0 * * * for 24 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":39.61},{\"name\":\"最长响应时间\",\"value\":6347}]},{\"serviceName\":\"random_15\",\"features\":[{\"name\":\"急救\"},{\"name\":\"治疗\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"出租车\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"租车\"}}],\"provider\":{\"name\":\"Google\"},\"textDescription\":\"随机生成的服务\",\"region\":\"威海\",\"period\":\"0 0 8 * * 1-6 for 4 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":33.47},{\"name\":\"最长响应时间\",\"value\":4106}]},{\"serviceName\":\"random_16\",\"features\":[],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"看护\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"治疗\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"健康养老\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"租车\"}}],\"provider\":{\"name\":\"Google\"},\"textDescription\":\"随机生成的服务\",\"region\":\"深圳\",\"period\":\"0 0 8 * * 1-6 for 4 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":31.83},{\"name\":\"最长响应时间\",\"value\":1764}]},{\"serviceName\":\"random_17\",\"features\":[{\"name\":\"急救\"},{\"name\":\"治疗\"},{\"name\":\"通讯\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"出租车\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"治疗\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"健康养老\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"租车\"}}],\"provider\":{\"name\":\"ICES\"},\"textDescription\":\"随机生成的服务\",\"region\":\"威海\",\"period\":\"0 0 8 * * 1-6 for 4 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":3.89},{\"name\":\"最长响应时间\",\"value\":5033}]},{\"serviceName\":\"random_18\",\"features\":[{\"name\":\"急救\"},{\"name\":\"治疗\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"看护\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"日常娱乐\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"健康养老\"}}],\"provider\":{\"name\":\"ICES\"},\"textDescription\":\"随机生成的服务\",\"region\":\"深圳\",\"period\":\"0 0 8 * * 1-6 for 4 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":15.96},{\"name\":\"最长响应时间\",\"value\":5591}]},{\"serviceName\":\"random_19\",\"features\":[{\"name\":\"治疗\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"看护\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"治疗\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"日常娱乐\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"健康养老\"}}],\"provider\":{\"name\":\"Google\"},\"textDescription\":\"随机生成的服务\",\"region\":\"威海\",\"period\":\"0 0 0 * * * for 24 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":28.63},{\"name\":\"最长响应时间\",\"value\":4813}]},{\"serviceName\":\"random_20\",\"features\":[{\"name\":\"急救\"},{\"name\":\"通讯\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"出租车\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"看护\"}}],\"provider\":{\"name\":\"Google\"},\"textDescription\":\"随机生成的服务\",\"region\":\"深圳\",\"period\":\"0 0 8 * * 1-6 for 4 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":45.17},{\"name\":\"最长响应时间\",\"value\":1400}]},{\"serviceName\":\"random_21\",\"features\":[{\"name\":\"治疗\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"日常娱乐\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"健康养老\"}}],\"provider\":{\"name\":\"Alibaba\"},\"textDescription\":\"随机生成的服务\",\"region\":\"威海\",\"period\":\"0 0 8 * * 1-5 for 8 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":29.51},{\"name\":\"最长响应时间\",\"value\":5240}]},{\"serviceName\":\"random_22\",\"features\":[{\"name\":\"通讯\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"出租车\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"治疗\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"健康养老\"}}],\"provider\":{\"name\":\"Google\"},\"textDescription\":\"随机生成的服务\",\"region\":\"哈尔滨\",\"period\":\"0 0 8 * * 1-6 for 4 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":76.13},{\"name\":\"最长响应时间\",\"value\":8955}]},{\"serviceName\":\"random_23\",\"features\":[{\"name\":\"急救\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"出租车\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"治疗\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"租车\"}}],\"provider\":{\"name\":\"ICES\"},\"textDescription\":\"随机生成的服务\",\"region\":\"威海\",\"period\":\"0 0 0 * * * for 24 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":40},{\"name\":\"最长响应时间\",\"value\":8591}]},{\"serviceName\":\"random_24\",\"features\":[{\"name\":\"急救\"},{\"name\":\"通讯\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"出租车\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}}],\"provider\":{\"name\":\"ICES\"},\"textDescription\":\"随机生成的服务\",\"region\":\"北京\",\"period\":\"0 0 0 * * * for 24 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":16.56},{\"name\":\"最长响应时间\",\"value\":7555}]},{\"serviceName\":\"random_25\",\"features\":[{\"name\":\"急救\"},{\"name\":\"治疗\"},{\"name\":\"通讯\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"出租车\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"日常娱乐\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"租车\"}}],\"provider\":{\"name\":\"Alibaba\"},\"textDescription\":\"随机生成的服务\",\"region\":\"哈尔滨\",\"period\":\"0 0 0 * * * for 24 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":64.14},{\"name\":\"最长响应时间\",\"value\":5429}]},{\"serviceName\":\"random_26\",\"features\":[{\"name\":\"急救\"},{\"name\":\"通讯\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"健康养老\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"租车\"}}],\"provider\":{\"name\":\"ICES\"},\"textDescription\":\"随机生成的服务\",\"region\":\"威海\",\"period\":\"0 0 8 * * 1-5 for 8 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":2.82},{\"name\":\"最长响应时间\",\"value\":1941}]},{\"serviceName\":\"random_27\",\"features\":[{\"name\":\"治疗\"},{\"name\":\"通讯\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"看护\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"日常娱乐\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"租车\"}}],\"provider\":{\"name\":\"Alibaba\"},\"textDescription\":\"随机生成的服务\",\"region\":\"北京\",\"period\":\"0 0 8 * * 1-6 for 4 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":63.9},{\"name\":\"最长响应时间\",\"value\":1423}]},{\"serviceName\":\"random_28\",\"features\":[],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"出租车\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"医疗保健\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"看护\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"治疗\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}}],\"provider\":{\"name\":\"Alibaba\"},\"textDescription\":\"随机生成的服务\",\"region\":\"威海\",\"period\":\"0 0 0 * * * for 24 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":24.56},{\"name\":\"最长响应时间\",\"value\":1764}]},{\"serviceName\":\"random_29\",\"features\":[{\"name\":\"急救\"}],\"categoryMappings\":[{\"fullLink\":true,\"category\":{\"catelogyName\":\"看护\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"信息通讯\"}},{\"fullLink\":true,\"category\":{\"catelogyName\":\"日常娱乐\"}}],\"provider\":{\"name\":\"Alibaba\"},\"textDescription\":\"随机生成的服务\",\"region\":\"北京\",\"period\":\"0 0 8 * * 1-5 for 8 hours\",\"index\":[{\"name\":\"平均花费\",\"value\":93.23},{\"name\":\"最长响应时间\",\"value\":4865}]}]\n");
        return this.serviceData;
    }

    private JSONArray logs = new JSONArray();

    @CrossOrigin
    @RequestMapping(value="/sp/logs",method= RequestMethod.GET)
    public JSONArray getLogs() {
        return logs;
    }

    @CrossOrigin
    @RequestMapping(value="/sp/randomLogs",method= RequestMethod.GET)
    public JSONArray makeRandomLogs(){
        for (int i = 0; i < (100); i++) {
            JSONObject log = makeRandomLog();
            logs.add(log);
        }
        return logs;
    }

    @CrossOrigin
    @RequestMapping(value="/sp/loadLogs",method= RequestMethod.GET)
    public JSONArray loadLogs(){
        InputStream inputStream = ServicePatternController.class.getResourceAsStream("/randomLog.json");
        BufferedReader reader = new BufferedReader(new InputStreamReader(inputStream));
        Optional<String> stringOptional = reader.lines().reduce((x,y)->x+y);
        stringOptional.ifPresent(s -> this.logs = JSONArray.fromObject(s));
        return logs;
    }

    class SSP{
        List<JSONObject> services;
        String provider;

        @Override
        public boolean equals(Object obj) {
            if (obj instanceof SSP){
                Set<String> s1 = services.stream().map(x->x.getString("serviceName")).collect(Collectors.toSet());
                Set<String> s2 = ((SSP) obj).services.stream().map(x->x.getString("serviceName")).collect(Collectors.toSet());
                return s1.equals(s2);
            }
            return false;
        }

        @Override
        public int hashCode() {
            return new HashSet<>(services).hashCode();
        }
    }

    HashMap<SSP,Integer> parts = new HashMap<>();
    List<JSONObject> sps = new ArrayList<>();

    long extractedIndex = 0;
    @CrossOrigin
    @RequestMapping(value="/sp/extractSSP",method= RequestMethod.GET)
    public JSONObject extractSP(){
        for (String provider : providers) {
            for (int i = 0; i < logs.size(); i++) {
                JSONObject log = logs.getJSONObject(i);
                List serviceList = (List) log.opt("list");
                List icesList = (List) serviceList.stream()
                        .filter(o-> ((JSONObject) o).getJSONObject("provider").getString("name").equals(provider))
                        .collect(Collectors.toList());
                if (icesList.size()>1){
                    //添加到候选的pattern中
                    SSP ssp = new SSP();
                    ssp.services = icesList;
                    ssp.provider = provider;
                    if (parts.containsKey(ssp)){
                        parts.put(ssp,parts.get(ssp)+1);
                    }else {
                        parts.put(ssp,1);
                    }
                }
            }
        }

        parts.entrySet().stream()
                .sorted(Comparator.comparing(e->-e.getValue()))
                .filter(e->e.getValue()>2)
                .forEachOrdered(e->{
            JSONObject sp = new JSONObject();
            sp.put("services",e.getKey().services);

                    JSONObject indexObject1 = new JSONObject();
                    indexObject1.put("name","平均花费");
                    indexObject1.put("value",e.getKey().services.stream().mapToDouble(s->
                            s.optJSONArray("index").optJSONObject(0).optDouble("value"))
                            .sum());

                    JSONObject indexObject2 = new JSONObject();
                    indexObject2.put("name","最长响应时间");
                    indexObject2.put("value",e.getKey().services.stream().mapToInt(s->
                            s.optJSONArray("index").optJSONObject(1).optInt("value"))
                            .max().orElse(0));

                    JSONArray indexArray = new JSONArray();
                    indexArray.add(indexObject1);
                    indexArray.add(indexObject2);

                    sp.put("index",indexArray);

                    sp.put("features",e.getKey().services.stream().flatMap(s->
                            s.getJSONArray("categoryMappings").stream().map(o->
                                    ((JSONObject) o).getJSONObject("category").getString("catelogyName")))
                            .collect(Collectors.toSet()));
            sp.put("provider",e.getKey().provider);
            sp.put("id","extracted_"+extractedIndex++);
            sp.put("freq",e.getValue());
            sps.add(sp);
        });
        return new JSONObject();
    }

    @CrossOrigin
    @RequestMapping(value="/sp/extractedSSP",method= RequestMethod.GET)
    public List<JSONObject> getSps() {
        return sps;
    }

    static int log_index =0 ;
    public JSONObject makeRandomLog(){
        int length = this.serviceData.size();
        int size = random.nextInt(3)+3;
        List<JSONObject> serviceList = random.ints(size,0,100000)
                .map(i->i % length)
                .mapToObj(this.serviceData::getJSONObject)
                .distinct()
                .collect(Collectors.toList());
//        List<JSONObject> ranks = new ArrayList<>();
//        int root = random.nextInt(size);
//        for (int i = 0; i < size; i++) {
//            if (i!=root){
//
//            }
//        }
        JSONObject log = new JSONObject();
        log.put("list",serviceList);
        log.put("flow", RandomProcessUtil.makeSequence(serviceList));
        log.put("name","random_"+log_index++);
        return log;
    }

    public static void main(String[] args) {
        ServicePatternController controller = new ServicePatternController();
        System.out.println(controller.loadMoreService());
        Map<String,JSONObject> serviceMap = new HashMap<>();
        for (int i = 0; i < controller.serviceData.size(); i++) {
            JSONObject service = controller.serviceData.getJSONObject(i);
            serviceMap.put(service.getString("serviceName"),service);
        }
//        System.out.println(controller.makeRandomLogs());
        System.out.println(controller.loadLogs());
        final String[] domains = {"出租车","医疗保健","看护"};
        for (String domain : domains) {
            Map<Set<String>,Integer> map = new HashMap<>();
            for (int i = 0; i < controller.logs.size(); i++) {
                JSONObject log = controller.logs.getJSONObject(i);
                JSONArray serviceList = log.getJSONArray("list");
                Set<String> set = new HashSet<>();
                for (int j = 0; j < serviceList.size(); j++) {
                    JSONObject s = serviceList.getJSONObject(j);
                    if (s.getJSONArray("categoryMappings").stream()
                            .anyMatch(m-> ((JSONObject) m)
                                    .getJSONObject("category")
                                    .getString("catelogyName").equals(domain))){
                        set.add(s.getString("serviceName"));
                    }
                }
                if (set.size()>1){
                    if (map.containsKey(set)){
                        map.put(set,map.get(set)+1);
                    }else {
                        map.put(set,1);
                    }
                }
            }

            System.out.println(domain);
            System.out.println(map.entrySet().stream().filter(e->e.getValue()>2)
                    .map(e->{
                        JSONObject jsonObject = new JSONObject();
                        jsonObject.put("services",e.getKey().stream().map(name->serviceMap.get(name)).collect(Collectors.toList()));
                        jsonObject.put("freq",e.getValue());
                        return jsonObject;
                    })
                    .collect(Collectors.toList()));
        }
    }
}
