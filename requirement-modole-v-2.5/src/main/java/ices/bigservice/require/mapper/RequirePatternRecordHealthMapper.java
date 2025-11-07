package ices.bigservice.require.mapper;

import ices.bigservice.require.domain.RecordHealth;
import ices.bigservice.require.domain.RequirePatternRecordHealth;
import org.apache.ibatis.annotations.*;

/**
 * @author gym
 * @version 1.0
 * @date 2024/5/8 16:33
 */
public interface RequirePatternRecordHealthMapper {
    /**
     * 需求模式——健康档案，如果主键不存在插入，存在就更新
     * @param requirePatternRecordHealth
     * @return
     */
    @Insert("INSERT INTO rp_rh (rp_id, resident_category, consciousness, skin, skin_disease_details, limb_mobility, disease_details, vision_status, blind_part, language_communication, life_care, urine, stool, catheter, allergy_history, medical_history, fall_history, infectious_disease_history, surgery_history, surgery_details, fracture_history, fracture_details, medication_status)\n" +
            "VALUES (#{rpId}, #{residentCategory}, #{consciousness}, #{skin}, #{skinDiseaseDetails}, #{limbMobility}, #{diseaseDetails}, #{visionStatus}, #{blindPart}, #{languageCommunication}, #{lifeCare}, #{urine}, #{stool}, #{catheter}, #{allergyHistory}, #{medicalHistory}, #{fallHistory}, #{infectiousDiseaseHistory}, #{surgeryHistory}, #{surgeryDetails}, #{fractureHistory}, #{fractureDetails}, #{medicationStatus})\n" +
            "ON DUPLICATE KEY UPDATE  resident_category=#{residentCategory}, consciousness=#{consciousness}, skin=#{skin}, skin_disease_details=#{skinDiseaseDetails}, limb_mobility=#{limbMobility}, disease_details=#{diseaseDetails}, vision_status=#{visionStatus}, blind_part=#{blindPart}, language_communication=#{languageCommunication}, life_care=#{lifeCare}, urine=#{urine}, stool=#{stool}, catheter=#{catheter}, allergy_history=#{allergyHistory}, medical_history=#{medicalHistory}, fall_history=#{fallHistory}, infectious_disease_history=#{infectiousDiseaseHistory}, surgery_history=#{surgeryHistory}, surgery_details=#{surgeryDetails}, fracture_history=#{fractureHistory}, fracture_details=#{fractureDetails}, medication_status=#{medicationStatus}\n")
    int insertRequirePatternRecordHealth(RequirePatternRecordHealth requirePatternRecordHealth);

    /**
     * Select rp_rh
     * @param rpId
     * @return
     */
    @Select("select * from rp_rh where rp_id=#{rpId}")
    @Results({
            @Result(property = "rpId", column = "rp_id"),
            @Result(property = "residentCategory", column = "resident_category"),
            @Result(property = "consciousness", column = "consciousness"),
            @Result(property = "skin", column = "skin"),
            @Result(property = "skinDiseaseDetails", column = "skin_disease_details"),
            @Result(property = "limbMobility", column = "limb_mobility"),
            @Result(property = "diseaseDetails", column = "disease_details"),
            @Result(property = "visionStatus", column = "vision_status"),
            @Result(property = "blindPart", column = "blind_part"),
            @Result(property = "languageCommunication", column = "language_communication"),
            @Result(property = "lifeCare", column = "life_care"),
            @Result(property = "urine", column = "urine"),
            @Result(property = "stool", column = "stool"),
            @Result(property = "catheter", column = "catheter"),
            @Result(property = "allergyHistory", column = "allergy_history"),
            @Result(property = "medicalHistory", column = "medical_history"),
            @Result(property = "fallHistory", column = "fall_history"),
            @Result(property = "infectiousDiseaseHistory", column = "infectious_disease_history"),
            @Result(property = "surgeryHistory", column = "surgery_history"),
            @Result(property = "surgeryDetails", column = "surgery_details"),
            @Result(property = "fractureHistory", column = "fracture_history"),
            @Result(property = "fractureDetails", column = "fracture_details"),
            @Result(property = "medicationStatus", column = "medication_status")
    })
    RequirePatternRecordHealth selectRequirePatternRecordHealth(@Param("rpId") int rpId);

}
