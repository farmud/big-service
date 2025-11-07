package cn.edu.hit.ices.service.entity;

import com.fasterxml.jackson.annotation.JsonIdentityInfo;
import com.fasterxml.jackson.annotation.ObjectIdGenerators;

import javax.persistence.*;
import java.io.Serializable;

@Entity
@Table(name = "quality_index")
@JsonIdentityInfo(generator = ObjectIdGenerators.IntSequenceGenerator.class)
public class QualityIndex implements Serializable {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long indexId;
    private String name;
    private String valueType;
    private double threshold;
    private String unit;
    private String computeType;//计算方式，枚举 {"SimpleType","ComputeType"}
    private Boolean required;
    private String combineModeS; // （串行）组合方式，用于在服务模式中计算得出同一指标组合后的取值； SUM,AVG,MUL,……
    private String combineModeP;// （并行）组合方式，用于在服务模式中计算得出同一指标组合后的取值； SUM,AVG,MUL,……
    private Boolean positive;//正负性
    private Boolean couldOptimize;// 可否作为优化目标

//    enum IndexType{
//        INTEGER,FLOAT
//    }


    public Long getIndexId() {
        return indexId;
    }

    public void setIndexId(Long indexId) {
        this.indexId = indexId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getValueType() {
        return valueType;
    }

    public void setValueType(String valueType) {
        this.valueType = valueType;
    }

    public double getThreshold() {
        return threshold;
    }

    public void setThreshold(double threshold) {
        this.threshold = threshold;
    }

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }

    public Boolean getRequired() {
        return required;
    }

    public void setRequired(Boolean required) {
        this.required = required;
    }

    public String getCombineModeS() {
        return combineModeS;
    }

    public void setCombineModeS(String combineMode) {
        this.combineModeS = combineMode;
    }

    public Boolean getPositive() {
        return positive;
    }

    public void setPositive(Boolean positive) {
        this.positive = positive;
    }

    public String getCombineModeP() {
        return combineModeP;
    }

    public void setCombineModeP(String combineModeP) {
        this.combineModeP = combineModeP;
    }

    public String getComputeType() {
        return computeType;
    }

    public void setComputeType(String computeType) {
        this.computeType = computeType;
    }

    public Boolean getCouldOptimize() {
        return couldOptimize;
    }

    public void setCouldOptimize(Boolean couldOptimize) {
        this.couldOptimize = couldOptimize;
    }
}
