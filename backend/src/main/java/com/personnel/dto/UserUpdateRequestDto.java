package com.personnel.dto;

import java.time.LocalDate;

public class UserUpdateRequestDto {
    private String name;
    private String bloodGroup;
    private LocalDate dob;
    private String group;

    public UserUpdateRequestDto() {}

    public String getName() { return name; }
    public String getBloodGroup() { return bloodGroup; }
    public LocalDate getDob() { return dob; }
    public String getGroup() { return group; }
    public void setName(String name) { this.name = name; }
    public void setBloodGroup(String bloodGroup) { this.bloodGroup = bloodGroup; }
    public void setDob(LocalDate dob) { this.dob = dob; }
    public void setGroup(String group) { this.group = group; }
}
