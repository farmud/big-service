package ices.bigservice.require.mapper;

import ices.bigservice.require.domain.RecordBasic;
import ices.bigservice.require.domain.RecordHealth;
import org.apache.ibatis.annotations.*;

/**
 * @author gym
 * @version 1.0
 * @date 2024/5/5 0:13
 */
public interface RecordMapper {
    /**
     * 基础档案，如果主键不存在插入，存在就更新
     * @param recordBasic
     * @return
     */
    @Insert("insert into record_basic(user_id, user_name, id_number, gender, age, birth_date, political_status, ethnicity, education_level, marital_status, children_status, blood_type, fixed_phone, neighbor_name, neighbor_phone, mobile_phone, emergency_contact, contact_phone, detailed_address, resident_category) " +
            "values (#{userId},#{userName}, #{idNumber}, #{gender}, #{age}, #{birthDate}, #{politicalStatus}, #{ethnicity}, #{educationLevel}, #{maritalStatus}, #{childrenStatus}, #{bloodType}, #{fixedPhone}, #{neighborName}, #{neighborPhone}, #{mobilePhone}, #{emergencyContact}, #{contactPhone}, #{detailedAddress}, #{residentCategory} )" +
            "on DUPLICATE KEY UPDATE " +
            "user_name=#{userName}, id_number=#{idNumber}, gender=#{gender}, age=#{age}, birth_date= #{birthDate}, political_status=#{politicalStatus}, ethnicity=#{ethnicity}, education_level=#{educationLevel}, marital_status= #{maritalStatus}, children_status=#{childrenStatus}, blood_type=#{bloodType}, fixed_phone=#{fixedPhone}, neighbor_name=#{neighborPhone}, neighbor_phone=#{neighborPhone}, mobile_phone=#{mobilePhone}, emergency_contact=#{emergencyContact}, contact_phone=#{contactPhone}, detailed_address=#{detailedAddress}, resident_category=#{residentCategory}")
    int insertRecordBasic(RecordBasic recordBasic);

    /**
     * 健康档案，如果主键不存在插入，存在就更新
     * @param recordHealth
     * @return
     */
    @Insert("INSERT INTO record_health (user_id, temperature, pulse, blood_pressure, blood_sugar, consciousness, skin, skin_disease_details, limb_mobility, disease_details, vision_status, blind_part, language_communication, life_care, urine, stool, catheter, allergy_history, medical_history, fall_history, infectious_disease_history, surgery_history, surgery_details, fracture_history, fracture_details, medication_status)\n" +
            "VALUES (#{userId}, #{temperature}, #{pulse}, #{bloodPressure}, #{bloodSugar}, #{consciousness}, #{skin}, #{skinDiseaseDetails}, #{limbMobility}, #{diseaseDetails}, #{visionStatus}, #{blindPart}, #{languageCommunication}, #{lifeCare}, #{urine}, #{stool}, #{catheter}, #{allergyHistory}, #{medicalHistory}, #{fallHistory}, #{infectiousDiseaseHistory}, #{surgeryHistory}, #{surgeryDetails}, #{fractureHistory}, #{fractureDetails}, #{medicationStatus})\n" +
            "ON DUPLICATE KEY UPDATE temperature=#{temperature}, pulse=#{pulse}, blood_pressure=#{bloodPressure}, blood_sugar=#{bloodSugar}, consciousness=#{consciousness}, skin=#{skin}, skin_disease_details=#{skinDiseaseDetails}, limb_mobility=#{limbMobility}, disease_details=#{diseaseDetails}, vision_status=#{visionStatus}, blind_part=#{blindPart}, language_communication=#{languageCommunication}, life_care=#{lifeCare}, urine=#{urine}, stool=#{stool}, catheter=#{catheter}, allergy_history=#{allergyHistory}, medical_history=#{medicalHistory}, fall_history=#{fallHistory}, infectious_disease_history=#{infectiousDiseaseHistory}, surgery_history=#{surgeryHistory}, surgery_details=#{surgeryDetails}, fracture_history=#{fractureHistory}, fracture_details=#{fractureDetails}, medication_status=#{medicationStatus}\n")
    int insertRecordHealth(RecordHealth recordHealth);

    /**
     * select basic-record
     * @param userId
     * @return
     */
    @Select("select * from record_basic where user_id=#{userId}")
    @Results({
            @Result(property = "userId", column = "user_id"),
            @Result(property = "userName", column = "user_name"),
            @Result(property = "idNumber", column = "id_number"),
            @Result(property = "gender", column = "gender"),
            @Result(property = "age", column = "age"),
            @Result(property = "birthDate", column = "birth_date"),
            @Result(property = "politicalStatus", column = "political_status"),
            @Result(property = "ethnicity", column = "ethnicity"),
            @Result(property = "educationLevel", column = "education_level"),
            @Result(property = "maritalStatus", column = "marital_status"),
            @Result(property = "childrenStatus", column = "children_status"),
            @Result(property = "bloodType", column = "blood_type"),
            @Result(property = "fixedPhone", column = "fixed_phone"),
            @Result(property = "neighborName", column = "neighbor_name"),
            @Result(property = "neighborPhone", column = "neighbor_phone"),
            @Result(property = "mobilePhone", column = "mobile_phone"),
            @Result(property = "emergencyContact", column = "emergency_contact"),
            @Result(property = "contactPhone", column = "contact_phone"),
            @Result(property = "detailedAddress", column = "detailed_address"),
            @Result(property = "residentCategory", column = "resident_category")
    })
    RecordBasic selectRecordBasic(@Param("userId") String userId);

    /**
     * Select health-record
     * @param userId
     * @return
     */
    @Select("select * from record_health where user_id=#{userId}")
    @Results({
            @Result(property = "userId", column = "user_id"),
            @Result(property = "temperature", column = "temperature"),
            @Result(property = "pulse", column = "pulse"),
            @Result(property = "bloodPressure", column = "blood_pressure"),
            @Result(property = "bloodSugar", column = "blood_sugar"),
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
    RecordHealth selectRecordHealth(@Param("userId") String userId);


}
