package com.personnel.model;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "users")
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String name;

    @Column(name = "force_number", unique = true, nullable = false)
    private String forceNumber;

    @Column(name = "user_rank", nullable = false)
    private String rank;

    @Column(name = "user_group")
    private String group;

    @Column(name = "army_type")
    private String armyType;

    @Column(name = "dob")
    private LocalDate dob;

    @Column(name = "blood_group")
    private String bloodGroup;

    @Column(name = "joining_date")
    private LocalDate joiningDate;

    @Column(name = "update_pending")
    private Boolean updatePending = false;

    @Column(name = "pending_update_data", columnDefinition = "TEXT")
    private String pendingUpdateData;

    public User() {}

    public Long getId() { return id; }
    public String getName() { return name; }
    public String getForceNumber() { return forceNumber; }
    public String getRank() { return rank; }
    public String getGroup() { return group; }
    public String getArmyType() { return armyType; }
    public LocalDate getDob() { return dob; }
    public String getBloodGroup() { return bloodGroup; }
    public LocalDate getJoiningDate() { return joiningDate; }
    public Boolean getUpdatePending() { return updatePending; }
    public String getPendingUpdateData() { return pendingUpdateData; }

    public void setId(Long id) { this.id = id; }
    public void setName(String name) { this.name = name; }
    public void setForceNumber(String forceNumber) { this.forceNumber = forceNumber; }
    public void setRank(String rank) { this.rank = rank; }
    public void setGroup(String group) { this.group = group; }
    public void setArmyType(String armyType) { this.armyType = armyType; }
    public void setDob(LocalDate dob) { this.dob = dob; }
    public void setBloodGroup(String bloodGroup) { this.bloodGroup = bloodGroup; }
    public void setJoiningDate(LocalDate joiningDate) { this.joiningDate = joiningDate; }
    public void setUpdatePending(Boolean updatePending) { this.updatePending = updatePending; }
    public void setPendingUpdateData(String pendingUpdateData) { this.pendingUpdateData = pendingUpdateData; }

    public static Builder builder() { return new Builder(); }
    public static class Builder {
        private final User u = new User();
        public Builder name(String v) { u.name = v; return this; }
        public Builder forceNumber(String v) { u.forceNumber = v; return this; }
        public Builder rank(String v) { u.rank = v; return this; }
        public Builder group(String v) { u.group = v; return this; }
        public Builder armyType(String v) { u.armyType = v; return this; }
        public Builder dob(LocalDate v) { u.dob = v; return this; }
        public Builder bloodGroup(String v) { u.bloodGroup = v; return this; }
        public Builder joiningDate(LocalDate v) { u.joiningDate = v; return this; }
        public Builder updatePending(Boolean v) { u.updatePending = v; return this; }
        public User build() { return u; }
    }
}
