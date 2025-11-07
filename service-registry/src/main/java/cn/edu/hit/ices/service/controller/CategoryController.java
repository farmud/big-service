package cn.edu.hit.ices.service.controller;

import cn.edu.hit.ices.service.controller.vo.ServiceCategoryResponse;
import cn.edu.hit.ices.service.entity.ServiceCategory;
import cn.edu.hit.ices.service.entity.ServiceProvider;
import cn.edu.hit.ices.service.dao.ServiceCategoryRepository;
import cn.edu.hit.ices.service.dao.ServiceProviderRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Example;
import org.springframework.data.domain.ExampleMatcher;
import org.springframework.data.domain.Page;
import org.springframework.web.bind.annotation.*;

import javax.transaction.Transactional;
import java.util.List;
import java.util.stream.Collectors;

import static cn.edu.hit.ices.utils.DBUtils.*;

@RestController
public class CategoryController {
    @Autowired
    private ServiceCategoryRepository serviceCategoryRepository;

    @CrossOrigin
    @RequestMapping(value="/serviceCategory/{id}",method= RequestMethod.GET)
    public ServiceCategory getServiceCategoryById(@PathVariable("id")long id){
        return getById(id,serviceCategoryRepository);
    }

//    @CrossOrigin @RequestMapping(value="/serviceCategory/list",method= RequestMethod.GET)
//    public List<ServiceCategory> listServiceCategory(){
//        return list(serviceCategoryRepository,ServiceCategory::new);
//    }
    @CrossOrigin @RequestMapping(value="/serviceCategory/list",method= RequestMethod.GET)
    public List<ServiceCategoryResponse> listService(){
        List<ServiceCategory> serviceCategoryListList=serviceCategoryRepository.findAll();
        return serviceCategoryListList.stream().map(ServiceCategoryResponse::new).collect(Collectors.toList());
    }
    @CrossOrigin @RequestMapping(value="/serviceCategory/roots",method= RequestMethod.GET)
    public List<ServiceCategory> listCategoryRoot(){
        ServiceCategory category = new ServiceCategory();
        category.setRemoved(false);
        Example<ServiceCategory> example = Example.of(category,ExampleMatcher.matching()
                .withIncludeNullValues()
                .withIgnorePaths("catelogyId","children","catelogyName","description"));
        return serviceCategoryRepository.findAll(example);
    }

    @Transactional
    @CrossOrigin @RequestMapping(value="/serviceCategory/create",method= RequestMethod.POST)
    public ServiceCategory addServiceCategory(@RequestBody ServiceCategory context){
        return create(context,serviceCategoryRepository);
    }

    @Transactional
    @CrossOrigin @RequestMapping(value="/serviceCategory/update/{id}",method= RequestMethod.POST)
    public ServiceCategory updateServiceCategory(@PathVariable("id")long id,@RequestBody ServiceCategory context){
        return update(id,context,serviceCategoryRepository);
    }

    @Transactional
    @CrossOrigin @RequestMapping(value="/serviceCategory/{id}",method= RequestMethod.DELETE)
    public boolean deleteServiceCategory(@PathVariable("id")long id){
        return delete(id,serviceCategoryRepository);
    }

    @CrossOrigin @RequestMapping(value="/serviceCategory/listRoots",method= RequestMethod.GET)
    public List<ServiceCategory> listRoots(){
        ServiceCategory category = new ServiceCategory();
        category.setRemoved(false);
        return serviceCategoryRepository.findAll(Example.of(category)).stream()
                .filter(c->c.getParent()==null)
                .collect(Collectors.toList());
    }

    @Autowired
    private ServiceProviderRepository serviceProviderRepository;

    @CrossOrigin @RequestMapping(value="/serviceProvider/{id}",method= RequestMethod.GET)
    public ServiceProvider getServiceProviderById(@PathVariable("id")long id){
        return getById(id,serviceProviderRepository);
    }

    @CrossOrigin @RequestMapping(value="/serviceProvider/list",method= RequestMethod.GET)
    public List<ServiceProvider> listServiceProvider(){
        return list(serviceProviderRepository,ServiceProvider::new);
    }

    @CrossOrigin @RequestMapping(value="/serviceProvider/query",method= RequestMethod.GET)
    public Page<ServiceProvider> queryServiceProvider(@RequestParam(value = "name",defaultValue = "") String name,
                                                      @RequestParam(value = "location",defaultValue = "") String location,
                                                      @RequestParam(value = "page",defaultValue = "0") int page,
                                                      @RequestParam(value = "limit",defaultValue = "10")int limit){
        ServiceProvider provider = new ServiceProvider();
        provider.setName(name);
        provider.setLocation(location);
        Example<ServiceProvider> example = Example.of(provider,
                ExampleMatcher.matching().withStringMatcher(
                        ExampleMatcher.StringMatcher.CONTAINING));
        return query(serviceProviderRepository,example,page,limit);
    }


    @CrossOrigin @RequestMapping(value="/serviceProvider/create",method= RequestMethod.POST)
    public ServiceProvider addServiceProvider(@RequestBody ServiceProvider context){
        return create(context,serviceProviderRepository);
    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value="/serviceProvider/update/{id}",method= RequestMethod.POST)
    public ServiceProvider updateServiceProvider(@PathVariable("id")long id,@RequestBody ServiceProvider context){
        return update(id,context,serviceProviderRepository);
    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value="/serviceProvider/{id}",method= RequestMethod.DELETE)
    public boolean deleteServiceProvider(@PathVariable("id")long id){
        return delete(id,serviceProviderRepository);
    }


    public void setServiceCategoryRepository(ServiceCategoryRepository serviceCategoryRepository) {
        this.serviceCategoryRepository = serviceCategoryRepository;
    }

    public void setServiceProviderRepository(ServiceProviderRepository serviceProviderRepository) {
        this.serviceProviderRepository = serviceProviderRepository;
    }
}
