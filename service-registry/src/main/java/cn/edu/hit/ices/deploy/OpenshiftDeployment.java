package cn.edu.hit.ices.deploy;

import com.openshift.internal.restclient.ResourceFactory;
import com.openshift.internal.restclient.model.*;
import com.openshift.internal.restclient.model.properties.ResourcePropertyKeys;
import com.openshift.restclient.ClientBuilder;
import com.openshift.restclient.IClient;
import com.openshift.restclient.NotFoundException;
import com.openshift.restclient.ResourceKind;
import com.openshift.restclient.capability.CapabilityVisitor;
import com.openshift.restclient.images.DockerImageURI;
import com.openshift.restclient.model.*;
import com.openshift.restclient.model.build.IBuildConfigBuilder;
import com.openshift.restclient.model.deploy.DeploymentTriggerType;
import org.jboss.dmr.ModelNode;

import java.util.*;
import java.util.List;
import java.util.stream.Collectors;

public class OpenshiftDeployment {
    public static IClient client;

    static {
        client = new ClientBuilder("https://10.147.18.105:8443")
                .withUserName("admin")
                .withPassword("admin")
                .build();

        client.getAuthorizationContext().setToken("asfdsfd8a70a3qrfafdsadsf786324");
    }

    public static void main(String[] args) {
//        deployService("linan","api-demo1","https://github.com/WhereIs2tong/api-demo1", "master", "s2i-java", "openshift", "latest",Arrays.asList(8082));
//        deployService("linan","ui-demo1","http://192.168.1.104:12345/big-service-platform/ui-demo1.git", "master", "s2i-java", "openshift", "latest",Arrays.asList(8080));
//        deployService("linan","service-manager","http://192.168.1.104:12345/big-service-platform/service-registry.git", "master", "s2i-java", "openshift", "latest",Arrays.asList(8080));
//        deployService("linan","service-manager","http://192.168.1.104:12345/big-service-platform/service-registry.git", "master", "wildfly", "openshift", "latest",Arrays.asList(8080));
//        System.out.println(exposeService("linan", "require", Arrays.asList(8080)));
//        System.out.println(exposeService("linan", "service-manager", Arrays.asList(8080)));
//        System.out.println(exposeService("linan", "flowable-explorer", Arrays.asList(8080)));
//        System.out.println(exposeService("linan", "ui-demo1", Arrays.asList(8080)));
//        System.out.println(exposeMysql("linan", "mysql-flowable"));


//        deployService("linan","springboot-link-admin","http://192.168.1.104:12345/big-service-platform/springboot-link-admin.git","master", "s2i-java", "openshift", "latest",Arrays.asList(8888));
//        System.out.println(exposeService("linan", "springboot-link-admin", Arrays.asList(8888)));

        deployService("linan","demo-group","http://192.168.1.104:12345/big-service-platform/demo-group.git","master", "s2i-java", "openshift", "latest",Arrays.asList(8080));
        System.out.println(exposeService("linan", "demo-group", Arrays.asList(8080)));
        System.out.println("finish");
        System.exit(0);




//        IClient client = new ClientBuilder("https://10.144.2.105:8443")
//                .withUserName("admin")
//                .withPassword("admin")
//                .build();

//        client.getAuthorizationContext().setToken("asfdsfd8a70a3qrfafdsadsf786324");

        List<IResource> projects = client.list("project");
        System.out.println("project:"+ projects);

//        List<IResource> service = client.list("service");
//        System.out.println("service:"+ service);

        List<IResource> services = client.list(ResourceKind.SERVICE,"linan");
        System.out.println(services);

        List<IResource> deployment = client.list("build", "linan");
        System.out.println("build:"+ deployment);

        System.exit(0);

//        IResource request = client.getResourceFactory().stub(ResourceKind.PROJECT_REQUEST, "linan");
//        IProject project =  (IProject)client.create(request);
        Optional<IProject> project = projects.stream().filter(res->res.getName().equals("linan")).findFirst().map(res->(IProject)res);

        if (project.isPresent()){
            System.out.println(project.get().toJson());
//        IBuildConfig buildConfig = createBuildConfig(client, project, envVars,
//                "mybuildconfig", "https://github.com/openshift/rails-example", "master",
//                "ruby:latest", "openshift", "latest");
//            IDeploymentConfig deploymentConfig = stubDeploymentConfig(client,project.get(),"rest-demo","yuhsinwang/rest-demo");
//            System.out.println(deploymentConfig);
//            deploymentConfig = client.create(deploymentConfig);

//            Service service = (Service)new ResourceFactory(client).create("v1", ResourceKind.SERVICE);
//            service.setSelector("deploymentconfig","rest-demo3");
//            service.setSelector("foo","bar");
//            service.setName("rest-demo3");
//            service.setNamespace("linan");
//            service.addLabel("app","api-demo3");
//            service.addPort(8082,8082,"api-demo-port");
//
//            System.out.println(service.toPrettyString());
//            client.create(service,"linan");

            ImageStream imageStream = new ResourceFactory(client).create("v1",ResourceKind.IMAGE_STREAM);
            imageStream.setName("api-demo1");
            imageStream.setNamespace("linan");
            imageStream.addLabel("app","api-demo1");
//            imageStream.setDockerImageRepository("172.30.1.1:5000/linan/api-demo1");
            System.out.println(imageStream);
            imageStream = client.create(imageStream,"linan");
            System.out.println(imageStream);

            List<IEnvironmentVariable> envVars = new ArrayList<>();
            IBuildConfig buildConfig = createBuildConfig(client, project.get().getName(), envVars,
                    "api-demo1", "https://github.com/WhereIs2tong/api-demo1", "master",
                    "s2i-java", "openshift", "latest");
            System.out.println(buildConfig);

            IBuildConfig afterBuild = client.create(buildConfig,"linan");
            System.out.println(afterBuild);
//
//            deployment = client.list("build", "linan");
//            System.out.println("build:"+ deployment);
        }
    }


    public static Map<String,String> exposeService(String project, String service,List<Integer> ports){
        Service serviceInstance = new ResourceFactory(client).create("v1", ResourceKind.SERVICE);
        serviceInstance.setSelector("deploymentconfig",service);
        serviceInstance.setName(service+"-ingress");
        serviceInstance.setNamespace(project);
        serviceInstance.addLabel("app",service);
        serviceInstance.setType("LoadBalancer");
        for (int port : ports){
            serviceInstance.addPort(port,port);
        }
        serviceInstance = client.create(serviceInstance,project);
        return serviceInstance.getPorts()
                .stream()
                .collect(Collectors.<IServicePort,String,String>toMap(x->""+x.getPort(), IServicePort::getNodePort));
    }

    public static String exposeMysql(String project, String service){
        Service serviceInstance = new ResourceFactory(client).create("v1", ResourceKind.SERVICE);
        serviceInstance.setSelector("name",service);
        serviceInstance.setName(service+"-ingress");
        serviceInstance.setNamespace(project);
        serviceInstance.addLabel("app",service);
        serviceInstance.setType("LoadBalancer");

        serviceInstance.addPort(3306,3306);
        serviceInstance = client.create(serviceInstance,project);
        return serviceInstance.getPorts().stream().map(IServicePort::getNodePort).findFirst().orElse("");
        //mysql-flowable
    }

    public static void deployService(String project, String service, String gitUrl,final String gitBranch,
                                     final String builderImageStream, final String templateNamespace, final String version,
                                     List<Integer> ports){
        ImageStream imageStream = new ResourceFactory(client).create("v1",ResourceKind.IMAGE_STREAM);
        imageStream.setName(service);
        imageStream.setNamespace(project);
        imageStream.addLabel("app",service);
        client.create(imageStream,project);

        List<IEnvironmentVariable> envVars = new ArrayList<>();
        IBuildConfig buildConfig = createBuildConfig(client, project, envVars,
                service, gitUrl, gitBranch,
                builderImageStream, templateNamespace, version);
        client.create(buildConfig,project);

        IDeploymentConfig deploymentConfig = stubDeploymentConfig(client,project,service,"172.30.1.1:5000/linan/"+service);
        client.create(deploymentConfig,project);

        Service serviceInstance = new ResourceFactory(client).create("v1", ResourceKind.SERVICE);
        serviceInstance.setSelector("deploymentconfig",service);
        serviceInstance.setName(service);
        serviceInstance.setNamespace(project);
        serviceInstance.addLabel("app",service);
        if (ports!=null && ports.size()>0){
            for (int i = 0; i < ports.size(); i++) {
                serviceInstance.addPort(ports.get(i),ports.get(i),service+"-port-"+i);
            }
        }

        client.create(serviceInstance,project);
    }

    public static IProject generateProject(IClient client,String namespace) {
        IResource request = client.getResourceFactory().stub(ResourceKind.PROJECT_REQUEST, namespace);
        return (IProject) client.create(request);
    }

    /**
     * Stub a pod definition to the openshift/hello-openshift
     * image for purposes of testing.
     * @param client
     * @param project
     * @return a pod definition that needs to be further created using the client
     */
    public static IPod stubPod(IClient client, IProject project) {
        //cluster shouldnt allow us to create pods directly
        ModelNode builder = new ModelNodeBuilder()
                .set(ResourcePropertyKeys.KIND, ResourceKind.POD)
                .set(ResourcePropertyKeys.METADATA_NAME, "hello-openshift")
                .set(ResourcePropertyKeys.METADATA_NAMESPACE, project.getName())
                .add("spec.containers", new ModelNodeBuilder()
                        .set(ResourcePropertyKeys.NAME, "hello-openshift")
                        .set("image", "openshift/hello-openshift")
                        .add("ports", new ModelNodeBuilder()
                                .set("containerPort", 8080)
                                .set("protocol", "TCP")
                        )
                )
                .build();
        return new Pod(builder, client, new HashMap<>());
    }

    public static IDeploymentConfig stubDeploymentConfig(IClient client, String project,String appName,String dockerImage) {
        IDeploymentConfig dc = (DeploymentConfig)new ResourceFactory(client).create("v1", ResourceKind.DEPLOYMENT_CONFIG);
        ((DeploymentConfig)dc).setName(appName);
        ((DeploymentConfig)dc).setNamespace(project);

        dc.setReplicas(1);
        dc.setReplicaSelector("deploymentconfig",appName);

        dc.addContainer(dc.getName(), new DockerImageURI(dockerImage), new HashSet<>(), Collections.emptyMap(), Collections.emptyList());
        dc.addTrigger(DeploymentTriggerType.CONFIG_CHANGE);
        return dc;
    }

    private static IBuildConfig createBuildConfig(IClient client, String project, List<IEnvironmentVariable> envVars,
                                                  final String configName, final String gitUrl, final String gitBranch,
                                                  final String imageStream, final String templateNamespace, final String version) {
        return client.accept(new CapabilityVisitor<IBuildConfigBuilder, IBuildConfig>() {
            @Override
            public IBuildConfig visit(IBuildConfigBuilder builder) {
                return builder
                        .named(configName)
                        .inNamespace(project)
                        .fromGitSource()
                        .fromGitUrl(gitUrl)
                        .usingGitReference(gitBranch)
                        .end()
                        .usingSourceStrategy()
                        .fromImageStreamTag(imageStream)
                        .inNamespace(templateNamespace)
                        .withEnvVars(envVars)
                        .end()
                        .buildOnSourceChange(true)
                        .buildOnConfigChange(true)
                        .buildOnImageChange(true)
                        .toImageStreamTag(configName+":"+ version)
                        .build();
            }
        }, null);
    }

    /**
     * Wait for the resource to exist for cases where the test is faster
     * then the server in reconciling its existence;
     * @param client
     * @param kind
     * @param namespace
     * @param name
     * @param maxWaitMillis
     * @return  The resource or null if the maxWaitMillis was exceeded or the resource doesnt exist
     */
    public static IResource waitForResource(IClient client, String kind, String namespace, String name, long maxWaitMillis) {
        return waitForResource(client, kind, namespace, name, maxWaitMillis, new ReadyConditional() {
            @Override
            public boolean isReady(IResource resource) {
                return resource != null;
            }

        });
    }
    /**
     * Wait for the resource to exist for cases where the test is faster
     * then the server in reconciling its existence;
     *
     * @param client
     * @param kind
     * @param namespace
     * @param name
     * @param maxWaitMillis
     * @param conditional
     * @return
     */
    public static IResource waitForResource(IClient client, String kind, String namespace, String name, long maxWaitMillis, ReadyConditional conditional) {
        IResource resource = null;
        final long timeout = System.currentTimeMillis() + maxWaitMillis;
        do {
            try {
                resource = client.get(kind, name, namespace);
                if(resource != null && conditional != null) {
                    if(conditional.isReady(resource)) {
                        return resource;
                    }
                    resource = null;
                }
            }catch(NotFoundException e) {
                try {
                    Thread.sleep(1000);
                } catch (InterruptedException e1) {
                    throw new RuntimeException(e1);
                }
            }
        }while(resource == null && System.currentTimeMillis() <= timeout);
        return resource;
    }

    /**
     * Interface that can evaluate a resource to determine if its ready
     * @author jeff.cantrill
     *
     */
    public static interface ReadyConditional {

        /**
         *
         * @param resource
         * @return true if the resource is 'ready'
         */
        boolean isReady(IResource resource);
    }
}
