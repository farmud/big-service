package cn.edu.hit.ices.service.controller;

import cn.edu.hit.ices.deploy.dao.ServiceDeploymentRepository;
import cn.edu.hit.ices.deploy.entity.ServiceDeployment;
import cn.edu.hit.ices.deploy.entity.ServiceDeploymentType;
import cn.edu.hit.ices.service.controller.vo.ServiceCreateVO;
import cn.edu.hit.ices.service.controller.vo.ServiceResponse;
import cn.edu.hit.ices.service.controller.vo.ServiceWithInput;
import cn.edu.hit.ices.service.dao.*;
import cn.edu.hit.ices.service.entity.*;
import com.fasterxml.jackson.databind.ObjectMapper;
import net.sf.json.JSONArray;
import net.sf.json.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.cache.annotation.CacheEvict;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.data.domain.Example;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;

import javax.servlet.http.HttpServletRequest;
import javax.transaction.Transactional;
import java.io.IOException;
import java.sql.Timestamp;
import java.util.*;
import java.util.stream.Collectors;

import static cn.edu.hit.ices.utils.DBUtils.*;

@RestController
public class ServiceController {
    @Autowired
    private ServiceRepository serviceRepository;
    @Autowired
    private ServiceDeploymentRepository deploymentRepository;
    @Autowired
    private ServiceRoleRepository roleRepository;
    @Autowired
    private ServiceIORepository ioRepository;
    @Autowired
    ServiceCategoryMappingRepository serviceCategoryMappingRepository;
    @Autowired
    ServiceFeatureRepository featureRepository;
    @Autowired
    private ServiceIndexRepository serviceIndexRepository;
    @Autowired
    ServiceCategoryRepository serviceCategoryRepository;


    @CrossOrigin
    @RequestMapping(value = "/service/{id}", method = RequestMethod.GET)
    public Service getServiceById(@PathVariable("id") long id) {
        Service ret = getById(id, serviceRepository);
        for (ServiceApi curAPi : ret.getApis()) {
            if (curAPi.getApiType().equals(ServiceApiType.AFTER)) {
                ret.getApis().remove(curAPi);
                break;
            }
        }
        return ret;
    }

    //    @CrossOrigin @RequestMapping(value="/service/list",method= RequestMethod.GET)
//    public List<Service> listService(){
//        List<Service> serviceList=serviceRepository.findAll();
//        return serviceList;
////        return list(serviceRepository,Service::new);
//    }
    @CrossOrigin
    @RequestMapping(value = "/service/list", method = RequestMethod.GET)
    public List<ServiceResponse> listService() {
        List<Service> serviceList = serviceRepository.findAll();
        return serviceList.stream().map(ServiceResponse::new).collect(Collectors.toList());
        //        return list(serviceRepository,Service::new);
    }

    @CrossOrigin
    @RequestMapping(value = "/service/listWithInput", method = RequestMethod.GET)
    public List<ServiceWithInput> listService2() {
        Service service = new Service();
        service.setRemoved(false);
        List<Service> services = serviceRepository.findAll(Example.of(service));
        return services.stream().map(ServiceWithInput::new).collect(Collectors.toList());
    }

    @CrossOrigin
    @RequestMapping(value = "/service/query", method = RequestMethod.GET)
    public Page<Service> queryService(@RequestParam(value = "name", defaultValue = "") String name,
                                      @RequestParam(value = "description", defaultValue = "") String description,
                                      @RequestParam(value = "category", defaultValue = "") String category,
                                      @RequestParam(value = "provider", defaultValue = "") String provider,
                                      @RequestParam(value = "page", defaultValue = "0") int page,
                                      @RequestParam(value = "limit", defaultValue = "10") int limit) {
        if (page < 0) {
            page = 0;
        }
        if (limit <= 0) {
            limit = 10;
        }

        if (category == null || category.equals("")) {
            return serviceRepository.queryWithConditions2(name, description, provider, PageRequest.of(page, limit));
        }
        String[] categories = category.split(",");
        return serviceRepository.queryWithConditions(name, description, provider, categories, categories.length, PageRequest.of(page, limit));
    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value = "/service/create", method = RequestMethod.POST)
    public Service addService(@RequestBody ServiceCreateVO context) {
        Service service = new Service();
        service.setCreateTimestamp(new Timestamp(System.currentTimeMillis()));

        ServiceDeployment deployment = context.getDeployment();

        //进行部署
        if (deployment.getDeploymentType() == ServiceDeploymentType.GIT_S2I) {
//            String gitUrl = deployment.getGitUrl();
//            OpenshiftDeployment.deployService("linan",context.getServiceName(),gitUrl,deployment.getGitBranch(),
//                    deployment.getS2iImage(), "openshift", deployment.getS2iVersion(),
//                    Arrays.asList(8080));
//            Map<String,String> port = OpenshiftDeployment.exposeService("linan",context.getServiceName(),Arrays.asList(8080));
//            service.setServicePath("192.168.42.159:"+port.get("8080"));
        } else if (deployment.getDeploymentType() == ServiceDeploymentType.DOCKER) {
            //TODO　Call the docker deploy process
        }

        service.setServiceName(context.getServiceName());
        service.setServiceType(context.getServiceType());
        service.setTextDescription(context.getTextDescription());
        service.setVersion(context.getVersion());
        service.setRegion(context.getRegion());
        service.setWorkTime(context.getWorkTime());

        ServiceProvider provider = new ServiceProvider();
        provider.setProviderId(context.getProvider());
        service.setProvider(provider);

        service.setFeatures(context.getFeatures().stream().map(id -> {
            ServiceFeature feature = new ServiceFeature();
            feature.setFeatureId(id);
            return feature;
        }).collect(Collectors.toSet()));

//        Set<ServiceCategoryMapping> categoryMappings = Collections.emptySet();
//        if (context.getCategories() !=null && context.getCategories().size()>0){
//            categoryMappings = context.getCategories().entrySet().stream().map(entry->{
//                ServiceCategory category = new ServiceCategory();
//                category.setCatelogyId(entry.getKey());
//                ServiceCategoryMapping mapping = new ServiceCategoryMapping();
//                mapping.setCategory(category);
//                mapping.setFullLink(entry.getValue());
//                return mapping;
//            }).collect(Collectors.toSet());
//        }
//        service.setCategoryMappings(categoryMappings);

        service = serviceRepository.save(service);
//        service = serviceRepository.findById(service.getId()).get();
//        for (ServiceCategoryMapping mapping : categoryMappings) {
//            mapping.setService(context);
//            mapping.getId().setServiceId(context.getId());
//            serviceCategoryMappingRepository.save(mapping);
//        }

//        context.getCategoryMappings().addAll(categoryMappings);
//        serviceRepository.save(context);

//        Set<ServiceCategoryMapping> categoryMappings = Collections.emptySet();
        if (context.getCategories() != null && context.getCategories().size() > 0) {
            for (Long catelogyId : context.getCategories().keySet()) {
                boolean isFullLink = context.getCategories().get(catelogyId);
                ServiceCategoryMapping mapping = new ServiceCategoryMapping();
                mapping.setFullLink(isFullLink);
                ServiceCategoryMapping.ServiceCategoryMappingId mappingId = new ServiceCategoryMapping.ServiceCategoryMappingId();
                mappingId.setServiceId(service.getId());
                mappingId.setCategoryId(catelogyId);
                mapping.setId(mappingId);
                ServiceCategory category = serviceCategoryRepository.findById(catelogyId).get();
                mapping.setCategory(category);
                mapping.setService(service);

                serviceCategoryMappingRepository.save(mapping);
            }
        }

        deployment.setServiceId(service.getServiceId());
        deployment.setService(service);
        deploymentRepository.save(deployment);

//        Service finalContext = service;
//        List<ServiceRole> roles = Collections.emptyList();
//        List<ServiceRole> pRoles = roles = roles.stream().map(role->{
//            role.setService(finalContext);
//            role.getId().setServiceId(finalContext.getId());
//            return roleRepository.save(role);
//        }).collect(Collectors.toList());

        for (Long qualityIndexId : context.getQualityIndexes()) {
            QualityIndex qualityIndex = new QualityIndex();
            qualityIndex.setIndexId(qualityIndexId);

            ServiceIndex serviceIndex = new ServiceIndex();
            serviceIndex.setService(service);
            serviceIndex.setQualityIndex(qualityIndex);

            ServiceIndex.ServiceIndexId id = new ServiceIndex.ServiceIndexId();
            id.setServiceId(service.getId());
            id.setIndexId(qualityIndexId);
            serviceIndex.setId(id);

            serviceIndex.setValue(0.0);
            serviceIndexRepository.save(serviceIndex);
        }

        String apiDefine = context.getApiDefine();
        if (apiDefine != null && !apiDefine.isEmpty()) {
            JSONArray apis = JSONArray.fromObject(apiDefine);
            for (int i = 0; i < apis.size(); i++) {
                JSONObject apiJson = apis.getJSONObject(i);
                ServiceApi api = new ServiceApi();
                api.setService(service);
                api.setApiType(ServiceApiType.valueOf(apiJson.getString("api_type")));
                api.setDescription(apiJson.getString("description"));
                api.setTemplateContext(apiJson.toString());

                JSONObject hasOutput = apiJson.optJSONObject("has_output");
                if (hasOutput != null) {
                    ServiceOutput output = new ServiceOutput();
                    output.setXsdType(hasOutput.get("schema").toString());
                    output.setComment(hasOutput.getString("comment"));
                    api.setHasOutput(ioRepository.save(output));
                }

                api = serviceApiRepository.save(api);
//            if (api.getRoles()!=null){
//                api.setRoles(api.getRoles().stream().map(role->
//                     pRoles.stream().filter(p->p.getId().getName().equalsIgnoreCase(role.getId().getName())).findFirst().orElse(null)
//                ).collect(Collectors.toSet()));
//            }
                JSONArray inputs = apiJson.optJSONArray("has_input");
                if (inputs != null && inputs.size() > 0) {
                    for (int j = 0; j < inputs.size(); j++) {
                        JSONObject inputJson = inputs.getJSONObject(j);
                        ServiceInput input = new ServiceInput();
                        input.setParameterName(inputJson.getString("parameter_name"));
                        input.setXsdType(inputJson.get("schema").toString());
                        input.setComment(inputJson.getString("comment"));
                        input.setRank(j);
                        input.setServiceApi(api);
                        ioRepository.save(input);
                    }
                }
            }
        }
        return serviceRepository.findById(service.getId()).orElse(null);
    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value = "/service/update/{id}", method = RequestMethod.POST)
    public Service updateService(@PathVariable("id") long id, @RequestBody Service context) {
        context.setCreateTimestamp(new Timestamp(System.currentTimeMillis()));
        return update(id, context, serviceRepository);
    }

    @CrossOrigin
    @RequestMapping(value = "/serviceFeature/create", method = RequestMethod.POST)
    @CacheEvict(cacheNames = "feature")
    public ServiceFeature addFeature(@RequestBody ServiceFeature context) {
//        Set<ServiceCategoryMapping> categoryMappings = Collections.emptySet();
//        if (context.getCategoryMappings()!=null && context.getCategoryMappings().size()>0){
//            categoryMappings = context.getCategoryMappings();
//            context.setCategoryMappings(null);
//        }
//        context = featureRepository.save(context);
//        context = featureRepository.findById(context.getFeatureId()).get();
//        context.getCategoryMappings().addAll(categoryMappings);
        return featureRepository.save(context);
    }

    @CrossOrigin
    @RequestMapping(value = "/serviceFeature/list", method = RequestMethod.GET)
    @Cacheable(cacheNames = "feature")
    public List<ServiceFeature> listFeature() {
        return featureRepository.findAll();
    }

    @CrossOrigin
    @RequestMapping(value = "/serviceFeature/query", method = RequestMethod.GET)
    public Page<ServiceFeature> queryFeature(@RequestParam(value = "name", defaultValue = "") String name,
                                             @RequestParam(value = "description", defaultValue = "") String description,
                                             @RequestParam(value = "page", defaultValue = "0") int page,
                                             @RequestParam(value = "limit", defaultValue = "10") int limit) {
        if (page < 0) {
            page = 0;
        }
        if (limit <= 0) {
            limit = 10;
        }
        return featureRepository.queryWithConditions(name, description, PageRequest.of(page, limit));
    }


    @Transactional
    @CrossOrigin
    @RequestMapping(value = "/service/{id}", method = RequestMethod.DELETE)
    public boolean deleteService(@PathVariable("id") long id) {
        return delete(id, serviceRepository);
    }

    @Autowired
    private ServiceApiRepository serviceApiRepository;

    @Deprecated
    @CrossOrigin
    @RequestMapping(value = "/serviceApi/attach", method = RequestMethod.POST)
    public ServiceApi attachServiceApi(@RequestBody ServiceApi context) {
        //TODO 添加接口
//        String defined = context.getHasOutput();
//        if (defined!=null){
//            try {
//                JSONObject map = JSONObject.fromObject(defined);
//                String apiType = map.optString("api_type","API");
//                context.setApiTypeId(apiType.contains("API")?1L:2L);
//                ServiceInvokeTemplate template = new ServiceInvokeTemplate();
//                template.setTemplateContext(map.optString("binding_template",""));
//                template = serviceInvokeTemplateRepository.save(template);
//
//                JSONArray inputs = map.optJSONArray("has_input");
//                if(inputs!=null && inputs.size()>0){
//                    for (int i = 0; i < inputs.size(); i++) {
//                        JSONObject inputObj = inputs.optJSONObject(i);
//                        if(inputObj!=null){
//                            ServiceApiInput input = new ServiceApiInput();
//                            input.setApiId(context.getServiceId());
//                            input.setParameterName(inputObj.optString("name","param"+i));
//                            input.setHasInput(inputObj.optString("type","xsd:string"));
//                            serviceApiInputRepository.save(input);
//                        }
//                    }
//                }
//
//                context.setTemplateId(template.getId());
//                context.setHasOutput(map.optString("has_output",""));
//                context.setApiId(context.getServiceId());
//                return serviceApiRepository.saveAndFlush(context);
//            } catch (Exception e) {
//                e.printStackTrace();
//            }
//        }
        return null;
    }

    @CrossOrigin
    @RequestMapping(value = "/serviceApi/{id}", method = RequestMethod.GET)
    public ServiceApi getServiceApiById(@PathVariable("id") long id) {
        return getById(id, serviceApiRepository);
    }

    @CrossOrigin
    @RequestMapping(value = "/serviceApi/list", method = RequestMethod.GET)
    public List<ServiceApi> listServiceApi() {
        return list(serviceApiRepository, ServiceApi::new);
    }

    @CrossOrigin
    @RequestMapping(value = "/serviceApi/create", method = RequestMethod.POST)
    public ServiceApi addServiceApi(@RequestBody ServiceApi context) {
        return create(context, serviceApiRepository);
    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value = "/serviceApi/update/{id}", method = RequestMethod.POST)
    public ServiceApi updateServiceApi(@PathVariable("id") long id, @RequestBody ServiceApi context) {
        return update(id, context, serviceApiRepository);
    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value = "/serviceApi/{id}", method = RequestMethod.DELETE)
    public boolean deleteServiceApi(@PathVariable("id") long id) {
        return delete(id, serviceApiRepository);
    }

    Map<String, Map<Integer, Object>> stateMap = new HashMap<>();
    int sessionIndex = 0;

    @Transactional
    @CrossOrigin
    @RequestMapping(value = "/serviceApi/test/{id}", method = RequestMethod.GET)
    public int testServiceApi(@PathVariable("id") long id, HttpServletRequest request) throws IOException {
        ServiceApi api = serviceApiRepository.findById(id).get();
        Service service = api.getService();
//        Long templateId = api.getTemplateId();
//        ServiceInvokeTemplate template = serviceInvokeTemplateRepository.findById(templateId).get();
//        String tmp = template.getTemplateContext();
        String tmp = api.getTemplateContext();
        ObjectMapper mapper = new ObjectMapper();
        Map<String, Object> templateMap = mapper.readValue(tmp, Map.class);
        String url = templateMap.get("url").toString();
        Map<String, String[]> map = request.getParameterMap();
//        System.out.println(map.size());
//        System.out.println(url);
        for (String key : map.keySet()) {
            url = url.replace("${" + key + "}", map.get(key)[0]);
//            System.out.println(key);
//            System.out.println(url);
        }

        url = url.replaceAll("\\$\\{service_name\\}", service.getServicePath());
        int mysession = sessionIndex++;
        url = url.replaceAll("\\$\\{sessionId\\}", "" + mysession);
//        if (api.getApiId()!=1){
//            url = url.replace("${callback}","http://${service_name}/serviceApi/test/finish/"+mysession);
//        }
//        if (api.getId()==1){
//            url = url.replace("${service_name}","127.0.0.1:8082");
//        }else {
//            url = url.replace("${service_name}","127.0.0.1:8081/rest");
//        }
        System.out.println(url);

        Object result = restTemplate.getForObject(url, Integer.class).toString();
        Map<Integer, Object> dataMap = new HashMap<>();
        dataMap.put(Math.toIntExact(api.getId()), result);
        dataMap.put(-1, 0);
        stateMap.put("" + mysession, dataMap);
        return mysession;
    }

    @CrossOrigin
    @RequestMapping(value = "/serviceApi/test/state/{sessionId}", method = RequestMethod.GET)
    public Map<Integer, Object> getTestState(@PathVariable("sessionId") String sessionId) {
        return stateMap.get(sessionId);
    }

    @CrossOrigin
    @RequestMapping(value = "/serviceApi/test/finish/{sessionId}", method = RequestMethod.POST)
    public int finishTest(@PathVariable("sessionId") String sessionId, @RequestBody TestResult testResult) {
        Map<Integer, Object> valueMap = this.stateMap.get(sessionId);
        Optional<Integer> keyOptional = valueMap.keySet().stream().filter(x -> x >= 0).findFirst();
        if (keyOptional.isPresent()) {
            valueMap.put(keyOptional.get(), testResult.result);
            valueMap.put(-1, 1);
        }
        return 1;
    }

    public static class TestResult {
        private Object result;

        public Object getResult() {
            return result;
        }

        public void setResult(Object result) {
            this.result = result;
        }
    }

    @Autowired
    RestTemplate restTemplate;


    public void setServiceRepository(ServiceRepository serviceRepository) {
        this.serviceRepository = serviceRepository;
    }

    public void setServiceApiRepository(ServiceApiRepository serviceApiRepository) {
        this.serviceApiRepository = serviceApiRepository;
    }

    public void setDeploymentRepository(ServiceDeploymentRepository deploymentRepository) {
        this.deploymentRepository = deploymentRepository;
    }

    public void setRoleRepository(ServiceRoleRepository roleRepository) {
        this.roleRepository = roleRepository;
    }

    public void setIoRepository(ServiceIORepository ioRepository) {
        this.ioRepository = ioRepository;
    }

    public void setRestTemplate(RestTemplate restTemplate) {
        this.restTemplate = restTemplate;
    }
}
