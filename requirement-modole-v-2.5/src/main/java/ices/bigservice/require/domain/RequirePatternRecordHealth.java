package ices.bigservice.require.domain;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * @author gym
 * @version 1.0
 * @date 2024/5/8 16:01
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
public class RequirePatternRecordHealth{
    public int rpId;
    private String residentCategory;
    private String consciousness;
    private String skin;
    private String skinDiseaseDetails;
    private String limbMobility;
    private String diseaseDetails;
    private String visionStatus;
    private String blindPart;
    private String languageCommunication;
    private String lifeCare;
    private String urine;
    private String stool;
    private String catheter;
    private String allergyHistory;
    private String medicalHistory;
    private String fallHistory;
    private String infectiousDiseaseHistory;
    private String surgeryHistory;
    private String surgeryDetails;
    private String fractureHistory;
    private String fractureDetails;
    private String medicationStatus;

}
