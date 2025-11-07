package cn.edu.hit.ices.service.entity;

import com.fasterxml.jackson.annotation.JsonIdentityInfo;
import com.fasterxml.jackson.annotation.ObjectIdGenerators;

import javax.persistence.*;
import java.io.Serializable;

@Entity
@Table(name = "user_token")
@JsonIdentityInfo(generator = ObjectIdGenerators.IntSequenceGenerator.class)
public class UserToken {
    @EmbeddedId
    private UserTokenId id;

    private String token;

    @ManyToOne
    @MapsId("providerId")
    @JoinColumn(name="provider_id")
    private ServiceProvider provider;

    @ManyToOne
    @MapsId("uid")
    @JoinColumn(name="uid")
    private UserInfo userInfo;

    public UserToken() { }

    public UserToken(String uid, Long providerId, String token) {
        UserTokenId id = new UserTokenId();
        id.setProviderId(providerId);
        id.setUid(uid);
        this.id = id;
        this.token = token;
    }

    @Embeddable
    public static class UserTokenId implements Serializable {
        @Column(name = "uid",length = 32)
        private String uid;
        private Long providerId;

        public UserTokenId() {
        }

        public UserTokenId(String uid, Long providerId) {
            this.uid = uid;
            this.providerId = providerId;
        }

        public String getUid() {
            return uid;
        }

        public void setUid(String uid) {
            this.uid = uid;
        }

        public Long getProviderId() {
            return providerId;
        }

        public void setProviderId(Long providerId) {
            this.providerId = providerId;
        }
    }

    public static class UserTokenVO {
        private String uid;
        private Long providerId;
        private String token;
        String providerName;

        public String getUid() {
            return uid;
        }

        public void setUid(String uid) {
            this.uid = uid;
        }

        public Long getProviderId() {
            return providerId;
        }

        public void setProviderId(Long providerId) {
            this.providerId = providerId;
        }

        public String getToken() {
            return token;
        }

        public void setToken(String token) {
            this.token = token;
        }

        public String getProviderName() {
            return providerName;
        }
    }

    @Transient
    public UserTokenVO asUserTokenVO(){
        UserTokenVO vo = new UserTokenVO();
        vo.setUid(id.uid);
        vo.setProviderId(id.providerId);
        vo.setToken(token);
        if (this.provider!=null)
            vo.providerName = this.provider.getName();
        return vo;
    }

    public UserTokenId getId() {
        return id;
    }

    public void setId(UserTokenId id) {
        this.id = id;
    }

    public String getToken() {
        return token;
    }

    public void setToken(String token) {
        this.token = token;
    }

    public ServiceProvider getProvider() {
        return provider;
    }

    public void setProvider(ServiceProvider provider) {
        this.provider = provider;
    }

    public UserInfo getUserInfo() {
        return userInfo;
    }

    public void setUserInfo(UserInfo userInfo) {
        this.userInfo = userInfo;
    }
}
