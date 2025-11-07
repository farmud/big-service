package com.bigservice.activiti.Controller;

import com.bigservice.activiti.pojo.ACT_GE_BYTEARRAY;
import com.bigservice.activiti.pojo.ACT_RE_MODEL;
import com.bigservice.activiti.pojo.BPMNModel;
import com.bigservice.activiti.service.ModelService;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.activiti.bpmn.converter.BpmnXMLConverter;
import org.activiti.bpmn.model.BpmnModel;
import org.activiti.editor.language.json.converter.BpmnJsonConverter;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.xml.stream.XMLInputFactory;
import javax.xml.stream.XMLStreamReader;
import java.io.ByteArrayInputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.List;

@CrossOrigin(origins = "*", allowedHeaders = "*")
@RestController
@JsonIgnoreProperties({"hibernateLazyInitializer", "handler"})
public class ModelController {
    @Autowired
    private ModelService modelService;

    @GetMapping(value = "find_model_extra")
    public byte[] find_model_extra(@RequestParam String id){
        ACT_GE_BYTEARRAY extra = new ACT_GE_BYTEARRAY();
        try{
            ACT_RE_MODEL model = modelService.find_model_id(id);
            String extraid = model.getEditorSourceExtraValueId();
            extra = modelService.find_model_source(extraid);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return extra.getBytes();
    }

    @GetMapping(value = "find_model_source")
    public String find_model_source(@RequestParam String id){
        String source_str;
        byte[] bpmnBytes;
        String bpmn = null;

        try{
            ACT_RE_MODEL model = modelService.find_model_id(id);
            String sourceid = model.getEditorSourceValueId();
            ACT_GE_BYTEARRAY source = modelService.find_model_source(sourceid);
            source_str = new String(source.getBytes(), StandardCharsets.UTF_8);
            JsonNode editorNode = new ObjectMapper().readTree(source_str);
            System.out.println(editorNode);
            BpmnJsonConverter jsonConverter = new BpmnJsonConverter();
            BpmnModel bpmn_model = jsonConverter.convertToBpmnModel(editorNode);

            bpmnBytes = new BpmnXMLConverter().convertToXML(bpmn_model);
            bpmn = new String(bpmnBytes, StandardCharsets.UTF_8);
        } catch (Exception e) {
            e.printStackTrace();
        }

        return bpmn;
    }

    @GetMapping(value = "add_new_model")
    public String add_new_model(@RequestParam String id, @RequestParam String name){
        try{
            modelService.add_bytearray(id);
            modelService.add_model(id, name);
        } catch (Exception e) {
            e.printStackTrace();
        }

        return "success";
    }

    @GetMapping(value = "del_model")
    public String del_model(@RequestParam String id){
        try{
            modelService.del_model(id);
            modelService.del_bytearray(id + "1");
            modelService.del_bytearray(id + "2");
        } catch (Exception e){
            e.printStackTrace();
        }

        return "success";
    }

    @RequestMapping(value = "/update_model",method = RequestMethod.POST)
    public int update_model(@RequestBody ACT_RE_MODEL model){
        return modelService.update_model(model);
    }

    @RequestMapping(value = "/add_new_process",method = RequestMethod.POST)
    public String add_new_process(@RequestBody BPMNModel model){
        try{
            String id = model.getId();
            String name = model.getName();
            String bpmn = model.getBpmn();
            InputStream is = new ByteArrayInputStream(bpmn.getBytes());
            XMLInputFactory factory = XMLInputFactory.newFactory();
            XMLStreamReader reader = factory.createXMLStreamReader(is);

            BpmnXMLConverter xmlConverter = new BpmnXMLConverter();
            BpmnModel bpmn_model = xmlConverter.convertToBpmnModel(reader);

            BpmnJsonConverter jsonConverter = new BpmnJsonConverter();
            JsonNode jsonNode = jsonConverter.convertToJson(bpmn_model);
            String str = jsonNode.toString();
            System.out.println(str);
            modelService.add_bytearray(id, str);
            modelService.add_model(id, name);
        } catch (Exception e){
            e.printStackTrace();
        }

        return "success";
    }

    @GetMapping(value = "add_new_process_by_model_id")
    public String add_new_process_by_model_id(@RequestParam String id, @RequestParam String name, @RequestParam String model_id){
        try{
            ACT_RE_MODEL model = modelService.find_model_id(model_id);
            String sourceid = model.getEditorSourceValueId();
            ACT_GE_BYTEARRAY source = modelService.find_model_source(sourceid);
            String source_str = new String(source.getBytes(), StandardCharsets.UTF_8);
            modelService.add_bytearray(id, source_str);
            modelService.add_model(id, name);
        } catch (Exception e){
            e.printStackTrace();
        }

        return "success";
    }

    @GetMapping(value = "find_models_id")
    public List<ACT_RE_MODEL> find_models_id(@RequestParam String id) {
        return modelService.find_models_id(id);
    }
}
