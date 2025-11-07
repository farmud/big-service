package cn.edu.hit.ices.solution.entity;

//import com.fasterxml.jackson.annotation.JsonIdentityInfo;
//import com.fasterxml.jackson.annotation.JsonIgnore;
//import com.fasterxml.jackson.annotation.ObjectIdGenerators;

import javax.persistence.*;
import java.io.Serializable;

@Embeddable
public class SolutionVariable implements Serializable {
//    @EmbeddedId
//    private SolutionVariableId id;
    private String key;
    @Lob
    private String value;

    public String getKey() {
        return key;
    }

    public void setKey(String key) {
        this.key = key;
    }

    public String getValue() {
        return value;
    }

    public void setValue(String value) {
        this.value = value;
    }
    //    @ManyToOne
//    @MapsId("sessionId")
//    @JoinColumn(name = "session_id")
//    @JsonIgnore
//    private SolutionInstance session;
//
//    public SolutionVariableId getId() {
//        return id;
//    }
//
//    public void setId(SolutionVariableId id) {
//        this.id = id;
//    }
//
//    public String getValue() {
//        return value;
//    }
//
//    public void setValue(String value) {
//        this.value = value;
//    }
//
//    public SolutionInstance getSession() {
//        return session;
//    }
//
//    public void setSession(SolutionInstance session) {
//        this.session = session;
//    }
//
//    @Embeddable
//    public static class SolutionVariableId{
//        @Column(name = "session_id")
//        private Long sessionId;
//        private String key;
//
//        public Long getSessionId() {
//            return sessionId;
//        }
//
//        public void setSessionId(Long sessionId) {
//            this.sessionId = sessionId;
//        }
//
//        public String getKey() {
//            return key;
//        }
//
//        public void setKey(String key) {
//            this.key = key;
//        }
//    }
}
