package ices.bigservice.require.domain;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

/**
 * @author gym
 * @version 1.0
 * @date 2024/5/5 0:04
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
public class RecordBasic {
    private String userId;
    private String userName;
    private String idNumber;
    private String gender;
    private Integer age;
    private Date birthDate;
    private Integer politicalStatus;
    private String ethnicity;
    private Integer educationLevel;
    private Integer maritalStatus;
    private String childrenStatus;
    private Integer bloodType;
    private String fixedPhone;
    private String neighborName;
    private String neighborPhone;
    private String mobilePhone;
    private String emergencyContact;
    private String contactPhone;
    private String detailedAddress;
    private String residentCategory;

}
