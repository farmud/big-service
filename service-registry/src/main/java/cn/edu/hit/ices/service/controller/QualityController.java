package cn.edu.hit.ices.service.controller;

import cn.edu.hit.ices.service.dao.QualityIndexRepository;
import cn.edu.hit.ices.service.dao.ServiceIndexRepository;
import cn.edu.hit.ices.service.entity.QualityIndex;
import cn.edu.hit.ices.service.entity.ServiceIndex;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Example;
import org.springframework.data.domain.ExampleMatcher;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.web.bind.annotation.*;

import javax.transaction.Transactional;
import java.util.List;
import java.util.Optional;

import static cn.edu.hit.ices.utils.DBUtils.*;

@RestController
public class QualityController {
    @Autowired
    private QualityIndexRepository qualityIndexRepository;
    @Autowired
    private ServiceIndexRepository serviceIndexRepository;

    @CrossOrigin
    @RequestMapping(value="/qualityIndex/{id}",method= RequestMethod.GET)
    public QualityIndex getQualityIndexById(@PathVariable("id")long id){
        return getById(id,qualityIndexRepository);
    }

    @CrossOrigin @RequestMapping(value="/qualityIndex/list",method= RequestMethod.GET)
    public List<QualityIndex> listQualityIndex(){
//        QualityIndex index = new QualityIndex();
        return qualityIndexRepository.findAll();
    }

    @CrossOrigin @RequestMapping(value="/qualityIndex/query",method= RequestMethod.GET)
    public Page<QualityIndex> queryQualityIndex(@RequestParam("name")String name,
                                                @RequestParam(value = "page",defaultValue = "0") int page,
                                                @RequestParam(value = "limit",defaultValue = "10")int limit){
        QualityIndex index = new QualityIndex();
        index.setName(name);
        Example<QualityIndex> indexExample = Example.of(index,
                ExampleMatcher.matching().withStringMatcher(ExampleMatcher.StringMatcher.CONTAINING));
        return query(qualityIndexRepository,indexExample,page,limit);
    }

    @Transactional
    @CrossOrigin @RequestMapping(value="/qualityIndex/create",method= RequestMethod.POST)
    public QualityIndex addQualityIndex(@RequestBody QualityIndex context){
        return create(context,qualityIndexRepository);
    }

    @Transactional
    @CrossOrigin @RequestMapping(value="/qualityIndex/update/{id}",method= RequestMethod.POST)
    public QualityIndex updateQualityIndex(@PathVariable("id")long id,@RequestBody QualityIndex context){
        if (id==0){
            return null;
        }
        Optional<QualityIndex> resource = qualityIndexRepository.findById(id);
        if (resource.isPresent()){
            context.setIndexId(id);
            return qualityIndexRepository.saveAndFlush(context);
        }
        return null;
    }

    @Transactional
    @CrossOrigin @RequestMapping(value="/qualityIndex/{id}",method= RequestMethod.DELETE)
    public boolean deleteQualityIndex(@PathVariable("id")long id){
        qualityIndexRepository.deleteById(id);
        return !qualityIndexRepository.existsById(id);
    }

    //-------------------------------------------------------------------------------------

    @CrossOrigin @RequestMapping(value="/serviceIndex/{service_id}/{index_id}",method= RequestMethod.GET)
    public ServiceIndex getServiceIndexById(@PathVariable("service_id")long service_id, @PathVariable("index_id")long index_id){
        ServiceIndex.ServiceIndexId id = new ServiceIndex.ServiceIndexId();
        id.setIndexId(index_id);
        id.setServiceId(service_id);
        return getById(id,serviceIndexRepository);
    }

    @CrossOrigin @RequestMapping(value="/serviceIndex/byService/{service_id}",method= RequestMethod.GET)
    public Page<ServiceIndex> listByService(@PathVariable("service_id")long service_id,
                                            @RequestParam(value = "page",defaultValue = "0") int page,
                                            @RequestParam(value = "limit",defaultValue = "10")int limit){
       return serviceIndexRepository.queryByService(service_id, PageRequest.of(page,limit));
    }

    @CrossOrigin @RequestMapping(value="/serviceIndex/byIndex/{index_id}",method= RequestMethod.GET)
    public Page<ServiceIndex> listByIndex(@PathVariable("index_id")long index_id,
                                            @RequestParam(value = "page",defaultValue = "0") int page,
                                            @RequestParam(value = "limit",defaultValue = "10")int limit){
        return serviceIndexRepository.queryByIndex(index_id, PageRequest.of(page,limit));
    }

    @CrossOrigin @RequestMapping(value="/serviceIndex/create",method= RequestMethod.POST)
    public ServiceIndex addServiceIndex(@RequestBody ServiceIndex context){
        return create(context,serviceIndexRepository);
    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value="/serviceIndex/update/{service_id}/{index_id}",method= RequestMethod.POST)
    public ServiceIndex updateServiceIndex(@PathVariable("service_id")long service_id,
                                           @PathVariable("index_id")long index_id,
                                           @RequestBody ServiceIndex context){
        if (service_id==0 || index_id==0){
            return null;
        }

        ServiceIndex.ServiceIndexId id = new ServiceIndex.ServiceIndexId();
        id.setServiceId(service_id);
        id.setIndexId(index_id);
        Optional<ServiceIndex> resource = serviceIndexRepository.findById(id);
        if (resource.isPresent()){
            ServiceIndex serviceIndex = resource.get();
            serviceIndex.setValue(context.getValue());
            return serviceIndexRepository.saveAndFlush(serviceIndex);
        }
        return null;
    }

    @Transactional
    @CrossOrigin
    @RequestMapping(value="/serviceIndex/{service_id}/{index_id}",method= RequestMethod.DELETE)
    public boolean deleteServiceIndex(@PathVariable("service_id")long service_id, @PathVariable("index_id")long index_id){
        ServiceIndex.ServiceIndexId id = new ServiceIndex.ServiceIndexId();
        id.setServiceId(service_id);
        id.setIndexId(index_id);
        Optional<ServiceIndex> resource = serviceIndexRepository.findById(id);
        if (resource.isPresent()){
            serviceIndexRepository.delete(resource.get());
        }
        return !serviceIndexRepository.existsById(id);
    }

    public void setQualityIndexRepository(QualityIndexRepository qualityIndexRepository) {
        this.qualityIndexRepository = qualityIndexRepository;
    }

    public void setServiceIndexRepository(ServiceIndexRepository serviceIndexRepository) {
        this.serviceIndexRepository = serviceIndexRepository;
    }
}
