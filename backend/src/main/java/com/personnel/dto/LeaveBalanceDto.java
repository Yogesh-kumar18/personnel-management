package com.personnel.dto;

public class LeaveBalanceDto {
    private int annual;
    private int sick;
    private int casual;
    private int earned;
    private int totalAvailable;

    public LeaveBalanceDto() {}

    public LeaveBalanceDto(int annual, int sick, int casual, int earned, int totalAvailable) {
        this.annual = annual;
        this.sick = sick;
        this.casual = casual;
        this.earned = earned;
        this.totalAvailable = totalAvailable;
    }

    public int getAnnual() { return annual; }
    public int getSick() { return sick; }
    public int getCasual() { return casual; }
    public int getEarned() { return earned; }
    public int getTotalAvailable() { return totalAvailable; }
    public void setAnnual(int annual) { this.annual = annual; }
    public void setSick(int sick) { this.sick = sick; }
    public void setCasual(int casual) { this.casual = casual; }
    public void setEarned(int earned) { this.earned = earned; }
    public void setTotalAvailable(int totalAvailable) { this.totalAvailable = totalAvailable; }
}
