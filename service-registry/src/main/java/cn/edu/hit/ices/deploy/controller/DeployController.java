package cn.edu.hit.ices.deploy.controller;

import cn.edu.hit.ices.deploy.OpenshiftDeployment;
import com.openshift.restclient.model.IResource;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@RestController
public class DeployController {
    public String getBuildStage(String serviceName){
        List<IResource> deployment = OpenshiftDeployment.client.list("build", "linan");
        Optional<IResource> dp = deployment.stream().filter(d->d.getName().contains(serviceName)).findFirst();
        if (dp.isPresent()){
            return dp.get().toString();
        }else {
            return "{}";
        }
    }

    @CrossOrigin
    @RequestMapping(value="/serviceStatus/{stage}/{name}",method= RequestMethod.GET)
    public String getStage(@PathVariable("stage")String stage,@PathVariable("name") String serviceName){
        List<IResource> deployment = OpenshiftDeployment.client.list(stage, "linan");
        List<IResource> dp = deployment.stream().filter(d->d.getName().contains(serviceName)).collect(Collectors.toList());
        if (dp.size()>0){
            return "["+dp.stream().map(Object::toString).collect(Collectors.joining(","))+"]";
        }else {
            return "[]";
        }
    }


}
