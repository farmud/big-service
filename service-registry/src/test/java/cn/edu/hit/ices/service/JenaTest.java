package cn.edu.hit.ices.service;

import org.apache.jena.datatypes.xsd.XSDDatatype;
import org.apache.jena.ontology.*;
import org.apache.jena.rdf.model.*;
import org.apache.jena.vocabulary.XSD;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardOpenOption;

public class JenaTest {
    public static void main(String[] args) throws IOException {
        //Domain -- props:(name,description) relationships: hasParent hasChild hasDescendant

        System.out.println(XSDDatatype.XSDstring.getURI());
//        makeDomainData();
        System.exit(0);

//        System.out.println(ins2.getPropertyValue(hasParent));
//        System.out.println(ins2.getPropertyValue(hasChild));
//        System.out.println(ins1.getPropertyValue(hasChild));
//        System.out.println(ins1.getPropertyValue(hasDescendant));

        System.out.println();
        System.out.println("The descendants of Transport");




//        Statement statement = ontModel.getProperty(ins1,hasDescendant);
//        RDFList rdfList = statement.getList();
//        rdfList.asJavaList().forEach(System.out::println);

    }

    private static void makeDomainSchema() throws IOException{
        String baseUrl = "http://www.hit.edu.cn/ices/ontologies/0.1/Domain";
        String NS = baseUrl+"#";
        String schemaPath = "D:\\Yu-hsin Wang\\Desktop\\接口定义\\DomainSchema.xml";

        OntModelSpec ontModelSpec = new OntModelSpec(OntModelSpec.OWL_MEM_RULE_INF);
        OntModel ontModel = ModelFactory.createOntologyModel(ontModelSpec);

        OntClass domain = ontModel.createClass(NS+"Domain");
        domain.addComment(ontModel.createLiteral("领域实体"));

        OntProperty domainName = ontModel.createDatatypeProperty(NS+"hasName");
        domainName.addDomain(domain);
        domainName.addRange(XSD.xstring);
        ontModel.createCardinalityRestriction(NS+"Domain",domainName,1);

        OntProperty domainDesc = ontModel.createDatatypeProperty(NS+"hasDescription");
        domainDesc.addDomain(domain);
        domainDesc.addRange(XSD.xstring);
        ontModel.createCardinalityRestriction(NS+"Domain",domainDesc,1);

        OntProperty hasDescendant = ontModel.createTransitiveProperty(NS+"hasDescendant");
        hasDescendant.setDomain(domain);
        hasDescendant.setRange(domain);

        OntProperty hasChild = ontModel.createObjectProperty(NS+"hasChild");
        hasChild.addDomain(domain);
        hasChild.addRange(domain);
        hasChild.addSuperProperty(hasDescendant);

        OntProperty hasParent = ontModel.createObjectProperty(NS+"hasParent",true);
        hasParent.setInverseOf(hasChild);

//        Restriction hasParentRestriction =
        ontModel.createMaxCardinalityRestriction(NS+"Domain",hasParent,1);
        ontModel.write(Files.newBufferedWriter(
                Paths.get(schemaPath),
                StandardOpenOption.WRITE,
                StandardOpenOption.CREATE,
                StandardOpenOption.TRUNCATE_EXISTING));
        ontModel.close();
    }

    private static void makeDomainData() throws IOException{
        String baseUrl = "http://www.hit.edu.cn/ices/ontologies/0.1/Domain";
        String NS = baseUrl+"#";
        String schemaPath = "D:\\Yu-hsin Wang\\Desktop\\接口定义\\DomainSchema.xml";
        String dataPath = "D:\\Yu-hsin Wang\\Desktop\\接口定义\\DomainData.xml";

        OntModel ontModel = ModelFactory.createOntologyModel();
        ontModel.read(Files.newBufferedReader(Paths.get(schemaPath)),baseUrl,"RDF/XML");

        OntClass domain = ontModel.getOntClass(NS+"Domain");
        OntProperty domainName = ontModel.getDatatypeProperty(NS+"hasName");
        OntProperty domainDesc = ontModel.getDatatypeProperty(NS+"hasDescription");
        OntProperty hasParent = ontModel.getObjectProperty(NS+"hasParent");
        OntProperty hasChild = ontModel.getObjectProperty(NS+"hasChild");

        Model rdfModel = ModelFactory.createDefaultModel();
        rdfModel.setNsPrefix("domain",NS);
        Resource ins1 = rdfModel.createResource(NS+"Transport",domain);
        ins1.addProperty(domainName,"交通运输");
        ins1.addProperty(domainDesc,"交通运输领域");

        Resource ins2 = rdfModel.createResource(NS+"LocalTransport",domain);
        ins2.addProperty(domainName,"市内交通");
        ins2.addProperty(domainDesc,"城市内部的运输领域");

        Resource ins3 = rdfModel.createResource(NS+"Taxi",domain);
        ins3.addProperty(domainName,"出租车");
        ins3.addProperty(domainDesc,"出租车领域");

        Resource ins4 = rdfModel.createResource(NS+"RemoteTransport",domain);
        ins4.addProperty(domainName,"远程交通");
        ins4.addProperty(domainDesc,"远程出行与交通领域");

        Resource ins5 = rdfModel.createResource(NS+"Flight",domain);
        ins5.addProperty(domainName,"航班");
        ins5.addProperty(domainDesc,"客机服务领域");

        ins2.addProperty(hasParent,ins1);
        ins3.addProperty(hasParent,ins2);
        ins4.addProperty(hasParent,ins1);
        ins4.addProperty(hasChild,ins5);

        rdfModel.write(Files.newBufferedWriter(
                Paths.get(dataPath),
                StandardOpenOption.WRITE,
                StandardOpenOption.CREATE,
                StandardOpenOption.TRUNCATE_EXISTING),"RDF/XML");
    }

    public static class Domain{
        private String name;
        private String description;

//        public boolean persist(Model rdfModel){
//            rdfModel.createResource()
//        }

        public String getName() {
            return name;
        }

        public void setName(String name) {
            this.name = name;
        }

        public String getDescription() {
            return description;
        }

        public void setDescription(String description) {
            this.description = description;
        }
    }
}
