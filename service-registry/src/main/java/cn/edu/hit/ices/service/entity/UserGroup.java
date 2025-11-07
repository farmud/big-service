package cn.edu.hit.ices.service.entity;

import com.fasterxml.jackson.annotation.JsonIdentityInfo;
import com.fasterxml.jackson.annotation.ObjectIdGenerators;

import javax.persistence.*;
import java.util.Set;

@Entity
@Table(name = "user_group")
@JsonIdentityInfo(generator = ObjectIdGenerators.IntSequenceGenerator.class)
public class UserGroup {
    @Id
    @Column(name = "group_name",length = 30)
    private String groupName;
    private String description;

    @ManyToMany(fetch = FetchType.EAGER)
    @JoinTable(name = "user_group_mapping",
            joinColumns = @JoinColumn(name = "group_name",referencedColumnName = "group_name"),
            inverseJoinColumns = @JoinColumn(name = "uid", referencedColumnName = "uid") )
    private Set<UserInfo> users;

    public String getGroupName() {
        return groupName;
    }

    public void setGroupName(String groupName) {
        this.groupName = groupName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Set<UserInfo> getUsers() {
        return users;
    }

    public void setUsers(Set<UserInfo> users) {
        this.users = users;
    }
}
