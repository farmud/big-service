package ices.bigservice.require.domain;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * @author gym
 * @version 1.0
 * @date 2024/5/5 18:17
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
public class RecordHealth {
    private String userId;
    private Float temperature;
    private Integer pulse;
    private String bloodPressure;
    private Float bloodSugar;
    private Integer consciousness;
    private Integer skin;
    private String skinDiseaseDetails;
    private Integer limbMobility;
    private String diseaseDetails;
    private Integer visionStatus;
    private String blindPart;
    private Integer languageCommunication;
    private Integer lifeCare;
    private String urine;
    private String stool;
    private String catheter;
    private String allergyHistory;
    private String medicalHistory;
    private Integer fallHistory;
    private String infectiousDiseaseHistory;
    private Integer surgeryHistory;
    private String surgeryDetails;
    private Integer fractureHistory;
    private String fractureDetails;
    private String medicationStatus;
}
